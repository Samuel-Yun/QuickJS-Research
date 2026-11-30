"""Verify frozen sources, applied patch, build identities and raw records."""
from common import *
from build import sources
import tempfile


def main():
    assert subprocess.check_output(['git', 'branch', '--show-current'], cwd=ROOT, text=True).strip() == 'myx'
    parent = base('SPARSE')
    candidate = sources('READ_IC_2SLOT', 'release')
    changed = sorted(name for name in candidate if candidate[name] != parent.get(name))
    assert changed == ['quickjs.c', 'read_ic_opcodes.inc', 'read_ic_runtime.inc', 'read_ic_types.h']
    assert (HERE/'builds/SPARSE.release.patch').read_text() == ''
    assert (HERE/'READ_IC_2SLOT.patch').read_bytes() == (HERE/'builds/READ_IC_2SLOT.release.patch').read_bytes()
    with tempfile.TemporaryDirectory(prefix='read-ic-2slot-patch-') as folder:
        folder = Path(folder)
        for name, content in parent.items():
            p = folder/name
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(content)
        applied = subprocess.run(['patch', '-p1', '-i', str(HERE/'READ_IC_2SLOT.patch')], cwd=folder,
                                 capture_output=True, text=True)
        assert applied.returncode == 0, applied.stderr
        assert all((folder/name).read_text() == content for name, content in candidate.items())
    anchor = '#define V6_PREPARED_BORROW(slot)'
    end = '\n#if !DIRECT_DISPATCH'
    before = parent['quickjs.c'].split(anchor, 1)[1].split(end, 1)[0]
    after = candidate['quickjs.c'].split(anchor, 1)[1].split(end, 1)[0]
    assert before == after
    for label in LABELS:
        for mode in ['release', 'counts']:
            stamp = json.loads((HERE/'builds'/f'{label}.{mode}.json').read_text())
            expected = sources(label, mode)
            assert sha(stamp['binary']) == stamp['binary_sha256']
            assert set(stamp['sources']) == set(expected)
            for name, content in expected.items():
                assert sha(Path(stamp['binary']).parent/name) == hashlib.sha256(content.encode()).hexdigest(), (label, mode, name)
    assert json.loads((HERE/'validation_gate.json').read_text())['status'] == 'PASS'
    assert json.loads((HERE/'lifecycle01/gate.json').read_text())['status'] == 'PASS'
    for mode in ['timing', 'counts']:
        out = HERE/(mode+'01')
        rows = json.loads((out/'samples.json').read_text())
        schedule = json.loads((out/'protocol.json').read_text())['schedule']
        for suite in ['octane', 'sunspider']:
            sequence = [entry['label'] for entry in schedule if entry['suite'] == suite][::2]
            assert all(sequence[i] != sequence[i-1] for i in range(1, len(sequence)))
        assert len(rows) == 86 and len({(r['suite'],r['case'],r['label']) for r in rows}) == 86
        for row in rows:
            assert row['exit_code'] == 0 and sha(row['command'][0]) == row['binary_sha256']
            script = Path(row['command'][-1])
            assert sha(script) == row['script_sha256']
            if mode == 'timing':
                assert not row['stderr']
        assert json.loads((out/'complete.json').read_text())['status'] == 'PASS'
    raw = {}
    for folder in ['timing01/raw', 'counts01/raw', 'validation01', 'lifecycle01', 'phase01']:
        for p in (HERE/folder).glob('*.json*'):
            raw[str(p.relative_to(HERE))] = sha(p)
    save(HERE/'audit.json', dict(status='PASS', frozen_manifest='PASS', primary_fusion_source_unchanged=True,
                               changed_release_files=changed, release_processes=86, count_processes=86,
                               raw_hashes=raw))
    print('AUDIT_PASS', flush=True)


if __name__ == '__main__':
    main()
