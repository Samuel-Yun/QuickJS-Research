#!/usr/bin/env python3
"""Build and verify TYPED_EVAL_LAZY_v3 (24B 2-slot MRU) vs SINGLE16_v3 (16B tagged 1-slot)."""
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path('/home/wssy/workspace/QuickJS-Research')
SRC_V3 = ROOT / 'js-interpreter-bench/experiments/stubcache_eval_lazy_20261202/attempt04/TYPED_EVAL_LAZY_v3/builds/work/release'
SEM_JS = ROOT / 'js-interpreter-bench/experiments/stubcache_eval_lazy_20261202/attempt04/semantics.js'
ATT = ROOT / 'js-interpreter-bench/experiments/single_vs_2slot_v3_20261203/attempt01'
ATT.mkdir(parents=True, exist_ok=True)


def replace_once(text: str, old: str, new: str, label: str) -> str:
    cnt = text.count(old)
    assert cnt == 1, f'replace_once failed for {label}: count={cnt}'
    return text.replace(old, new, 1)


def apply_single16(dst: Path) -> None:
    # 1. read_ic_types.h (16-byte tagged single-slot ReadICSite)
    (dst / 'read_ic_types.h').write_text(
'''/* Experimental per-final-read-site 16B single-slot IC. */
#include "read_ic_config.h"
#define RDI_PROTO_TAG ((uintptr_t)1)
typedef struct ReadICSite {
    uintptr_t target; /* bit 0 == 0: JSShape *shape; bit 0 == 1: ProtoRead *entry */
    uint32_t prop_offset;
    JSAtom atom;
} ReadICSite;
_Static_assert(sizeof(ReadICSite) == 16, "16B single-slot read record");

typedef struct RDIFunctionDiag RDIFunctionDiag;
#ifdef READ_IC_DIAGNOSTIC
#define RDI_DPARAM , RDICounters *d
#define RDI_DARG(x) , (x)
#define RDI_COUNT(field) (++d->field)
#define RDI_REASON(field) (++d->field)
#define RDI_DLOCAL(index) RDICounters *d = &b->read_ic_diag->sites[index]
#define RDI_QUERY() rdi_diag_query(d)
#define RDI_OCCUPY() rdi_diag_occupy(d)
#define RDI_REPLACE() (++rdi_diag_shape_unref, ++rdi_diag_shape_ref, ++d->replacements)
#else
#define RDI_DPARAM
#define RDI_DARG(x)
#define RDI_COUNT(field) ((void)0)
#define RDI_REASON(field) ((void)0)
#define RDI_DLOCAL(index)
#define RDI_QUERY() ((void)0)
#define RDI_OCCUPY() ((void)0)
#define RDI_REPLACE() ((void)0)
#endif
'''
    )

    # 2. proto.inc (24B ProtoRead holding shape + holder + epoch; only allocated for keep=1 proto sites)
    (dst / 'proto.inc').write_text(
'''/* Only keep=1 inherited records allocate this entry. */
typedef struct ProtoRead {
    JSShape *shape;
    JSObject *holder;
    uint32_t epoch;
} ProtoRead;

static void proto_read_free(JSRuntime *rt, ProtoRead *entry)
{
    if (entry) {
        JSShape *shape = entry->shape;
        JSObject *holder = entry->holder;
        js_free_rt(rt, entry);
        js_free_shape_null(rt, shape);
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, holder));
    }
}

static no_inline void v6_proto_update(JSContext *ctx, ReadICSite *site,
                                     JSObject *receiver, JSObject *holder, uint32_t offset)
{
    JSRuntime *rt = ctx->rt;
    uint32_t epoch = rt->proto_epoch[site->atom & 63];
    if (!receiver->shape->is_hashed || epoch == UINT32_MAX ||
        receiver->class_id != JS_CLASS_OBJECT || receiver->is_exotic)
        return;
    JSObject *p;
    for (p = receiver->shape->proto; p; p = p->shape->proto) {
        if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !p->is_prototype)
            return;
        if (p == holder)
            break;
    }
    if (p != holder)
        return;
    uintptr_t old_slot = site->target;
    ProtoRead *entry = (old_slot & RDI_PROTO_TAG)
                           ? (ProtoRead *)(old_slot & ~RDI_PROTO_TAG) : NULL;
    JSShape *old_shape = entry ? entry->shape : (JSShape *)old_slot;
    JSObject *old_holder = entry ? entry->holder : NULL;
    if (!entry) {
        entry = js_malloc_rt(rt, sizeof(*entry));
        if (!entry)
            return;
    }
    assert(((uintptr_t)entry & RDI_PROTO_TAG) == 0);
    JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
    entry->shape = js_dup_shape(receiver->shape);
    entry->holder = holder;
    entry->epoch = epoch;
    site->target = (uintptr_t)entry | RDI_PROTO_TAG;
    site->prop_offset = offset;
    REF_COUNT(W_REF_FILL);
    js_free_shape_null(rt, old_shape);
    if (old_holder)
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, old_holder));
}
'''
    )

    # 3. pointer.inc (single-slot own update, no secondary slot / no promote)
    (dst / 'pointer.inc').write_text(
'''/* Single-slot own-property update (keep=0 never holds a ProtoRead). */
static force_inline void rdi_update_own(JSContext *ctx, ReadICSite *site,
                                        JSShape *shape, uint32_t offset RDI_DPARAM)
{
    RDI_COUNT(updates);
    REF_COUNT(W_REF_FILL);
    JSShape *old = (JSShape *)site->target;
    assert(((uintptr_t)shape & RDI_PROTO_TAG) == 0);
    js_dup_shape(shape);
    site->target = (uintptr_t)shape;
    site->prop_offset = offset;
    js_free_shape_null(ctx->rt, old);
}
'''
    )

    # 4. read_ic_runtime.inc
    (dst / 'read_ic_runtime.inc').write_text(
'''/* Included after upstream find_own_property, with shape helpers available. */
#ifdef READ_IC_DIAGNOSTIC
#include "read_ic_diag.h"
#endif
#include "proto.inc"

static force_inline uint32_t rdi_probe(ReadICSite *s, JSShape *shape RDI_DPARAM)
{
    RDI_COUNT(comparisons);
    if (s->target == (uintptr_t)shape)
        return s->prop_offset;
    return UINT32_MAX;
}

static force_inline void rdi_update(JSContext *ctx, ReadICSite *s,
                                    JSShape *shape, uint32_t offset RDI_DPARAM)
{
    RDI_COUNT(updates);
    uintptr_t old_slot = s->target;
    assert(((uintptr_t)shape & RDI_PROTO_TAG) == 0);
    js_dup_shape(shape);
    s->target = (uintptr_t)shape;
    s->prop_offset = offset;
    if (old_slot & RDI_PROTO_TAG)
        proto_read_free(ctx->rt, (ProtoRead *)(old_slot & ~RDI_PROTO_TAG));
    else
        js_free_shape_null(ctx->rt, (JSShape *)old_slot);
}
#include "pointer.inc"

static void rdi_free(JSRuntime *rt, JSFunctionBytecode *b)
{
    uint32_t i;
    for (i = 0; i < b->read_ic_count; i++) {
        ReadICSite *s = &b->read_ic_sites[i];
        JS_FreeAtomRT(rt, s->atom);
        uintptr_t slot = s->target;
        if (slot & RDI_PROTO_TAG)
            proto_read_free(rt, (ProtoRead *)(slot & ~RDI_PROTO_TAG));
        else
            js_free_shape_null(rt, (JSShape *)slot);
    }
#ifdef READ_IC_DIAGNOSTIC
    rdi_diag_release(b);
#endif
    if (b->read_ic_sites) {
        js_free_rt(rt, b->byte_code_buf);
        b->byte_code_buf = NULL;
    }
    b->read_ic_sites = NULL;
    b->read_ic_count = 0;
}
'''
    )

    # 5. read_ic_opcodes.inc (clean single-slot GET_READ_IC, zero secondary check / zero promote)
    (dst / 'read_ic_opcodes.inc').write_text(
'''/* The miss body below retains upstream GET_FIELD_INLINE's normal search. */
#define GET_READ_IC(name, keep)                                          \\
    {                                                                   \\
        uint32_t delta = get_u32(pc);                                   \\
        ReadICSite *site = (ReadICSite *)(pc + delta);                   \\
        JSValue obj = sp[-1], val;                                      \\
        JSAtom atom;                                                    \\
        JSObject *p, *origin;                                           \\
        JSProperty *pr;                                                 \\
        JSShapeProperty *prs;                                           \\
        RDI_DLOCAL((uint32_t)(site - b->read_ic_sites));                  \\
        pc += 4;                                                        \\
        RDI_QUERY();                                                    \\
        if (likely(JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT)) {            \\
            p = JS_VALUE_GET_OBJ(obj);                                  \\
            if (p->class_id == JS_CLASS_OBJECT && !p->is_exotic) {        \\
                uintptr_t target = site->target;                        \\
                if (keep && (target & RDI_PROTO_TAG)) {                 \\
                    ProtoRead *entry = (ProtoRead *)(target & ~RDI_PROTO_TAG); \\
                    if (entry->shape == p->shape &&                     \\
                        entry->epoch == ctx->rt->proto_epoch[site->atom & 63]) { \\
                        JSObject *holder = entry->holder;               \\
                        REF_COUNT(W_REF_HIT);                           \\
                        val = JS_DupValue(ctx, holder->prop[site->prop_offset].u.value); \\
                        goto name ## _done;                             \\
                    }                                                   \\
                } else if (target == (uintptr_t)p->shape) {             \\
                    RDI_COUNT(hits);                                    \\
                    val = JS_DupValue(ctx, p->prop[site->prop_offset].u.value); \\
                    goto name ## _done;                                 \\
                }                                                       \\
                RDI_COUNT(shape_misses);                                \\
            }                                                           \\
        }                                                               \\
        RDI_COUNT(fallback);                                            \\
        atom = site->atom;                                              \\
        if (likely(JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT)) {            \\
            p = origin = JS_VALUE_GET_OBJ(obj);                         \\
            for (;;) {                                                  \\
                prs = find_own_property(&pr, p, atom);                   \\
                if (prs) {                                              \\
                    if (unlikely(prs->flags & JS_PROP_TMASK)) {          \\
                        RDI_REASON(descriptor);                        \\
                        goto name ## _slow;                            \\
                    }                                                   \\
                    val = JS_DupValue(ctx, pr->u.value);                \\
                    if (p != origin) {                                 \\
                        RDI_REASON(inherited);                         \\
                        if (keep)                                       \\
                            v6_proto_update(ctx, site, origin, p, pr - p->prop); \\
                    }                                                  \\
                    else if (p->class_id != JS_CLASS_OBJECT || p->is_exotic) { RDI_REASON(special); } \\
                    else if (!p->shape->is_hashed) { RDI_REASON(unhashed); } \\
                    else {                                              \\
                        RDI_REASON(own_miss);                           \\
                        if (keep) {                                     \\
                            rdi_update(ctx, site, p->shape, pr - p->prop RDI_DARG(d)); \\
                        } else {                                        \\
                            rdi_update_own(ctx, site, p->shape, pr - p->prop RDI_DARG(d)); \\
                        }                                               \\
                    }                                                   \\
                    break;                                              \\
                }                                                       \\
                if (unlikely(p->is_exotic)) {                           \\
                    RDI_REASON(special);                               \\
                    obj = JS_MKPTR(JS_TAG_OBJECT, p);                   \\
                    goto name ## _slow;                                \\
                }                                                       \\
                p = p->shape->proto;                                    \\
                if (!p) { RDI_REASON(missing); val = JS_UNDEFINED; break; } \\
            }                                                           \\
        } else {                                                        \\
            RDI_REASON(primitive);                                     \\
        name ## _slow:                                                  \\
            sf->cur_pc = pc;                                            \\
            val = JS_GetPropertyInternal(ctx, obj, atom, sp[-1], 0);     \\
            if (unlikely(JS_IsException(val))) goto exception;          \\
        }                                                               \\
    name ## _done:                                                      \\
        if (keep) { *sp++ = val; }                                      \\
        else { JS_FreeValue(ctx, sp[-1]); sp[-1] = val; }                \\
    }
        CASE(OP_get_field_rdi):
            GET_READ_IC(get_field_rdi, 0);
            BREAK;
        CASE(OP_get_field2_rdi):
            GET_READ_IC(get_field2_rdi, 1);
            BREAK;
#undef GET_READ_IC
'''
    )

    # 6. quickjs.c (GC mark, V6_PREPARED_BORROW, OP_put_field_shared)
    q = (dst / 'quickjs.c').read_text()
    q = replace_once(
        q,
        '''            for (uint32_t ri = 0; ri < b->read_ic_count; ri++) {
                ReadICSite *s = &b->read_ic_sites[ri];
                if (s->shape)
                    mark_func(rt, &s->shape->header);
                if (s->secondary_offset == RDI_PROTO_SENTINEL)
                    mark_func(rt, &s->alt.proto_read->holder->header);
                else if (s->alt.secondary_shape)
                    mark_func(rt, &s->alt.secondary_shape->header);
            }''',
        '''            for (uint32_t ri = 0; ri < b->read_ic_count; ri++) {
                ReadICSite *s = &b->read_ic_sites[ri];
                uintptr_t target = s->target;
                if (target & RDI_PROTO_TAG) {
                    ProtoRead *pr = (ProtoRead *)(target & ~RDI_PROTO_TAG);
                    mark_func(rt, &pr->shape->header);
                    mark_func(rt, &pr->holder->header);
                } else if (target) {
                    mark_func(rt, &((JSShape *)target)->header);
                }
            }''',
        'GC mark read_ic_sites',
    )
    q = replace_once(
        q,
        'site->shape == object->shape) {',
        'site->target == (uintptr_t)object->shape) {',
        'V6_PREPARED_BORROW',
    )
    q = replace_once(
        q,
        'site->shape == p->shape && site->secondary_offset != RDI_PROTO_SENTINEL) {',
        'site->target == (uintptr_t)p->shape) {',
        'OP_put_field_shared',
    )
    (dst / 'quickjs.c').write_text(q)


def prep_src(name: str, dst: Path) -> None:
    if dst.exists():
        shutil.rmtree(dst)
    shutil.copytree(SRC_V3, dst, ignore=shutil.ignore_patterns('.obj', 'qjs', 'qjsc', '*.o', '*.a'))
    if name == 'SINGLE16_v3':
        apply_single16(dst)


def build_four_phases(name: str, src_dir: Path) -> dict:
    work = ATT / f'work_{name}'
    if work.exists():
        shutil.rmtree(work)
    shutil.copytree(src_dir, work)
    orig = (work / 'quickjs.c').read_text()
    target = 'static JSValue JS_CallInternal(JSContext *caller_ctx,'
    assert target in orig
    found = {}
    default_phase = None
    for k in [None, 1, 16, 32, 48, 64]:
        if len(found) == 4:
            break
        if k is None:
            src = orig
        else:
            pad_fn = (
                f'static __attribute__((used, noinline)) void __qjs_layout_pad(void) '
                f'{{ __asm__ volatile(".rept {k}\\nnop\\n.endr"); }}\n'
            )
            src = orig.replace(target, pad_fn + target, 1)
        (work / 'quickjs.c').write_text(src)
        subprocess.run(['make', '-C', str(work), '-j8', '-o', 'repl.c', 'qjs', 'qjsc'],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        qjs = work / 'qjs'
        nm = subprocess.check_output(['nm', '-S', str(qjs)], text=True)
        line = [ln for ln in nm.splitlines() if ln.endswith(' JS_CallInternal')][0]
        addr = int(line.split()[0], 16)
        phase = addr & 63
        if k is None:
            default_phase = phase
            shutil.copy2(qjs, ATT / f'qjs_{name}_default')
            shutil.copy2(work / 'qjsc', ATT / f'qjsc_{name}_default')
        if phase not in found:
            dst = ATT / f'qjs_{name}_m{phase:02d}'
            shutil.copy2(qjs, dst)
            found[phase] = dict(pad=k, addr=hex(addr), nm=line, binary=str(dst))
            print(f'{name:14s} phase=m{phase:02d} (pad={str(k):4s}): {line}', flush=True)
    assert set(found.keys()) == {0, 16, 32, 48}, f'missing phases for {name}: {found.keys()}'
    shutil.rmtree(work)
    return dict(default_phase=default_phase, phases=found)


def inspect_asm(name: str, binary: Path) -> dict:
    cmd = ['objdump', '-d', '--no-show-raw-insn', '--disassemble=JS_CallInternal', str(binary)]
    text = subprocess.check_output(cmd, text=True)
    insns = [l for l in text.splitlines() if re.match(r'\s*[0-9a-f]+:\s+\S', l)]
    frame = [int(m[1], 16) for l in insns[:60] if (m := re.search(r'\bsub\s+\$0x([0-9a-f]+),%rsp\s*$', l))][0]
    jumps = sum(bool(re.search(r':\s+j\w+\s', l)) for l in insns)
    print(f'ASM {name:14s}: frame=0x{frame:x}, insns={len(insns)}, jumps={jumps}', flush=True)
    return dict(frame=hex(frame), instructions=len(insns), jumps=jumps)


def build_and_run_san(src_dir: Path) -> None:
    work = ATT / 'work_SINGLE16_san'
    if work.exists():
        shutil.rmtree(work)
    shutil.copytree(src_dir, work)
    env = dict(os.environ)
    subprocess.run(
        ['make', '-C', str(work), '-j8', '-o', 'repl.c',
         'CONFIG_ASAN=y', 'CONFIG_UBSAN=y', 'qjs'],
        check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, env=env
    )
    san_qjs = work / 'qjs'
    test_js = ATT / 'single_slot_test.js'
    test_js.write_text(
'''// Stress test 16B tagged single-slot Read IC: own, proto, own<->proto flip, put_field_shared, GC cycles
function assertEq(a, b, msg) {
  if (a !== b) throw new Error((msg || "assertEq") + ": got " + a + " expected " + b);
}

// 1. Bimorphic own read + v6 borrow fusion
function readX(o) { return o.x; }
const a1 = { x: 10, y: 1 };
const a2 = { y: 2, x: 20 };
const a3 = { z: 3, x: 30 };
for (let i = 0; i < 200; i++) {
  assertEq(readX(a1), 10);
  assertEq(readX(a2), 20);
  assertEq(readX(a3), 30);
}

// 2. Proto method read + proto mutation + own shadowing + delete back to proto
function Base() {}
Base.prototype.f = function() { return this.v + 1; };
function Sub1(v) { this.v = v; this.k1 = 1; }
Sub1.prototype = Object.create(Base.prototype);
function Sub2(v) { this.k2 = 2; this.v = v; }
Sub2.prototype = Object.create(Base.prototype);

function callF(o) { return o.f(); }
const s1 = new Sub1(5);
const s2 = new Sub2(7);
for (let i = 0; i < 50; i++) {
  assertEq(callF(s1), 6);
  assertEq(callF(s2), 8);
}
// Shadow with own method (proto -> own transition on same get_field2 site!)
s1.f = function() { return this.v * 10; };
assertEq(callF(s1), 50);
assertEq(callF(s2), 8);
// Delete own shadow (own -> proto transition!)
delete s1.f;
assertEq(callF(s1), 6);
// Overwrite proto method value live
Base.prototype.f = function() { return this.v + 100; };
assertEq(callF(s1), 105);
assertEq(callF(s2), 107);
// Getter conversion on proto
Object.defineProperty(Base.prototype, 'f', {
  get() { return function() { return this.v + 1000; }; },
  configurable: true
});
assertEq(callF(s1), 1005);

// 3. OP_put_field_shared (read followed by write of same atom on own vs proto!)
function incX(o) { o.x = o.x + 1; return o.x; }
const p1 = { x: 1 };
assertEq(incX(p1), 2);
assertEq(incX(p1), 3);
const pProto = { x: 100 };
const pChild = Object.create(pProto);
assertEq(incX(pChild), 101);
assertEq(pProto.x, 100);
assertEq(pChild.x, 101);

// 4. GC cycle through ReadICSite (function -> ProtoRead -> holder -> function)
for (let k = 0; k < 100; k++) {
  const proto = {};
  function runner(o) { return o.m(); }
  proto.m = function() { return runner ? 42 : 0; };
  const inst = Object.create(proto);
  assertEq(runner(inst), 42);
}
if (typeof std !== 'undefined' && std.gc) std.gc();
print("SINGLE16_TEST_OK");
'''
    )
    for label, js in [('semantics.js', SEM_JS), ('single_slot_test.js', test_js)]:
        out = subprocess.check_output([str(san_qjs), str(js)], text=True)
        print(f'SAN {label}: PASS ({out.strip()})', flush=True)
    # Also test Release + bytecode roundtrip
    out = subprocess.check_output([str(ATT / 'qjs_SINGLE16_v3_default'), str(test_js)], text=True)
    print(f'REL single_slot_test.js: PASS ({out.strip()})', flush=True)
    out = subprocess.check_output([str(ATT / 'qjs_SINGLE16_v3_default'), str(SEM_JS)], text=True)
    print(f'REL semantics.js: PASS', flush=True)
    # Bytecode compile roundtrip
    bc_c = ATT / 'rt_test.c'
    subprocess.run([str(ATT / 'qjsc_SINGLE16_v3_default'), '-o', str(bc_c), '-c', str(test_js)], check=True)
    assert bc_c.exists() and bc_c.stat().st_size > 100
    bc_c.unlink()
    print('ROUNDTRIP qjsc -c: PASS', flush=True)
    shutil.rmtree(work)


def main():
    src_2slot = ATT / 'src_2SLOT_v3'
    src_single = ATT / 'src_SINGLE16_v3'
    prep_src('2SLOT_v3', src_2slot)
    prep_src('SINGLE16_v3', src_single)

    # Save exact diff patch
    diff = subprocess.run(['diff', '-ruN', str(src_2slot), str(src_single)],
                          capture_output=True, text=True).stdout
    (ATT / 'SINGLE16_v3.patch').write_text(diff)

    meta = {}
    meta['2SLOT_v3'] = build_four_phases('2SLOT_v3', src_2slot)
    meta['SINGLE16_v3'] = build_four_phases('SINGLE16_v3', src_single)
    meta['asm'] = {
        '2SLOT_v3': inspect_asm('2SLOT_v3', ATT / 'qjs_2SLOT_v3_default'),
        'SINGLE16_v3': inspect_asm('SINGLE16_v3', ATT / 'qjs_SINGLE16_v3_default'),
    }
    build_and_run_san(src_single)
    (ATT / 'manifest.json').write_text(json.dumps(meta, indent=2) + '\n')
    print('BUILD & VERIFY COMPLETE!', flush=True)


if __name__ == '__main__':
    main()
