"""One independent process per case and engine, with alternating order."""
import argparse
from common import *
from validate import check_counts


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('mode', choices=['timing', 'counts'])
    mode = ap.parse_args().mode
    assert json.loads((HERE/'validation_gate.json').read_text())['status'] == 'PASS'
    os.sched_setaffinity(0, {2})
    out = HERE/(mode+'01')
    out.mkdir(exist_ok=True)
    schedule = []
    for i in range(26):
        for suite_index, suite in enumerate(['octane', 'sunspider']):
            if i >= len(CATALOG['cases'][suite]):
                continue
            case = CATALOG['cases'][suite][i]
            labels = LABELS if (i + suite_index) % 2 == 0 else list(reversed(LABELS))
            for label in labels:
                schedule.append(dict(suite=suite, case=case, label=label))
    build_mode = 'release' if mode == 'timing' else 'counts'
    protocol = dict(mode=mode, CPU=2, repeats=1, TZ='Asia/Shanghai', locale='C',
                    first_Run_included=True, extra_warmup=0, counting_does_not_clear_caches=True,
                    engines={label: dict(binary=binary(label, build_mode), sha256=sha(binary(label, build_mode))) for label in LABELS},
                    schedule=schedule)
    if (out/'protocol.json').exists():
        assert json.loads((out/'protocol.json').read_text()) == protocol
    else:
        save(out/'protocol.json', protocol)
    rows = []
    for index, item in enumerate(schedule, 1):
        label, suite, case = item['label'], item['suite'], item['case']
        record = out/'records'/f'{suite}.{case["case"]}.{label}.json'
        if record.exists():
            row = json.loads(record.read_text())
        else:
            row = bench(label, suite, case, out/'raw', mode=build_mode)
            if mode == 'counts':
                check_counts(row['counts'])
            save(record, row)
        rows.append(row)
        save(out/'samples.json', rows)
        print(mode.upper(), f'{index}/{len(schedule)}', suite, case['name'], label, round(row['ms'], 6), flush=True)
    assert len(rows) == 86
    save(out/'complete.json', dict(status='PASS', new_processes=86, checksums='PASS'))


if __name__ == '__main__':
    main()
