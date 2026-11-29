import argparse
from common import *
def no_fuse(d):
    q = d['read_ic_prepare.inc']
    start = q.index('        if ((op == OP_get_loc0 || op == OP_get_arg0) &&')
    end = q.index('        if (op == OP_get_field || op == OP_get_field2)', start)
    d['read_ic_prepare.inc'] = q[:start] + '        /* NO_FUSE: retain ordinary argument/local loads; read IC unchanged. */\n' + q[end:]
def snapshot(d, label):
    spec = importlib.util.spec_from_file_location('bytecode_tool', PACKAGE/'tools/bytecode.py')
    mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
    _, s = mod.inspection_sources('A' if label=='A' else 'method')
    ref = s['quickjs.c'].decode()
    start = ref.index('        const char *bc_file = getenv("QJS_INSPECT_FILE");')
    end = ref.index('        JS_FreeValue(ctx, bc_root);', start) + len('        JS_FreeValue(ctx, bc_root);')
    q = d['quickjs.c']
    declaration = 'static JSValue __JS_EvalInternal(JSContext *ctx, JSValueConst this_obj,'
    q = once(q, declaration, 'static int bc_after_script(JSContext*, JSValueConst);\n' + declaration)
    q = once(q, '        ret_val = JS_EvalFunctionInternal(ctx, fun_obj, this_obj, var_refs, sf);', ref[start:end])
    d['quickjs.c'] = q + '\n' + ('#define BC_METHOD 1\n' if label != 'A' else '') + '#include "bytecode_snapshot.inc"\n'
    d['bytecode_snapshot.inc'] = (PACKAGE/'tools/bytecode_snapshot.inc').read_text()
def counters(d, label):
    q = d['quickjs.c']
    anchor = '/* argv[] is modified if (flags & JS_CALL_FLAG_COPY_ARGV) = 0. */\nstatic JSValue JS_CallInternal(JSContext *caller_ctx'
    q = once(q, anchor, ('#define WB_SPARSE 1\n' if label!='A' else '') + '#include "whitebox.inc"\n' + anchor)
    q = once(q, '    size_t alloca_size;\n', '    size_t alloca_size;\n    const uint8_t *wb_prev = NULL; int wb_prev_op = -1; uint64_t wb_local_epoch = 0;\n')
    q = once(q, 'switch (opcode = *pc++)', 'switch (opcode = wb_dispatch(b, pc, &wb_prev, &wb_prev_op, &wb_local_epoch), pc++, opcode)')
    q = once(q, 'goto *dispatch_table[opcode = *pc++];', 'goto *dispatch_table[(opcode = wb_dispatch(b, pc, &wb_prev, &wb_prev_op, &wb_local_epoch), pc++, opcode)];')
    q = once(q, ' restart:\n', ' restart:\n    wb_prev = NULL;\n')
    if label != 'A':
        q = once(q, '    JSValueConst receiver = (slot);', '    WB_ADD(opcode == OP_v6_get_arg0 ? W_ARG_TRY : W_LOC_TRY); \\\n    JSValueConst receiver = (slot);')
        q = once(q, '            pc += 5;                                                   \\\n            break;', '            WB_ADD(opcode == OP_v6_get_arg0 ? W_ARG_HIT : W_LOC_HIT); \\\n            pc += 5;                                                   \\\n            break;')
        q = once(q, '    *sp++ = JS_DupValue(ctx, receiver);', '    WB_ADD(opcode == OP_v6_get_arg0 ? W_ARG_MISS : W_LOC_MISS); \\\n    *sp++ = JS_DupValue(ctx, receiver);')
        r = d['read_ic_opcodes.inc']
        r = once(r, '        RDI_QUERY();', '        WB_ADD(keep ? W_RDI2_ENTER : W_RDI_ENTER); \\\n        RDI_QUERY();')
        r = once(r, '                        val = JS_DupValue(ctx, holder->prop', '                        WB_ADD(W_RDI2_PROTO); \\\n                        val = JS_DupValue(ctx, holder->prop')
        r = once(r, '                    RDI_COUNT(hits);', '                    WB_ADD(keep ? W_RDI2_OWN : W_RDI_OWN); \\\n                    RDI_COUNT(hits);')
        r = once(r, '        RDI_COUNT(fallback);', '        WB_ADD(keep ? W_RDI2_FALLBACK : W_RDI_FALLBACK); \\\n        RDI_COUNT(fallback);')
        # Preserve the original if body and ordering; expression adds a counter only.
        r = once(r, '                            v6_proto_update(ctx, site,', '                            (WB_ADD_EXPR(W_RDI2_PROTO_UPDATE), v6_proto_update(ctx, site,')
        r = once(r, 'p->shape, pr - p->prop);', 'p->shape, pr - p->prop));')
        r = once(r, '                        rdi_update(ctx, site,', '                        WB_ADD(keep ? W_RDI2_OWN_UPDATE : W_RDI_UPDATE); \\\n                        rdi_update(ctx, site,')
        d['read_ic_opcodes.inc'] = r
    d['quickjs.c'] = q
    d['whitebox.inc'] = (HERE/'whitebox.inc').read_text().replace('#define WB_ADD(k)', '#define WB_ADD_EXPR(k) (wb_active ? (void)wb_c[k]++ : (void)0)\n#define WB_ADD(k)')
    q = d['qjs.c']
    q = once(q, '#include "quickjs-libc.h"', '#include "quickjs-libc.h"\nextern void wb_begin(void);\nextern void wb_end(void);\nstatic JSValue wb_js_begin(JSContext*c,JSValueConst t,int n,JSValueConst*a){wb_begin();return JS_UNDEFINED;}\nstatic JSValue wb_js_end(JSContext*c,JSValueConst t,int n,JSValueConst*a){wb_end();return JS_UNDEFINED;}')
    a = '    js_std_add_helpers(ctx, argc - optind, argv + optind);'
    q = once(q, a, a + '\n    {JSValue g=JS_GetGlobalObject(ctx);JS_SetPropertyStr(ctx,g,"__wb_begin",JS_NewCFunction(ctx,wb_js_begin,"__wb_begin",0));JS_SetPropertyStr(ctx,g,"__wb_end",JS_NewCFunction(ctx,wb_js_end,"__wb_end",0));JS_FreeValue(ctx,g);}')
    d['qjs.c'] = q
def profiling(d,label):
    q=d['quickjs.c']
    q='#define SF_DIAG 1\n'+q
    if label=='SPARSE_NO_FUSE':q='#define SF_ALL_DISABLED 1\n'+q
    q=once(q,'    uint32_t four_count;','    uint32_t four_count;\n    struct SFProfile *sf_profile;')
    for key,event in [('TRY',1),('HIT',2),('MISS',3)]:
        needle=f'    WB_ADD(opcode == OP_v6_get_arg0 ? W_ARG_{key} : W_LOC_{key});'
        q=once(q,needle,needle+f' \\\n    if(wb_active)sf_fuse(b,pc,{event});')
    d['quickjs.c']=q
    r=d['read_ic_opcodes.inc']
    for needle,event in [('WB_ADD(keep ? W_RDI2_ENTER : W_RDI_ENTER);',4),('WB_ADD(keep ? W_RDI2_OWN : W_RDI_OWN);',5),('WB_ADD(keep ? W_RDI2_FALLBACK : W_RDI_FALLBACK);',6),('WB_ADD(keep ? W_RDI2_OWN_UPDATE : W_RDI_UPDATE);',7)]:
        r=once(r,needle,needle+f' \\\n        if(!keep && wb_active)sf_note(b,site-b->read_ic_sites,{event});')
    d['read_ic_opcodes.inc']=r
    d['sf_profile.inc']=(HERE/'sf_profile.inc').read_text()
    d['read_ic_prepare.inc']=once(d['read_ic_prepare.inc'],'    memcpy(linked, b->byte_code_buf, b->byte_code_len);','    b->sf_profile=sf_prof_get(ctx,b,count);\n    memcpy(linked, b->byte_code_buf, b->byte_code_len);')
def sources(label, mode):
    d = base(label)
    if label == 'SPARSE_NO_FUSE': no_fuse(d)
    if mode == 'counts': counters(d, label)
    if mode == 'counts' and label!='A':profiling(d,label)
    if label=='SELECTIVE_FUSE':
        d['quickjs.c']='#define SF_SELECTIVE 1\n'+d['quickjs.c']
        d['read_ic_prepare.inc']=once(d['read_ic_prepare.inc'],'    memcpy(linked, b->byte_code_buf, b->byte_code_len);','    SFDecision sf_choice=sf_decide(ctx,b);\n    memcpy(linked, b->byte_code_buf, b->byte_code_len);')
        d['read_ic_prepare.inc']=once(d['read_ic_prepare.inc'],'pc[1] == OP_get_field) {','pc[1] == OP_get_field && !sf_skip(&sf_choice,pos+1)) {')
        d['selected_sites.h']=(HERE/'selected_sites.h').read_text()
    if label=='SELECTIVE_FUSE' or(mode=='counts'and label!='A'):
        d['quickjs.c']=once(d['quickjs.c'],'#include "read_ic_prepare.inc"','#include "selective_prepare.inc"\n#include "read_ic_prepare.inc"')
        d['selective_prepare.inc']=(HERE/'selective_prepare.inc').read_text()
    if mode in ['counts', 'inspect']: snapshot(d, label)
    return d
def build(label, mode):
    out = HERE/'builds'; out.mkdir(exist_ok=True)
    d = sources(label, mode); stamp = out/f'{label}.{mode}.json'
    if stamp.exists():
        m=json.loads(stamp.read_text()); assert sha(m['binary'])==m['binary_sha256']
        assert set(d)==set(m['sources'])
        assert all(sha(Path(m['binary']).parent/n)==hashlib.sha256(t.encode()).hexdigest() for n,t in d.items())
        print('BUILD_EXISTS',label,mode,flush=True); return
    work=out/'work'/f'{label}.{mode}';work.mkdir(parents=True,exist_ok=False)
    for n,t in d.items():
        p=work/n;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(t)
    before=base(label)
    patch=''.join(''.join(difflib.unified_diff(before.get(n,'').splitlines(True),t.splitlines(True),fromfile='a/'+n,tofile='b/'+n))for n,t in d.items()if t!=before.get(n))
    (out/f'{label}.{mode}.patch').write_text(patch)
    cmd=['make','-j2','-o','repl.c','qjs','qjsc']
    with (out/f'{label}.{mode}.log').open('w') as f:
        r=subprocess.run(cmd,cwd=work,stdout=f,stderr=subprocess.STDOUT,env=ENV)
    assert r.returncode==0,(label,mode,out/f'{label}.{mode}.log')
    save(stamp,dict(label=label,mode=mode,parent='original A'if label=='A'else'frozen SPARSE 06aada4',
        binary=str(work/'qjs'),binary_sha256=sha(work/'qjs'),command=cmd,
        sources={n:sha(work/n)for n in d},instrumented=mode=='counts',inspection=mode in ['counts','inspect']))
    print('BUILD_PASS',label,mode,flush=True)
def main():
    a=argparse.ArgumentParser();a.add_argument('--modes',nargs='+',default=['release','counts']);a.add_argument('--labels',nargs='+',default=LABELS);args=a.parse_args()
    for mode in args.modes:
        for label in args.labels:build(label,mode)
if __name__=='__main__':main()
