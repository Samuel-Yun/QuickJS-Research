"""Verify the frozen source, apply the experiment patch, and build both engines."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import tarfile
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
FROZEN = HERE.parents[2] / 'compact_single_ic'
LABELS = ('COMPACT_SINGLE_IC', 'TAGGED_POLY4_IC')
PATCH = HERE / 'COMPACT_SINGLE_IC-to-TAGGED_POLY4_IC.patch'


def digest(path):
    return sha256(Path(path).read_bytes()).hexdigest()


def save(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2) + '\n')


def build(label, mode):
    manifest = json.loads((FROZEN / 'manifest.json').read_text())
    archive = FROZEN / manifest['source_archive']['path']
    compiler = subprocess.check_output(['gcc', '--version'], text=True).splitlines()[0]
    assert digest(archive) == manifest['source_archive']['sha256']
    assert compiler == manifest['compiler']
    destination = HERE / label / 'builds'
    work = destination / 'work' / mode
    destination.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=destination) as temp, tarfile.open(archive) as source:
        staging = Path(temp)
        assert set(source.getnames()) == set(manifest['sources'])
        for name, expected in manifest['sources'].items():
            data = source.extractfile(name).read()
            assert sha256(data).hexdigest() == expected, name
            path = staging / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        if label == LABELS[1]:
            subprocess.run(['patch', '--batch', '--forward', '-p1', '-i', str(PATCH)],
                           cwd=staging, check=True)
            assert (staging / 'poly.inc').read_bytes() == (HERE / 'poly.inc').read_bytes()
        names = sorted(set(manifest['sources']) | {'poly.inc'})
        sources = {}
        for name in names:
            path = staging / name
            if path.is_file():
                data = path.read_bytes()
                sources[name] = sha256(data).hexdigest()
                output = work / name
                if not output.is_file() or digest(output) != sources[name]:
                    output.parent.mkdir(parents=True, exist_ok=True)
                    output.write_bytes(data)
    command = manifest['release_command']
    if mode == 'sanitize':
        command = [*command, 'CONFIG_ASAN=y', 'CONFIG_UBSAN=y',
                   'CFLAGS_OPT=$(CFLAGS) -O0']
    with (destination / f'{mode}.log').open('w') as log:
        subprocess.run(command, cwd=work, stdout=log, stderr=subprocess.STDOUT, check=True)
    binary = work / 'qjs'
    save(destination / f'{mode}.json', dict(binary=str(binary), binary_sha256=digest(binary),
         qjsc_sha256=digest(work / 'qjsc'), command=command, compiler=compiler,
         sources=sources, frozen_archive_sha256=digest(archive),
         patch_sha256=digest(PATCH) if label == LABELS[1] else None))
    print('BUILD', label, mode, flush=True)


def assembly():
    stats = {}
    pattern = re.compile(r'^\s*[0-9a-f]+:\s+(.+)$')
    for label in LABELS:
        binary = HERE / label / 'builds/work/release/qjs'
        asm = subprocess.check_output(['objdump', '-d', '--no-show-raw-insn',
                                       '--disassemble=JS_CallInternal', str(binary)], text=True)
        instructions = [m.group(1) for line in asm.splitlines() if (m := pattern.match(line))]
        frame = next(re.search(r'\$(0x[0-9a-f]+)', op).group(1) for op in instructions[:60]
                     if op.startswith('sub ') and '%rsp' in op)
        entry = re.search(r'^([0-9a-f]+) <JS_CallInternal>:', asm, re.MULTILINE).group(1)
        stats[label] = dict(instructions=len(instructions), fixed_stack_bytes=int(frame, 16),
                            stack_hex=frame, entry_mod64=int(entry, 16) % 64)
        output = HERE / label / 'builds/JS_CallInternal.asm'
        output.write_text(asm)
    save(HERE / 'assembly.json', stats)
    print('ASSEMBLY', stats, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=('release', 'sanitize', 'assembly'))
    args = parser.parse_args()
    if args.mode == 'assembly':
        assembly()
    else:
        for label in LABELS if args.mode == 'release' else LABELS[1:]:
            build(label, args.mode)
