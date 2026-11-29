import collections, math, statistics
from common import *
from validate import check_counts
def gm(values):return math.exp(statistics.mean(math.log(x) for x in values))
def hierarchical(rows, label, suite):
    groups=collections.defaultdict(list)
    for r in rows:
        if r['suite']==suite:groups[r['group']if suite=='octane'else r['case']].append(r[label+'_median_ms'])
    assert len(groups)==(14 if suite=='octane'else 26)
    return gm([gm(v)for v in groups.values()])
def main():
    times=json.loads((HERE/'timing01/samples.json').read_text())
    counts=json.loads((HERE/'counts01/samples.json').read_text())
    assert len(times)==645 and len(counts)==129
    assert len({(r['suite'],r['case'],r['label'],r['rep'])for r in times})==645
    for r in counts:check_counts(r['counts'],r['label'])
    out=HERE/'analysis';out.mkdir(exist_ok=True)
    ct={(r['suite'],r['case'],r['label']):r for r in counts}
    flat=[];opcode=[]
    for r in counts:
        d=r['counts'];c=d['counters'];o=d['opcodes'];fuse=c['arg0_fuse_hit']+c['loc0_fuse_hit']
        logical=o.get('get_field',0)+c['rdi_enter']+fuse
        logical2=o.get('get_field2',0)+c['rdi2_enter']
        row=dict(suite=r['suite'],case=r['case'],name=r['name'],label=r['label'],N=r['N'],
             total_dispatch=d['total_dispatch'],plain_get_field=o.get('get_field',0),
             plain_get_field2=o.get('get_field2',0),fused_completed=fuse,
             logical_get_field_reads=logical,logical_get_field2_reads=logical2,**c)
        row.update(rdi_handler_own_hit_percent=100*c['rdi_own_hit']/c['rdi_enter']if c['rdi_enter']else'',
          get_field_own_fast_coverage_percent=100*(c['rdi_own_hit']+fuse)/logical if r['label']!='A'and logical else'',
          rdi2_handler_own_hit_percent=100*c['rdi2_own_hit']/c['rdi2_enter']if c['rdi2_enter']else'',
          rdi2_handler_proto_hit_percent=100*c['rdi2_proto_hit']/c['rdi2_enter']if c['rdi2_enter']else'',
          cache_eligible_reads='UNMEASURED: no exhaustive eligibility probe')
        for k,v in list(row.items()):
            if isinstance(v,int)and k!='N':row[k+'_per_Run']=v/r['N']
        flat.append(row)
        for k,v in o.items():opcode.append(dict(suite=r['suite'],case=r['case'],label=r['label'],N=r['N'],opcode=k,count=v,per_Run=v/r['N']))
    csvout(out/'all_counts.csv',flat);csvout(out/'opcode_counts.csv',opcode)
    paired=[];tables=[];fusion=[];summary={}
    for suite in ['octane','sunspider']:
        for c in CATALOG['cases'][suite]:
            r=dict(suite=suite,case=c['case'],name=c['name'],group=c['group'],N=c['N'])
            vv={}
            for label in LABELS:
                rr=sorted([x for x in times if(x['suite'],x['case'],x['label'])==(suite,c['case'],label)],key=lambda x:x['rep'])
                assert len(rr)==5
                vv[label]=[x['ms']for x in rr]
                r.update({label+'_median_ms':statistics.median(vv[label]),label+'_min_ms':min(vv[label]),label+'_max_ms':max(vv[label])})
            ratios=[s/n for s,n in zip(vv['SPARSE'],vv['SPARSE_NO_FUSE'])]
            r.update(SPARSE_vs_NO_FUSE_percent=(r['SPARSE_median_ms']/r['SPARSE_NO_FUSE_median_ms']-1)*100,
                     SPARSE_vs_A_percent=(r['SPARSE_median_ms']/r['A_median_ms']-1)*100,
                     NO_FUSE_vs_A_percent=(r['SPARSE_NO_FUSE_median_ms']/r['A_median_ms']-1)*100,
                     paired_ratio_median_percent=(statistics.median(ratios)-1)*100,
                     paired_ratio_min_percent=(min(ratios)-1)*100,
                     paired_ratio_max_percent=(max(ratios)-1)*100,
                     SPARSE_faster_pairs=sum(q<1 for q in ratios),SPARSE_slower_pairs=sum(q>1 for q in ratios))
            tables.append(r)
            for rep in range(5):paired.append(dict(suite=suite,case=c['case'],rep=rep+1,
                 A_ms=vv['A'][rep],SPARSE_ms=vv['SPARSE'][rep],NO_FUSE_ms=vv['SPARSE_NO_FUSE'][rep],
                 SPARSE_div_NO_FUSE=ratios[rep],SPARSE_vs_NO_FUSE_percent=(ratios[rep]-1)*100,
                 SPARSE_div_A=vv['SPARSE'][rep]/vv['A'][rep]))
            ca=ct[suite,c['case'],'A']['counts'];cs=ct[suite,c['case'],'SPARSE']['counts'];cc=cs['counters'];aa=ca['counters']
            cn=ct[suite,c['case'],'SPARSE_NO_FUSE']['counts'];nn=cn['counters']
            hits=cc['arg0_fuse_hit']+cc['loc0_fuse_hit'];eligible=aa['arg0_eligible_pair']+aa['loc0_eligible_pair']
            f=dict(suite=suite,case=c['case'],name=c['name'],N=c['N'],A_total_dispatch=ca['total_dispatch'],
              A_arg0_pair=aa['arg0_pair'],A_arg0_eligible=aa['arg0_eligible_pair'],
              A_loc0_pair=aa['loc0_pair'],A_loc0_eligible=aa['loc0_eligible_pair'],
              SPARSE_arg0_attempt=cc['arg0_fuse_attempt'],SPARSE_arg0_hit=cc['arg0_fuse_hit'],SPARSE_arg0_miss=cc['arg0_fuse_miss'],
              SPARSE_loc0_attempt=cc['loc0_fuse_attempt'],SPARSE_loc0_hit=cc['loc0_fuse_hit'],SPARSE_loc0_miss=cc['loc0_fuse_miss'],
              saved_read_dispatch=hits,saved_div_A_dispatch_percent=100*hits/ca['total_dispatch'],
              SPARSE_total_dispatch=cs['total_dispatch'],NO_FUSE_total_dispatch=cn['total_dispatch'],
              NO_FUSE_minus_SPARSE_dispatch=cn['total_dispatch']-cs['total_dispatch'],
              dispatch_delta_minus_fuse_hits=cn['total_dispatch']-cs['total_dispatch']-hits,
              NO_FUSE_minus_SPARSE_rdi_fallback=nn['rdi_fallback']-cc['rdi_fallback'],
              NO_FUSE_minus_SPARSE_rdi_update=nn['rdi_own_update']-cc['rdi_own_update'],
              NO_FUSE_own_hit_minus_SPARSE_own_and_fuse=nn['rdi_own_hit']-cc['rdi_own_hit']-hits,
              ideal_pair_div_A_dispatch_percent=100*eligible/ca['total_dispatch'],
              fuse_hit_div_attempt_percent=100*hits/(cc['arg0_fuse_attempt']+cc['loc0_fuse_attempt'])if(cc['arg0_fuse_attempt']+cc['loc0_fuse_attempt'])else'',
              SPARSE_median_ms=r['SPARSE_median_ms'],NO_FUSE_median_ms=r['SPARSE_NO_FUSE_median_ms'],
              SPARSE_vs_NO_FUSE_percent=r['SPARSE_vs_NO_FUSE_percent'],paired_median_percent=r['paired_ratio_median_percent'],
              faster_pairs=r['SPARSE_faster_pairs'])
            for k,v in list(f.items()):
                if isinstance(v,int)and k not in ['N','faster_pairs']:f[k+'_per_Run']=v/c['N']
            fusion.append(f)
        rr=[r for r in tables if r['suite']==suite]
        summary[suite]={}
        for label in LABELS:
            value=hierarchical(rr,label,suite)
            summary[suite][label]=dict(GM_ms=value,sum_ms=sum(r[label+'_median_ms']for r in rr),
                 vs_NO_FUSE_percent=(value/hierarchical(rr,'SPARSE_NO_FUSE',suite)-1)*100,
                 vs_A_percent=(value/hierarchical(rr,'A',suite)-1)*100)
        rep_ratios=[]
        for rep in range(1,6):
            bygroup=collections.defaultdict(list)
            for x in paired:
                if x['suite']==suite and x['rep']==rep:
                    c=next(c for c in CATALOG['cases'][suite]if c['case']==x['case'])
                    bygroup[c['group']if suite=='octane'else c['case']].append(x['SPARSE_div_NO_FUSE'])
            rep_ratios.append(gm([gm(v)for v in bygroup.values()]))
        summary[suite]['per_rep_SPARSE_div_NO_FUSE_GM']=rep_ratios
        csvout(out/(suite+'_timings.csv'),rr)
        csvout(out/(suite+'_counts.csv'),[r for r in flat if r['suite']==suite])
        csvout(out/(suite+'_fusion.csv'),[r for r in fusion if r['suite']==suite])
        lines=['|项目|A ms/Run|SPARSE ms/Run|NO_FUSE ms/Run|SPARSE / NO_FUSE|五对比值中位数|更快对数|',
               '|---|---:|---:|---:|---:|---:|---:|']
        for r in rr:lines.append(f'|{r["name"]}|{r["A_median_ms"]:.5f}|{r["SPARSE_median_ms"]:.5f}|{r["SPARSE_NO_FUSE_median_ms"]:.5f}|{r["SPARSE_vs_NO_FUSE_percent"]:+.2f}%|{r["paired_ratio_median_percent"]:+.2f}%|{r["SPARSE_faster_pairs"]}/5|')
        st=summary[suite]
        lines.append('|**GM**|'+'|'.join(f'{st[l]["GM_ms"]:.5f}'for l in LABELS)+f'|{st["SPARSE"]["vs_NO_FUSE_percent"]:+.2f}%|—|—|')
        (out/(suite+'_timings.md')).write_text('\n'.join(lines)+'\n')
        lines=['|项目|组合|A 实际相邻 / 合格|SPARSE 尝试|命中|失配|命中 / A 分派|理想组合 / A 分派|',
               '|---|---|---:|---:|---:|---:|---:|---:|']
        for f in [f for f in fusion if f['suite']==suite]:
            for p in ['arg0','loc0']:
                lines.append(f'|{f["name"]}|{p} + field|{f["A_"+p+"_pair"]:,} / {f["A_"+p+"_eligible"]:,}|{f["SPARSE_"+p+"_attempt"]:,}|{f["SPARSE_"+p+"_hit"]:,}|{f["SPARSE_"+p+"_miss"]:,}|{100*f["SPARSE_"+p+"_hit"]/f["A_total_dispatch"]:.3f}%|{100*f["A_"+p+"_eligible"]/f["A_total_dispatch"]:.3f}%|')
        (out/(suite+'_fusion.md')).write_text('\n'.join(lines)+'\n')
    byprefix=[]
    for f in fusion:
        for p in ['arg0','loc0']:
            r=dict(suite=f['suite'],case=f['case'],name=f['name'],N=f['N'],combination='get_'+p+' -> get_field',
                   A_total_dispatch=f['A_total_dispatch'],A_dynamic_pair=f['A_'+p+'_pair'],A_eligible_pair=f['A_'+p+'_eligible'],
                   SPARSE_attempt=f['SPARSE_'+p+'_attempt'],SPARSE_hit=f['SPARSE_'+p+'_hit'],SPARSE_miss=f['SPARSE_'+p+'_miss'],
                   SPARSE_hit_div_attempt_percent=100*f['SPARSE_'+p+'_hit']/f['SPARSE_'+p+'_attempt']if f['SPARSE_'+p+'_attempt']else'',
                   saved_read_dispatch=f['SPARSE_'+p+'_hit'],saved_div_A_dispatch_percent=100*f['SPARSE_'+p+'_hit']/f['A_total_dispatch'],
                   ideal_pair_div_A_dispatch_percent=100*f['A_'+p+'_eligible']/f['A_total_dispatch'],
                   SPARSE_median_ms=f['SPARSE_median_ms'],NO_FUSE_median_ms=f['NO_FUSE_median_ms'],
                   SPARSE_vs_NO_FUSE_percent=f['SPARSE_vs_NO_FUSE_percent'],faster_pairs=f['faster_pairs'])
            for k,v in list(r.items()):
                if isinstance(v,int)and k not in ['N','faster_pairs']:r[k+'_per_Run']=v/f['N']
            byprefix.append(r)
    csvout(out/'fusion_by_prefix.csv',byprefix)
    for suite in ['octane','sunspider']:csvout(out/(suite+'_fusion_by_prefix.csv'),[r for r in byprefix if r['suite']==suite])
    csvout(out/'all_timings.csv',tables);csvout(out/'paired_ratios.csv',paired);csvout(out/'fusion_total.csv',fusion)
    save(out/'summary.json',summary)
    save(out/'raw_counts.json',counts)
    print('ANALYSIS_PASS',json.dumps(summary,ensure_ascii=False),flush=True)
if __name__=='__main__':main()
