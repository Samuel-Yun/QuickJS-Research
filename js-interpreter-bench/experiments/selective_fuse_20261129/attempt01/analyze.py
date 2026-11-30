import collections,math,statistics
from common import *
def gm(v):return math.exp(statistics.mean(math.log(x)for x in v))
def main():
    out=HERE/'analysis';out.mkdir(exist_ok=True)
    times=json.loads((HERE/'timing01/samples.json').read_text());train=json.loads((HERE/'training01/samples.json').read_text())
    counts=train+json.loads((HERE/'counts01/samples.json').read_text());assert len(times)==645 and len(counts)==129
    policy=json.loads((HERE/'selection.json').read_text());selected={(s['function_id'],s['read_pc'])for s in policy['selected']}
    ct={(r['suite'],r['case'],r['label']):r for r in counts};table=[];pairs=[];mechanisms=[];sites=[];summary={}
    for r in counts:
        for s in r['profile']['sites']:sites.append(dict(suite=r['suite'],case=r['case'],label=r['label'],N=r['N'],selected=(s['function_id'],s['read_pc'])in selected,**s))
    csvout(out/'all_site_counts.csv',sites)
    for suite in ['octane','sunspider']:
        for c in CATALOG['cases'][suite]:
            row=dict(suite=suite,case=c['case'],name=c['name'],group=c['group'],N=c['N']);values={}
            for label in LABELS:
                rr=sorted([r for r in times if(r['suite'],r['case'],r['label'])==(suite,c['case'],label)],key=lambda r:r['rep']);assert len(rr)==5
                values[label]=[r['ms']for r in rr]
                row.update({label+'_ms':statistics.median(values[label]),label+'_min':min(values[label]),label+'_max':max(values[label])})
            for label in ['SPARSE_NO_FUSE','SELECTIVE_FUSE']:
                ratios=[x/y for x,y in zip(values[label],values['SPARSE'])]
                row.update({label+'_percent':(row[label+'_ms']/row['SPARSE_ms']-1)*100,
                    label+'_paired_median_percent':(statistics.median(ratios)-1)*100,
                    label+'_paired_min_percent':(min(ratios)-1)*100,label+'_paired_max_percent':(max(ratios)-1)*100,
                    label+'_faster_pairs':sum(x<1 for x in ratios)})
            for i in range(5):pairs.append(dict(suite=suite,case=c['case'],rep=i+1,SPARSE_ms=values['SPARSE'][i],NO_FUSE_ms=values['SPARSE_NO_FUSE'][i],SELECTIVE_ms=values['SELECTIVE_FUSE'][i],
                SELECTIVE_div_SPARSE=values['SELECTIVE_FUSE'][i]/values['SPARSE'][i],NO_FUSE_div_SPARSE=values['SPARSE_NO_FUSE'][i]/values['SPARSE'][i]))
            base=ct[suite,c['case'],'SPARSE'];cand=ct[suite,c['case'],'SELECTIVE_FUSE'];bc=base['counts']['counters'];sc=cand['counts']['counters']
            bs=[s for s in base['profile']['sites']if(s['function_id'],s['read_pc'])in selected]
            ss=[s for s in cand['profile']['sites']if s['disabled']]
            sq=sum(bc[k]for k in ['arg0_fuse_attempt','loc0_fuse_attempt']);cq=sum(sc[k]for k in ['arg0_fuse_attempt','loc0_fuse_attempt'])
            sh=sum(bc[k]for k in ['arg0_fuse_hit','loc0_fuse_hit']);ch=sum(sc[k]for k in ['arg0_fuse_hit','loc0_fuse_hit'])
            m=dict(suite=suite,case=c['case'],name=c['name'],N=c['N'],selected_training_sites=len(bs),actually_disabled_active_sites=len(ss),
                training_attempts_on_selected=sum(s['attempts']for s in bs),actual_disabled_prefix_executions=sum(s['prefix_entries']for s in ss),
                SPARSE_fuse_attempts=sq,SELECTIVE_fuse_attempts=cq,net_avoided_probes=sq-cq,
                training_hits_on_selected=sum(s['hits']for s in bs),SPARSE_fuse_hits=sh,SELECTIVE_fuse_hits=ch,net_lost_fuse_hits=sh-ch,
                SPARSE_rdi_fallback=bc['rdi_fallback'],SELECTIVE_rdi_fallback=sc['rdi_fallback'],SPARSE_updates=bc['rdi_own_update'],SELECTIVE_updates=sc['rdi_own_update'],
                SPARSE_ms=row['SPARSE_ms'],SELECTIVE_ms=row['SELECTIVE_FUSE_ms'],SELECTIVE_percent=row['SELECTIVE_FUSE_percent'])
            for k,v in list(m.items()):
                if isinstance(v,int)and k not in ['N','selected_training_sites','actually_disabled_active_sites']:m[k+'_per_Run']=v/c['N']
            mechanisms.append(m);table.append(row)
        rr=[r for r in table if r['suite']==suite];summary[suite]={}
        for label in LABELS:
            groups=collections.defaultdict(list)
            for r in rr:groups[r['group']if suite=='octane'else r['case']].append(r[label+'_ms'])
            assert len(groups)==(14 if suite=='octane'else 26)
            summary[suite][label]=dict(GM_ms=gm([gm(v)for v in groups.values()]),sum_ms=sum(r[label+'_ms']for r in rr))
        ref=summary[suite]['SPARSE']['GM_ms']
        for label in LABELS:summary[suite][label]['percent']=(summary[suite][label]['GM_ms']/ref-1)*100
        for label,key in [('SELECTIVE_FUSE','SELECTIVE_div_SPARSE'),('SPARSE_NO_FUSE','NO_FUSE_div_SPARSE')]:
            per=[]
            for rep in range(1,6):
                g=collections.defaultdict(list)
                for r in pairs:
                    if r['suite']==suite and r['rep']==rep:
                        c=next(c for c in CATALOG['cases'][suite]if c['case']==r['case']);g[c['group']if suite=='octane'else c['case']].append(r[key])
                per.append(gm([gm(v)for v in g.values()]))
            summary[suite][label]['per_rep_ratios']=per
        csvout(out/(suite+'_timings.csv'),rr);csvout(out/(suite+'_mechanisms.csv'),[m for m in mechanisms if m['suite']==suite])
        lines=['|项目|SPARSE ms/Run|NO_FUSE ms/Run|SELECTIVE ms/Run|SELECTIVE / SPARSE|更快对数|','|---|---:|---:|---:|---:|---:|']
        for r in rr:lines.append(f'|{r["name"]}|{r["SPARSE_ms"]:.5f}|{r["SPARSE_NO_FUSE_ms"]:.5f} ({r["SPARSE_NO_FUSE_percent"]:+.2f}%)|{r["SELECTIVE_FUSE_ms"]:.5f}|{r["SELECTIVE_FUSE_percent"]:+.2f}%|{r["SELECTIVE_FUSE_faster_pairs"]}/5|')
        lines.append('|**GM**|'+'|'.join(f'{summary[suite][l]["GM_ms"]:.5f} ({summary[suite][l]["percent"]:+.2f}%)'for l in LABELS)+'|—|—|')
        (out/(suite+'.md')).write_text('\n'.join(lines)+'\n')
    csvout(out/'all_timings.csv',table);csvout(out/'paired_ratios.csv',pairs);csvout(out/'all_mechanisms.csv',mechanisms);save(out/'summary.json',summary)
    # Explicitly split the 0%-hit overhead into observed net differences.
    micro=json.loads((HERE/'micro_parents01/summary.json').read_text());z={r['label']:r for r in micro if r['case']=='alternating'}
    A=z['A']['median_ms'];S=z['SPARSE']['median_ms'];N=z['SPARSE_NO_FUSE']['median_ms']
    split=dict(A_ms=A,SPARSE_ms=S,NO_FUSE_ms=N,SPARSE_vs_A_percent=(S/A-1)*100,NO_FUSE_vs_A_percent=(N/A-1)*100,
        SPARSE_minus_NO_FUSE_ms=S-N,NO_FUSE_minus_A_ms=N-A,removed_share_of_SPARSE_A_gap_percent=100*(S-N)/(S-A)if S!=A else None,
        interpretation='Net version differences, not a sampled cost attribution.')
    save(out/'zero_hit_cost_split.json',split)
    print('ANALYSIS_PASS',json.dumps(summary),split,flush=True)
if __name__=='__main__':main()
