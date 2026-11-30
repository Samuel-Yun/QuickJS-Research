"""Join single-process Release times with independent Run-only counters."""
import collections
import math
import statistics
from common import *
from validate import check_counts


def gm(values):
    return math.exp(statistics.mean(math.log(x) for x in values))


def count_text(value):
    if value == 0:
        return '0'
    return f'{value:,.4f}' if value < 1 else f'{value:,.1f}'


def main():
    times = json.loads((HERE/'timing01/samples.json').read_text())
    counts = json.loads((HERE/'counts01/samples.json').read_text())
    assert len(times) == len(counts) == 86
    timing = {(r['suite'], r['case'], r['label']): r for r in times}
    diag = {(r['suite'], r['case'], r['label']): r for r in counts}
    out = HERE/'analysis'
    out.mkdir(exist_ok=True)
    tables, flat, summaries = [], [], {}
    for suite in ['octane', 'sunspider']:
        for case in CATALOG['cases'][suite]:
            row = dict(suite=suite, case=case['case'], name=case['name'], group=case['group'], N=case['N'])
            for label in LABELS:
                key = suite, case['case'], label
                row[label+'_ms'] = timing[key]['ms']
                d = diag[key]['counts']
                check_counts(d)
                c = d['counters']
                fused = c['arg0_fuse_hit'] + c['loc0_fuse_hit']
                logical = fused + c['rdi_enter'] + d['opcodes'].get('get_field', 0)
                mechanism = dict(suite=suite, case=case['case'], name=case['name'], label=label,
                                 N=case['N'], logical_reads=logical, total_dispatch=d['total_dispatch'],
                                 handler_entries=c['rdi_enter'], fused_hits=fused,
                                 fused_misses=c['arg0_fuse_miss']+c['loc0_fuse_miss'],
                                 handler_main_hits=c['rdi_own_hit'], secondary_probes=c['secondary_probe'],
                                 secondary_hits=c['secondary_hit'], normal_lookups=c['rdi_fallback'],
                                 descriptor_queries=c['own_descriptor_queries'], updates=c['rdi_own_update'],
                                 transfers=c['secondary_transfer'], evictions=c['secondary_eviction'])
                for field, value in list(mechanism.items()):
                    if isinstance(value, int) and field != 'N':
                        mechanism[field+'_per_Run'] = value/case['N']
                mechanism['secondary_hit_div_probe_percent'] = 100*c['secondary_hit']/c['secondary_probe'] if c['secondary_probe'] else 0
                mechanism['secondary_hit_div_logical_percent'] = 100*c['secondary_hit']/logical if logical else 0
                flat.append(mechanism)
                for field in ['fused_hits', 'handler_entries', 'total_dispatch', 'handler_main_hits', 'secondary_hits', 'normal_lookups', 'updates', 'evictions']:
                    row[label+'_'+field] = mechanism[field]
                    row[label+'_'+field+'_per_Run'] = mechanism[field+'_per_Run']
            row['change_percent'] = 100*(row['READ_IC_2SLOT_ms']/row['SPARSE_ms']-1)
            row['lookups_saved'] = row['SPARSE_normal_lookups'] - row['READ_IC_2SLOT_normal_lookups']
            row['updates_saved'] = row['SPARSE_updates'] - row['READ_IC_2SLOT_updates']
            row['fused_hits_lost'] = row['SPARSE_fused_hits'] - row['READ_IC_2SLOT_fused_hits']
            tables.append(row)
        selected = [r for r in tables if r['suite'] == suite]
        suite_summary = {}
        for label in LABELS:
            groups = collections.defaultdict(list)
            for r in selected:
                groups[r['group'] if suite == 'octane' else r['case']].append(r[label+'_ms'])
            assert len(groups) == (14 if suite == 'octane' else 26)
            suite_summary[label] = dict(GM_ms=gm([gm(v) for v in groups.values()]),
                                        sum_ms=sum(r[label+'_ms'] for r in selected))
        suite_summary['change_percent'] = 100*(suite_summary['READ_IC_2SLOT']['GM_ms']/suite_summary['SPARSE']['GM_ms']-1)
        suite_summary['best'] = min(selected, key=lambda r: r['change_percent'])['name']
        suite_summary['worst'] = max(selected, key=lambda r: r['change_percent'])['name']
        summaries[suite] = suite_summary
        csvout(out/(suite+'.csv'), selected)
        csvout(out/(suite+'_counts.csv'), [r for r in flat if r['suite'] == suite])
        lines = ['|项目|SPARSE ms/Run|READ_IC_2SLOT ms/Run|相对 SPARSE|副槽命中/Run|普通查找/Run 原→新|更新/Run 原→新|',
                 '|---|---:|---:|---:|---:|---:|---:|']
        for r in selected:
            lines.append(f'|{r["name"]}|{r["SPARSE_ms"]:.4f}|{r["READ_IC_2SLOT_ms"]:.4f}|{r["change_percent"]:+.2f}%|'
                         f'{count_text(r["READ_IC_2SLOT_secondary_hits_per_Run"])}|'
                         f'{count_text(r["SPARSE_normal_lookups_per_Run"])} → {count_text(r["READ_IC_2SLOT_normal_lookups_per_Run"])}|'
                         f'{count_text(r["SPARSE_updates_per_Run"])} → {count_text(r["READ_IC_2SLOT_updates_per_Run"])}|')
        lines.append(f'|**整体 GM**|{suite_summary["SPARSE"]["GM_ms"]:.4f}|{suite_summary["READ_IC_2SLOT"]["GM_ms"]:.4f}|{suite_summary["change_percent"]:+.2f}%|—|—|—|')
        lines.append(f'|逐项耗时之和|{suite_summary["SPARSE"]["sum_ms"]:.4f}|{suite_summary["READ_IC_2SLOT"]["sum_ms"]:.4f}|—|—|—|—|')
        (out/(suite+'.md')).write_text('\n'.join(lines)+'\n')
    csvout(out/'comparison.csv', tables)
    csvout(out/'all_counts.csv', flat)
    save(out/'summary.json', summaries)
    csvout(out/'release_raw.csv', [{k:r[k] for k in ['suite','case','name','group','label','rep','N','ms','wall_ms','binary_sha256','script_sha256']} for r in times])
    save(out/'screening_flags.json', dict(
        faster_over_5_percent=[r for r in tables if r['change_percent'] < -5],
        slower_over_5_percent=[r for r in tables if r['change_percent'] > 5]))
    print(json.dumps(summaries, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()
