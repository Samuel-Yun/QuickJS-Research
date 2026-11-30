from common import *
def main():
    rows=json.loads((HERE/'training01/samples.json').read_text());mic=json.loads((HERE/'micro_parents01/counts.json').read_text());sites={};flat=[]
    inputs=[]
    for r in rows+[r for r in mic if r['label']=='SPARSE']:
        inputs.append(dict(case=r['case'],script_sha256=r['script_sha256'],binary_sha256=r['binary_sha256']))
        for s in r['profile']['sites']:
            assert s['attempts']==s['hits']+s['misses'];assert s['prefix_entries']==s['attempts']
            k=(s['function_id'],s['read_pc']);flat.append(dict(case=r['case'],**s))
            if k not in sites:sites[k]=dict(s)
            else:
                t=sites[k]
                for field in ['function','file','line','column','bytecode_len','argc','locals','kind']:assert t[field]==s[field],(k,field)
                for f in ['prefix_entries','attempts','hits','misses','handler','own','fallback','updates']:t[f]+=s[f]
    selected=[]
    for k,s in sites.items():
        if s['attempts']>=1024 and s['hits']*100<s['attempts']*5:selected.append(s)
    selected.sort(key=lambda s:(s['bytecode_len'],s['function_id'],s['read_pc']))
    lines=['/* Offline profile policy: >=1024 attempts, <5% hits. No runtime training. */',
       'typedef struct SFSelected {uint32_t len;uint64_t a,b;uint32_t pc;}SFSelected;',
       '#define SF_SELECTED_COUNT '+str(len(selected)), 'static const SFSelected sf_selected[] = {']
    for s in selected:lines.append('{%d,UINT64_C(0x%s),UINT64_C(0x%s),%d},'%(s['bytecode_len'],s['function_id'][:16],s['function_id'][16:],s['read_pc']))
    if not selected:lines.append('{0,0,0,0},')
    lines+=['};'];(HERE/'selected_sites.h').write_text('\n'.join(lines)+'\n')
    save(HERE/'selection.json',dict(rule=dict(min_attempts=1024,max_hit_percent_exclusive=5),offline_same_input_potential=True,
       inputs=inputs,selected=selected,header_sha256=sha(HERE/'selected_sites.h'),heldout_used=False))
    csvout(HERE/'training_sites.csv',flat);csvout(HERE/'selected_sites.csv',selected)
    print('SELECTED',len(selected),'of',len(sites),'static candidates',flush=True)
if __name__=='__main__':main()
