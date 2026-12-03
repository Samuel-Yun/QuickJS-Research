"""Generate three cumulative candidates anchored to ORTHO_INIT_NEST."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
PARENT=HERE.parents[1]/'ortho_nest_20261201/attempt01'
sys.path.insert(0,str(PARENT))
import build_nest as nest

ideas,common,once=nest.ideas,nest.common,nest.once
LABELS=('ORTHO_INIT_NEST','TYPED_LAZY','PROTO_PIC','READ_WRITE_PIC')
COUNTERS={
    'W_PIC_TYPED_GET':'new_typed_get',
    'W_PIC_TYPED_PUT':'new_typed_put',
    'W_PIC_LAZY':'late_prepare',
    'W_PIC_PROTO_FILL':'proto_extra_fill',
    'W_PIC_PROTO_HIT':'proto_extra_hit',
    'W_PIC_METHOD_FUSED':'method_fused',
    'W_PIC_OWN_UPGRADE':'own_pic_upgrade',
    'W_PIC_OWN_HIT':'own_pic_hit',
    'W_PIC_WRITE_ALT':'write_alt_hit',
}


def replace_block(s,start,end,replacement):
    return once(s,ideas.block(s,start,end),replacement)


def macro_lines(*lines):
    return ''.join(l.ljust(80)+chr(92)+'\n' for l in lines)


def typed(d):
    h=d['quickjs-opcode.h']
    h=''.join(l for l in h.splitlines(True) if not re.match(r'DEF\(typed_(get|put)_i32,',l))
    d['quickjs-opcode.h']=h.replace('typed_get_f64','typed_get_multi').replace('typed_put_f64','typed_put_multi')
    q=d['quickjs.c']
    for action in ('get','put'):
        start=f'        CASE(OP_typed_{action}_i32):'
        end='        CASE(OP_get_array_el):' if action=='get' else '        CASE(OP_put_array_el):'
        if action=='get':
            body='''        CASE(OP_typed_get_multi):
            {
                JSValue val;
                int status=typed_get_extra(ctx,sp[-2],sp[-1],&val);
                if (status>0) {
                    JS_FreeValue(ctx,sp[-2]);
                    sp[-2]=val;
                    --sp;
                    REF_COUNT(W_REF_HIT);
                    BREAK;
                }
                if (status<0)
                    typed_deopt(b,pc,OP_get_array_el);
                goto typed_get_fallback;
            }
'''
        else:
            body='''        CASE(OP_typed_put_multi):
            {
                int status=typed_put_extra(sp[-3],sp[-2],sp[-1]);
                if (status>0) {
                    JS_FreeValue(ctx,sp[-3]);
                    sp-=3;
                    REF_COUNT(W_REF_WRITE);
                    BREAK;
                }
                if (status<0)
                    typed_deopt(b,pc,OP_put_array_el);
                goto typed_put_fallback;
            }
'''
        original=ideas.block(q,start,end)
        # The generic opcode label follows its original CASE label.
        q=once(q,original,body)
        q=once(q,f'typed_deopt(b, pc, OP_{action}_array_el);',
               f'typed_miss(b,pc,obj,OP_typed_{action}_multi,OP_{action}_array_el);')
    q=q.replace('OP_typed_get_f64','OP_typed_get_multi').replace('OP_typed_put_f64','OP_typed_put_multi')
    q=once(q,'#if !SHORT_OPCODES\n        [ OP_COUNT ... 255 ] = &&case_default\n#endif',
           '        [ OP_COUNT ... 255 ] = &&case_default')
    d['quickjs.c']=q
    t=d['typed.inc']
    t=once(t,'static no_inline void typed_train','static BOOL typed_supported(unsigned kind);\n\nstatic no_inline void typed_train')
    t=replace_block(t,'    unsigned kind;','    if ((uint32_t)JS_VALUE_GET_INT(key)',
                    '    if (!typed_supported(p->class_id))\n        return;\n')
    t=once(t,'= first + kind;', '= first + (p->class_id != JS_CLASS_UINT8_ARRAY);')
    d['typed.inc']=t+'\n#include "typed_extra.inc"\n'
    d['typed_extra.inc']=(HERE/'typed_extra.inc').read_text()


def lazy(d):
    q=d['quickjs.c']
    q=once(q,'    uint8_t read_ic_ready;','    uint8_t read_ic_ready;\n    uint8_t cold_visits, cold_active;')
    st=q.index('    BOOL from_eval = FALSE;')
    en=q.index(') < 0) {',st)+len(') < 0) {')
    q=q[:st]+'''    js_free(ctx, fd);
    if (b->func_kind != JS_FUNC_NORMAL && rdi_prepare(ctx, b) < 0) {'''+q[en:]
    q=once(q,'    if (rdi_prepare(ctx, b) < 0) goto fail;','    if (b->func_kind != JS_FUNC_NORMAL && rdi_prepare(ctx, b) < 0) goto fail;')
    start='    if (!b->read_ic_ready)\n        rdi_prepare(ctx, b);'
    old=ideas.block(q,start,'\n}\n\nJSValue JS_Call(')
    q=once(q,old,'''    BOOL active=b->cold_active;
    if (!b->read_ic_ready) {
        if (b->cold_visits<2)
            b->cold_visits++;
        if (b->cold_visits==2 && !active) {
            rdi_prepare(ctx,b);
            PIC_COUNT(W_PIC_LAZY);
        } else {
            b->cold_active=1;
        }
    }
    p->class_id=JS_CLASS_BYTECODE_FUNCTION;
    JSValue ret;
    if (flags & JS_CALL_FLAG_CONSTRUCTOR)
        ret=JS_CallConstructorInternal(ctx,func_obj,this_obj,argc,(JSValue *)argv,flags);
    else
        ret=JS_CallInternal(ctx,func_obj,this_obj,JS_UNDEFINED,argc,(JSValue *)argv,flags);
    if (!b->read_ic_ready) {
        b->cold_active=active;
        p->class_id=JS_CLASS_COLD_BYTECODE_FUNCTION;
    }
    return ret;''')
    d['quickjs.c']=q


def proto(d,diag):
    d['proto.inc']=(HERE/'proto_pic.inc').read_text()
    q=d['quickjs.c']
    q=once(q,'mark_func(rt, &s->alt.proto_read->holder->header);','proto_read_mark(rt,s->alt.proto_read,mark_func);')
    # The new opcodes have distinct entries, keeping get_field borrowing unchanged.
    h=d['quickjs-opcode.h']
    d['quickjs-opcode.h']=once(h,'DEF(typed_put_multi,1,3,0,none)', '''DEF(typed_put_multi,1,3,0,none)
DEF(pic_method_loc0,1,0,1,none)
DEF(pic_method_arg0,1,0,1,none)''')
    q=once(q,'        [ OP_COUNT ... 255 ] = &&case_default','#if !SHORT_OPCODES\n        [ OP_COUNT ... 255 ] = &&case_default\n#endif')
    q=once(q,'#if !DIRECT_DISPATCH\n#define SWITCH(pc)', '''#define PIC_METHOD_BORROW(slot) do {                                       \\
    JSValue receiver=(slot), val;                                          \\
    if (JS_VALUE_GET_TAG(receiver)==JS_TAG_OBJECT) {                       \\
        JSObject *o=JS_VALUE_GET_OBJ(receiver);                             \\
        ReadICSite *s=(ReadICSite *)(pc+1+get_u32(pc+1));                    \\
        if (o->class_id==JS_CLASS_OBJECT && !o->is_exotic &&                \\
            s->secondary_offset==RDI_PROTO_SENTINEL &&                     \\
            proto_pic_try(ctx,s,o->shape,&val)) {                           \\
            *sp++=JS_DupValue(ctx,receiver);                                \\
            *sp++=val;                                                     \\
            pc+=5;                                                        \\
            PIC_COUNT(W_PIC_METHOD_FUSED);                                 \\
            break;                                                        \\
        }                                                                 \\
    }                                                                     \\
    *sp++=JS_DupValue(ctx,receiver);                                       \\
} while (0)

#if !DIRECT_DISPATCH
#define SWITCH(pc)''')
    q=once(q,'        CASE(OP_v6_get_arg0):','''        CASE(OP_pic_method_loc0): PIC_METHOD_BORROW(var_buf[0]); BREAK;
        CASE(OP_pic_method_arg0): PIC_METHOD_BORROW(arg_buf[0]); BREAK;
        CASE(OP_v6_get_arg0):''')
    q=once(q,'        if (op == OP_v6_get_loc0)', '''        if (op == OP_pic_method_loc0) { op=OP_get_loc0; bc_buf[pos]=op; }
        if (op == OP_pic_method_arg0) { op=OP_get_arg0; bc_buf[pos]=op; }
        if (op == OP_v6_get_loc0)''')
    q=once(q,'op == OP_v6_get_loc0 || op == OP_v6_get_arg0) {',
           'op == OP_v6_get_loc0 || op == OP_v6_get_arg0 ||\n            op == OP_pic_method_loc0 || op == OP_pic_method_arg0) {')
    d['quickjs.c']=q
    r=d['read_ic_prepare.inc']
    r=once(r,'        if (op == OP_get_field || op == OP_get_field2) {', '''        if ((op == OP_get_loc0 || op == OP_get_arg0) &&
            pos + 1 < b->byte_code_len && pc[1] == OP_get_field2) {
            *pc = op == OP_get_loc0 ? OP_pic_method_loc0 : OP_pic_method_arg0;
        }
        if (op == OP_get_field || op == OP_get_field2) {''')
    d['read_ic_prepare.inc']=r
    r=d['read_ic_opcodes.inc']
    start='                if (keep && site->secondary_offset == RDI_PROTO_SENTINEL) {'
    hit=['                        WB_ADD(W_RDI2_PROTO);'] if diag else []
    d['read_ic_opcodes.inc']=replace_block(r,start,'                    offset = UINT32_MAX;',
        macro_lines(start,'                    if (proto_pic_try(ctx,site,p->shape,&val)) {',
                    *hit,'                        goto name ## _done;', '                    }'))


def own(d,diag):
    h=d['read_ic_types.h']
    d['read_ic_types.h']=once(h,'        struct ProtoRead *proto_read;','        struct ProtoRead *proto_read;\n        struct OwnPIC *own_pic;')
    q=d['quickjs.c']
    d['quickjs.c']=once(q,'                else if (s->alt.secondary_shape)',
        '                else if (s->secondary_offset == RDI_OWN_PIC)\n'
        '                    own_pic_mark(rt,s->alt.own_pic,mark_func);\n'
        '                else if (s->alt.secondary_shape)')
    d['pointer.inc']=(HERE/'own_pic.inc').read_text()
    r=d['read_ic_runtime.inc']
    d['read_ic_runtime.inc']=once(r,'        else\n            js_free_shape_null(rt, s->alt.secondary_shape);',
         '        else if (s->secondary_offset == RDI_OWN_PIC)\n'
         '            own_pic_free(rt,s->alt.own_pic);\n'
         '        else\n            js_free_shape_null(rt, s->alt.secondary_shape);')
    r=d['read_ic_opcodes.inc']
    hit=['                        WB_ADD(W_SECOND_HIT);'] if diag else []
    src='                if (!keep && site->alt.secondary_shape == p->shape) {'
    pos=next(l for l in r.splitlines(True) if src in l)
    d['read_ic_opcodes.inc']=once(r,pos,macro_lines(
        '                if (!keep && site->secondary_offset == RDI_OWN_PIC) {',
        '                    offset=own_pic_probe(site,p->shape);',
        '                    if (offset != UINT32_MAX) {', *hit,
        '                        val=JS_DupValue(ctx,p->prop[offset].u.value);',
        '                        goto name ## _done;',
        '                    }',
        '                } else if (!keep && site->alt.secondary_shape == p->shape) {'))


def write(d):
    h=d['store_transition_types.h']
    d['store_transition_types.h']=once(h,'    uint32_t offset, epoch;','    uint32_t offset, epoch;\n    struct StoreSite *extra;').replace('== 32','== 40')
    r=d['store_transition_runtime.inc']
    d['store_transition_runtime.inc']=r[:r.index('static no_inline int st_slow(')]+(HERE/'write_pic_tail.inc').read_text()
    q=d['quickjs.c']
    q=once(q,'''                if (s->from) mark_func(rt, &s->from->header);
                if (s->to) mark_func(rt, &s->to->header);''','                st_mark(rt,s,mark_func);')
    before='        put_field_store:'
    after='        CASE(OP_put_field):'
    d['quickjs.c']=replace_block(q,before,after,'''        put_field_store:
            {
                StoreSite *site=&b->store_sites[get_u32(pc)&~ST_OPERAND_TAG];
                JSValue obj=sp[-2];
                pc+=4;
                XIC_COUNT(W_IC_WRITE);
                if (JS_VALUE_GET_TAG(obj)==JS_TAG_OBJECT) {
                    JSObject *p=JS_VALUE_GET_OBJ(obj);
                    if (p->shape==site->to && p->class_id==JS_CLASS_OBJECT && !p->is_exotic) {
                        set_value(ctx,&p->prop[site->offset].u.value,sp[-1]);
                        XIC_COUNT(W_IC_OVERWRITE);
                        JS_FreeValue(ctx,obj);
                        sp-=2;
                        BREAK;
                    }
                }
                sf->cur_pc=pc;
                int ret=st_miss(ctx,site,obj,sp[-1]);
                JS_FreeValue(ctx,obj);
                sp-=2;
                if (unlikely(ret<0)) goto exception;
            }
            BREAK;

''')


def sources(label,mode):
    _, clean=nest.sources(LABELS[0],mode)
    if label==LABELS[0]:
        return clean,clean
    _, d=nest.sources('ORTHO_STORE_NEST',mode) if label==LABELS[3] else (None,clean.copy())
    q=d['quickjs.c']
    d['quickjs.c']=once(q,'#include "read_ic_runtime.inc"',
        '#define PIC_COUNT(k) '+('WB_ADD(k)' if mode=='counts' else '((void)0)')+'\n#include "read_ic_runtime.inc"')
    if mode=='counts':
        wb=d['whitebox.inc']
        wb=once(wb,'W_NEST_CHILD, W_COUNT','W_NEST_CHILD, '+', '.join(COUNTERS)+', W_COUNT')
        d['whitebox.inc']=once(wb,'"nested_child_fast"\n','"nested_child_fast", '+', '.join(map(json.dumps,COUNTERS.values()))+'\n')
    typed(d)
    lazy(d)
    if label in LABELS[2:]:
        proto(d,mode=='counts')
    if label==LABELS[3]:
        own(d,mode=='counts')
        write(d)
    return clean,d


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('modes',nargs='+',choices=('release','counts','sanitize'))
    p.add_argument('--label',choices=LABELS,action='append')
    args=p.parse_args()
    ideas.HERE,ideas.sources=HERE,sources
    for mode in args.modes:
        for label in args.label or LABELS:
            if mode!='release' and label==LABELS[0]:
                continue
            ideas.build(label,mode)
