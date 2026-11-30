"""Editable source-led slides: named-read IC versus borrowed-load fusion."""
import sys, re, json, hashlib, textwrap, zipfile
from pathlib import Path
sys.path.insert(0,'/tmp/read-ic-slide-deps')
from pptx import Presentation
from pptx.util import Inches,Pt
from pptx.dml.color import RGBColor
from pptx.enum.shapes import MSO_SHAPE
from pptx.enum.text import MSO_AUTO_SIZE,MSO_ANCHOR
from pptx.oxml.xmlchemy import OxmlElement
from c_format import ctokens,wrapped,separate_statements
H=Path(__file__).resolve().parent
ROOT=H.parents[2];PK=ROOT/'js-interpreter-bench/on_demand_ctor_cache'
WB=ROOT/'js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01'
SEL=ROOT/'js-interpreter-bench/experiments/selective_fuse_20261129/attempt01'
OUT=H/'属性读IC与get_arg0_白盒分析_v1.pptx'
P=Presentation();P.slide_width=Inches(16);P.slide_height=Inches(9)
P.core_properties.title='属性读 IC 是否必须绑定 get_arg0：源码与执行路径'
P.core_properties.author='';P.core_properties.subject='冻结 SPARSE，读 IC 与指令融合'
CN='KaiTi';EN='Times New Roman';MONO='DejaVu Sans Mono'
AUDIT=[];SOURCES={};LAYOUT=[]
def rgb(x):return RGBColor.from_string(x)
def font(r,size=22,face=EN,bold=False):
    r.font.name=face;r.font.size=Pt(size);r.font.bold=bold;r.font.color.rgb=rgb('000000')
    rp=r._r.get_or_add_rPr();rp.set('lang','zh-CN')
    for tag,value in [('a:latin',face),('a:ea',CN),('a:cs',face)]:
        q=rp.find('{http://schemas.openxmlformats.org/drawingml/2006/main}'+tag.split(':')[1])
        if q is None:q=OxmlElement(tag);rp.append(q)
        q.set('typeface',value)
def rect(s,x,y,w,h,fill='F5F5F5',stroke=None):
    q=s.shapes.add_shape(MSO_SHAPE.RECTANGLE,Inches(x),Inches(y),Inches(w),Inches(h))
    q.fill.solid();q.fill.fore_color.rgb=rgb(fill)
    if stroke:q.line.color.rgb=rgb(stroke);q.line.width=Pt(.5)
    else:q.line.fill.background()
    return q
def txt(s,value,x,y,w,h,size=22,bold=False,face=EN,leading=None):
    if value:
        h=max(h,len(value.splitlines())*(leading or size*1.25)/72+.13)
    q=s.shapes.add_textbox(Inches(x),Inches(y),Inches(w),Inches(h));q.name=value[:65]
    tf=q.text_frame;tf.clear();tf.word_wrap=False;tf.auto_size=MSO_AUTO_SIZE.NONE
    tf.margin_top=tf.margin_bottom=tf.margin_left=tf.margin_right=0
    for i,line in enumerate(value.splitlines()or['']):
        p=tf.paragraphs[0]if i==0 else tf.add_paragraph();p.space_before=Pt(0);p.space_after=Pt(0);p.line_spacing=Pt(leading or size*1.25)
        r=p.add_run();r.text=line;font(r,size,face,bold)
    return q
def code(s,lines,x,y,w,h,size=17,leading=None,bold=(),background=True):
    if isinstance(lines,str):lines=lines.splitlines()
    leading=leading or size*1.2
    need=len(lines)*leading/72+.10
    assert need<=h+.02,('code height',len(P.slides),len(lines),need,h)
    if background:rect(s,x-.12,y-.12,w+.24,h+.2)
    q=txt(s,'',x,y,w,h,size,face=MONO,leading=leading);q.name='Editable source / bytecode'
    for i,line in enumerate(lines):
        p=q.text_frame.paragraphs[0]if i==0 else q.text_frame.add_paragraph();p.space_before=Pt(0);p.space_after=Pt(0);p.line_spacing=Pt(leading)
        r=p.add_run();r.text=line;font(r,size,MONO,i in bold or any(k in line for k in bold if isinstance(k,str)))
    return q
def slide(title,sub=None):
    s=P.slides.add_slide(P.slide_layouts[6]);s.background.fill.solid();s.background.fill.fore_color.rgb=rgb('FFFFFF')
    txt(s,title,.65,.36,14.7,.58,28)
    line=s.shapes.add_connector(1,Inches(.65),Inches(1.06),Inches(15.35),Inches(1.06));line.line.color.rgb=rgb('D4D4D4');line.line.width=Pt(.6)
    if sub:txt(s,sub,.67,1.25,14.6,.72,21,leading=25)
    return s
def notes(s,body,refs=()):
    s.notes_slide.notes_text_frame.text=body+'\n\n源码 / 数据：\n'+'\n'.join(refs)
def table(s,headers,rows,x,y,widths,row_h=.62,size=21,header_size=None):
    sh=s.shapes.add_table(len(rows)+1,len(headers),Inches(x),Inches(y),Inches(sum(widths)),Inches(row_h*(len(rows)+1)))
    tb=sh.table
    for j,w in enumerate(widths):tb.columns[j].width=Inches(w)
    for i,row in enumerate([headers,*rows]):
        tb.rows[i].height=Inches(row_h)
        for j,value in enumerate(row):
            c=tb.cell(i,j);c.fill.solid();c.fill.fore_color.rgb=rgb('EEEEEE'if i==0 else'FFFFFF')
            pr=c._tc.get_or_add_tcPr()
            for side in ['lnL','lnR','lnT','lnB']:
                e=OxmlElement('a:'+side);e.set('w','6350');f=OxmlElement('a:solidFill');v=OxmlElement('a:srgbClr');v.set('val','C8C8C8');f.append(v);e.append(f);pr.append(e)
            c.margin_left=c.margin_right=Inches(.09);c.margin_top=c.margin_bottom=Inches(.055);c.vertical_anchor=MSO_ANCHOR.MIDDLE
            tf=c.text_frame;tf.clear();tf.word_wrap=False
            for k,line in enumerate(str(value).splitlines()):
                p=tf.paragraphs[0]if k==0 else tf.add_paragraph();p.space_before=Pt(0);p.space_after=Pt(0);p.line_spacing=Pt(size*1.15)
                r=p.add_run();r.text=line;font(r,header_size or size if i==0 else size,bold=i==0)
    return sh
def cut(text,a,b):
    i=text.index(a);return text[i:text.index(b,i)].rstrip()
def normalized_macro(raw,dedent=4):
    lines=[]
    for line in raw.splitlines():
        line=line.rstrip().removesuffix('\\').rstrip()
        if line.startswith(' '*dedent):line=line[dedent:]
        if line:lines.append(line)
    return '\n'.join(lines)
def checked(key,raw,display):
    expected=raw.replace('\\\n','\n');actual='\n'.join(display)if isinstance(display,list)else display
    assert ctokens(expected)==ctokens(actual),key
    AUDIT.append(dict(block=key,status='PASS',tokens=len(ctokens(actual))))
    SOURCES[key]=raw
def bc(folder,engine,name):
    records=[json.loads(l)for l in (folder/(engine+'.snapshots.jsonl')).read_text().splitlines()]
    return next(b for b in records if b['function']==name)
def bcrows(b,with_record=False):
    spec=__import__('importlib.util',fromlist=['spec_from_file_location']);sp=spec.spec_from_file_location('bytecode_reader',PK/'tools/bytecode.py');m=spec.module_from_spec(sp);sp.loader.exec_module(m)
    rows=[]
    for o in b['opcodes']:
        operand=m.operand(o)
        if 'binding'in o:operand+=' ('+o['binding']+')'
        rows.append(f'{o["pc"]:2d}  {o["name"]:<18} {operand}'.rstrip())
    if with_record:
        for r in b['read_sites']:rows.append(f'IC[{r["index"]}] x: 自有字段, offset={r["offset"]}')
    return rows

manifest=json.loads((PK/'manifest.json').read_text())
for group in ['original','modified']:
    for n,h in manifest[group].items():assert hashlib.sha256((PK/group/n).read_bytes()).hexdigest()==h
a=(PK/'original/quickjs.c').read_text();m=(PK/'modified/quickjs.c').read_text()
op=(PK/'modified/read_ic_opcodes.inc').read_text();rt=(PK/'modified/read_ic_runtime.inc').read_text();prep=(PK/'modified/read_ic_prepare.inc').read_text()
types=(PK/'modified/read_ic_types.h').read_text()
v6=cut(m,'#define V6_PREPARED_BORROW(slot)','\n#if !DIRECT_DISPATCH')
afull=cut(a,'#define GET_FIELD_INLINE(name, keep, is_length)','\n        CASE(OP_get_field):')
afmt=wrapped(normalized_macro(afull,12),61);checked('A_GET_FIELD_INLINE',afull,afmt)
getparts=[];raw=op.splitlines()
for i,j in [(0,38),(38,65),(65,90)]:getparts.append(wrapped(normalized_macro('\n'.join(raw[i:j])),55))
checked('GET_READ_IC_complete',op,sum(getparts,[]))
record=cut(types,'typedef struct ReadICSite {','\n#elif RDI_CAPACITY == 4')
probe=cut(rt,'static force_inline uint32_t rdi_probe(','\nstatic force_inline void rdi_update')
update=cut(rt,'static force_inline void rdi_update(','\nstatic void v6_proto_update')
proto=cut(rt,'static void v6_proto_update(','\nstatic void rdi_free')
for key,text in [('ReadICSite',record),('rdi_probe',probe),('rdi_update',update),('v6_proto_update',proto)]:checked(key,text,wrapped(text,55))
prepare_loop=prep[prep.index('    for (pos = 0;',prep.index('    b->read_ic_count = count;')):prep.index('    assert(index == count);')].rstrip()
pfmt=wrapped(textwrap.dedent(prepare_loop),73);checked('rdi_prepare_rewrite_loop',prepare_loop,pfmt)
vfmt=[
 '#define V6_PREPARED_BORROW(slot) do {',
 '    JSValueConst receiver = (slot);',
 '    if (JS_VALUE_GET_TAG(receiver) == JS_TAG_OBJECT) {',
 '        JSObject *object = JS_VALUE_GET_OBJ(receiver);',
 '        ReadICSite *site =',
 '            (ReadICSite *)(pc + 1 + get_u32(pc + 1));',
 '        if (object->class_id == JS_CLASS_OBJECT &&',
 '            !object->is_exotic &&',
 '            site->shape == object->shape) {',
 '            *sp++ = JS_DupValue(ctx,',
 '                object->prop[site->prop_offset].u.value);',
 '            pc += 5;',
 '            break;',
 '        }',
 '    }',
 '    *sp++ = JS_DupValue(ctx, receiver);',
 '} while (0)']
checked('V6_PREPARED_BORROW_complete',v6,vfmt)
ownA=bc(H/'demo_bytecode','A','ownRead');ownS=bc(H/'demo_bytecode','method','ownRead')
secondA=bc(H/'access_bytecode','A','readSecond');secondS=bc(H/'access_bytecode','method','readSecond')
localA=bc(H/'access_bytecode','A','readLocal');localS=bc(H/'access_bytecode','method','readLocal');branchS=bc(H/'access_bytecode','method','branchRead')

# 1 — keep the user's original example, no title/cover page.
s=slide('看到两条指令相邻，是否就必须一起使用？')
txt(s,'原来的 bytecode_demo.js',.75,1.28,7.3,.4,22)
demo=(H/'bytecode_demo.js').read_text()
demo=demo.replace('function construct(x, y) { return new Pair(x, y); }',
                  'function construct(x, y) {\n    return new Pair(x, y);\n}')
demo=demo.replace('if (sum !== 700 || Object.getPrototypeOf(empty) !== Pair.prototype)',
                  'if (sum !== 700 ||\n    Object.getPrototypeOf(empty) !==\n        Pair.prototype)')
demo=[l for l in demo.splitlines() if not l.startswith('//')]
code(s,demo,.85,1.95,7.1,6.35,16.7,20.0,bold=['function ownRead'])
txt(s,'ownRead 的实际执行字节码',8.45,1.28,6.7,.4,22)
txt(s,'原版 A',8.5,1.95,6.3,.35,21,bold=True)
code(s,bcrows(ownA),8.55,2.5,6.6,1.30,17.5,22)
txt(s,'冻结 SPARSE',8.5,4.05,6.3,.35,21,bold=True)
code(s,bcrows(ownS),8.55,4.6,6.6,1.3,17.0,22,bold=['v6_get_arg0','get_field_rdi'])
txt(s,'这一个读点同时用了读 IC 和指令融合。\n先分清它们各自做了什么。',8.5,6.55,6.6,1.25,24,leading=31)
txt(s,'两版函数体都是 7 字节，IC 记录另算。',8.5,8.02,6.6,.55,21)
notes(s,'沿用上次的完整脚本，Pair 和 construct 负责提供对象，先只沿 ownRead 往下看。A 与 SPARSE 的函数体都是 7 字节，旁边的 IC 记录另算。两条指令出现在同一个例子里，还不能说明读取缓存必须依赖第一个参数。',[str(PK/'tests/bytecode_demo.js'),'demo_bytecode/{A,method}.snapshots.jsonl'])

# 2 — full upstream inline macro.
s=slide('A 的 get_field 仍然要按名字查找属性',
        '空栈 → [obj] → [3] → 返回 3；inline 指代码内联，不代表已有访问点缓存。')
txt(s,'CASE(OP_get_arg0): *sp++ = JS_DupValue(ctx, arg_buf[0]); BREAK;',.8,2.0,14.4,.38,17,face=MONO)
txt(s,'CASE(OP_get_field): GET_FIELD_INLINE(get_field, 0, 0); BREAK;',.8,2.43,14.4,.38,17,face=MONO)
split=(len(afmt)+1)//2
for x,part in [(.8,afmt[:split]),(8.18,afmt[split:])]:
    code(s,part,x,3.05,6.97,5.6,12.8,14.4,bold=['find_own_property','JS_DupValue(ctx, pr->u.value)','JS_FreeValue(ctx, sp[-1])','sp[-1] = val'])
notes(s,'get_arg0 先给对象增加一份临时引用，再把它放到栈顶。get_field 通过 atom 表示的属性名调用 find_own_property，找到数据槽后取值，最后释放临时对象引用，把栈顶换成字段值。A 这里已经有内联的常规查找快路；IC 要额外记住布局和槽号，才能在后续命中时省掉按名查找。宏完整保留，只调整换行和续行符显示。',[str(PK/'original/quickjs.c')+' : OP_get_arg0 / GET_FIELD_INLINE'])

# 3 — direct counterexample and measured hit count.
s=slide('第二个参数也能命中读 IC')
code(s,['function readSecond(ignored, o) {','    return o.x;','}'],.9,1.5,8.1,1.45,22,27)
txt(s,'C 中的加载入口',9.4,1.5,5.8,.4,22,bold=True)
code(s,['CASE(OP_get_arg1):','    *sp++ = JS_DupValue(ctx, arg_buf[1]);','    BREAK;'],9.45,2.1,5.7,1.55,16.5,20)
txt(s,'A',.9,3.6,6.8,.4,22,bold=True);txt(s,'SPARSE',8.3,3.6,6.8,.4,22,bold=True)
code(s,bcrows(secondA),.95,4.2,6.9,1.5,17.0,22)
code(s,bcrows(secondS),8.35,4.2,6.8,1.5,17.0,22,bold=['get_field_rdi'])
table(s,['统计接下来的 100 次读取','融合尝试','读 handler 命中'],[['先预热 20 次，保持相同布局','0','100 / 100']],.85,6.3,[8.8,2.4,3.1],.7,21)
txt(s,'没有 v6_get_arg0，读 IC 仍然实际命中了。',.9,8.05,14.2,.5,25,bold=True)
notes(s,'先看反例：对象来自第二个参数，所以加载的是 get_arg1。实际字节码里仍然生成了 get_field_rdi，而且单独计数证明预热后的 100 次读取全部在这个 handler 中命中。第一个参数只被当作占位参数，没有通过它读取对象。缓存最终填充的快照只能证明状态，这里的命中数来自独立诊断。',['access_examples.js','access_bytecode/{A,method}.snapshots.jsonl','arg1_probe.js','arg1_counts/SPARSE.counts.json'])

# 4 — entire real rewrite loop.
s=slide('准备阶段的两个 if，决定的是两件事')
code(s,pfmt,.85,1.45,9.55,7.05,15.2,18.0,bold=['op == OP_get_loc0','pc[1] == OP_get_field','op == OP_get_field || op == OP_get_field2','*pc = (op == OP_get_field)'])
txt(s,'第一条规则：是否融合',10.85,1.65,4.5,.45,23,bold=True)
txt(s,'只接受相邻的\nget_arg0 / get_loc0\n后接 get_field。',10.85,2.35,4.5,1.7,22,leading=29)
txt(s,'第二条规则：安排读 IC',10.85,4.4,4.5,.45,23,bold=True)
txt(s,'get_field 本身会改成\nget_field_rdi。\n这里没有要求前一条\n必须加载 arg0。',10.85,5.1,4.5,2.0,22,leading=29)
txt(s,'有记录，还要符合填槽和\n布局匹配条件，才能命中。',10.85,7.5,4.5,.9,21,leading=26)
notes(s,'从代码看，上面的 if 才负责把普通加载改成融合前缀，条件明确只写了 arg0 和 loc0。下面的 if 负责给字段读取安排记录，它不检查上一条是不是 arg0。循环里的写入共享分支也原样保留，避免把两条读取规则从实际准备流程中剪成另一种实现。整函数前面的分配失败处理会保留普通执行镜像，完整原文件放在源码附件。',[str(PK/'modified/read_ic_prepare.inc')])

# 5 — record + full actual probe, including inactive capacity branch.
s=slide('IC 记录属于读点；对象从哪里来，不写在记录里')
txt(s,'本版配置与单槽记录',.85,1.4,6.8,.4,22,bold=True)
code(s,wrapped('#define RDI_CAPACITY 1\n'+record,55),.95,2.0,6.9,2.65,16.8,20,bold=['JSShape *shape','prop_offset','JSAtom atom'])
txt(s,'shape：上次缓存的对象布局\natom：属性名 x 的内部表示\nprop_offset：x 在 prop[] 中的槽号\nholder_shape：直接原型缓存使用',.9,5.2,7.0,2.3,22,leading=31)
txt(s,'IC[0] 是记录编号，不是属性槽号。',.9,7.85,7.0,.55,22,bold=True)
txt(s,'完整 rdi_probe（本版只编译 #if 分支）',8.2,1.4,6.8,.4,22,bold=True)
pr=wrapped(probe,55)
code(s,pr,8.3,2.0,6.95,6.5,14.3,16.3,bold=['s->shape == shape','return s->prop_offset;','return UINT32_MAX'])
notes(s,'这份记录里没有 arg0 或 arg1 的编号，保存的是属性名、布局和属性槽号。探测函数接收调用者传来的当前 shape，匹配时返回 prop_offset，失配时返回 UINT32_MAX。本版 RDI_CAPACITY 是 1，所以只执行上面的单槽分支；源码里的四槽 else 分支也完整保留在屏幕上，但它不参与本版编译。不同对象只要布局相同，就可以命中同一记录。',[str(PK/'modified/read_ic_types.h'),str(PK/'modified/read_ic_runtime.inc')])

# 6–8 — all tokens in GET_READ_IC remain visible, in order.
titles=['GET_READ_IC（1/3）：从栈顶取对象，自己检查缓存',
        'GET_READ_IC（2/3）：没有命中，就查找并学习',
        'GET_READ_IC（3/3）：特殊情况回退，最后统一处理栈']
subs=['get_field_rdi 只要求 sp[-1] 是本次接收者，不要求它来自 arg_buf[0]。',
      'find_own_property 给出描述符 prs 和值槽 pr；缓存仍由正常查找结果建立。',
      'keep=0：把 [obj] 换成 [值]；keep=1：保留 receiver，给后续方法调用使用。']
comments=[
 '本例 keep=0，走 rdi_probe；命中后按槽号读取，并跳到 done。',
 '自有普通数据字段、普通对象、已哈希布局满足时，才调用 rdi_update。',
 '普通与融合入口失配后，都可以回到这套原有的栈清理和异常出口。']
for i,rows in enumerate(getparts):
    s=slide(titles[i],subs[i]);split=(len(rows)+1)//2
    for x,part in [(.85,rows[:split]),(8.2,rows[split:])]:
        code(s,part,x,2.15,6.95,5.95,14.5,17.0,bold=['obj = sp[-1]','ReadICSite *site','rdi_probe','p->prop[offset]','find_own_property','rdi_update','get_field_rdi, 0','JS_FreeValue','JS_GetPropertyInternal','goto name ## _done'])
    txt(s,comments[i],.85,8.25,14.5,.45,22)
    note=[
      '先看 JSValue obj = sp[-1]：这就是不依赖参数编号的直接证据。handler 消费自己的四字节操作数，定位 IC 记录，再检查对象与 shape；own 命中就按缓存槽号读当前值。keep=1 的 holder 分支服务于 get_field2_rdi 的直接原型读取，ownRead 的 keep=0 不走它。',
      '这里先正常查描述符，访问器或特殊描述符交给慢路径。找到自有普通数据槽后，只有普通对象、非 exotic 且布局已哈希才更新缓存；pr - p->prop 是两个属性槽指针相减，得到元素下标。继承属性不会在这个 keep=0 的自有字段记录中学习成命中，keep=1 有另一段直接原型条件。',
      '需要完整语义时调用 JS_GetPropertyInternal，异常仍然走原异常出口。done 标签把不同来源的结果收在一起，keep=0 释放栈上临时对象引用，再用属性值替换它。最后两个 CASE 表明：get_field_rdi 与 get_field2_rdi 都是独立入口，不需要先执行融合指令。'][i]
    notes(s,note,[str(PK/'modified/read_ic_opcodes.inc')+f' : 连续段 {i+1}/3'])

# 9 — helper definitions are complete, not a hand-wavy "update cache" box.
s=slide('更新记录时，先保留新布局，再释放旧布局',
        '屏幕上是两个完整更新函数；本例自有字段调用左边的 rdi_update。')
for x,title,rawsource in [(.85,'自有字段更新',update),(8.2,'直接原型更新',proto)]:
    txt(s,title,x,2.0,6.9,.4,23,bold=True)
    rows=wrapped(rawsource,55);code(s,rows,x+.08,2.6,6.9,5.5,14.5,17,bold=['js_dup_shape','s->shape =','s->prop_offset =','js_free_shape_null'])
txt(s,'新 shape 与槽号先发布；旧引用的释放仍按原规则进行。',.85,8.25,14.5,.45,22)
notes(s,'rdi_update 记录的是布局和槽号，不是把这次读出的 3 永久存进缓存。先给新 shape 增加引用，更新记录，再释放旧 shape 和 holder；对象以后改值而布局不变，命中仍会读取当前槽里的新值。右边保留完整原型更新函数，便于对照上一页 keep=1 分支；它也遵循先发布、后释放的顺序。',[str(PK/'modified/read_ic_runtime.inc')])

# 10 — full V6 and exact PC arithmetic.
s=slide('v6_get_arg0 提前完成读取，命中才跳过后一条')
code(s,['CASE(OP_v6_get_arg0):', '    V6_PREPARED_BORROW(arg_buf[0]); BREAK;','',*vfmt],.85,1.48,9.7,6.98,17.1,20.0,bold=['receiver = (slot)','pc + 1 + get_u32','site->shape ==','object->prop[site->prop_offset]','pc += 5','JS_DupValue(ctx, receiver)'])
txt(s,'进入 CASE 时，\npc 已经指向偏移 1。',10.9,1.6,4.4,.85,22,leading=28)
txt(s,'pc + 1 → 偏移 2\n该处的 u32 = 6\nIC → 偏移 2 + 6 = 8',10.9,2.8,4.3,1.65,20,face=MONO,leading=30)
txt(s,'命中：只压入 o.x\npc += 5：从 1 到 6\n下一条执行 return。',10.9,4.9,4.3,1.65,22,leading=30)
txt(s,'失配：压入 o\n继续执行 get_field_rdi。',10.9,7.0,4.3,1.1,22,leading=30)
notes(s,'解释器取走 opcode 时就把 pc 加了一，所以执行偏移 0 的 v6 指令时，pc 已指向偏移 1 的字段读 opcode。pc+1 指向四字节 delta，读到 6 后加到这个操作数字段地址，得到偏移 8 的同一份 IC。命中时借用参数槽里的对象，压入的是属性值，随后 pc 从 1 加 5 到 6，直接执行 return；失配时压入的才是对象。参数槽仍持有对象，因此借用路径不用先增加这份临时对象引用。',[str(PK/'modified/quickjs.c')+' : OP_v6_get_arg0 / V6_PREPARED_BORROW','demo_bytecode/method.snapshots.jsonl'])

# 11 — local slot versus argument slot, actual compiler output.
s=slide('换成局部变量时，融合入口是 v6_get_loc0')
code(s,['function readLocal(o) {','    var obj = o;','    if (!obj) return 0;','    return obj.x;','}'],.9,1.5,7.0,2.45,21,26)
txt(s,'参数：arg_buf[0] 中的 o\n局部量：var_buf[0] 中的 obj',.95,4.5,7.0,1.25,23,leading=32)
code(s,['CASE(OP_get_loc0):','    *sp++ = JS_DupValue(ctx, var_buf[0]); BREAK;','CASE(OP_v6_get_loc0):','    V6_PREPARED_BORROW(var_buf[0]); BREAK;'],.95,6.3,7.0,1.7,14.6,20,bold=['V6_PREPARED_BORROW'])
txt(s,'SPARSE 的实际执行字节码',8.3,1.5,6.7,.4,22,bold=True)
code(s,bcrows(localS),8.4,2.2,6.75,4.4,16.9,23,bold=['v6_get_loc0','get_field_rdi'])
txt(s,'偏移 7：加载局部槽 0；\n偏移 8：仍是读 IC。',8.35,7.1,6.6,1.1,23,leading=31)
notes(s,'get_arg 读取调用者传来的参数，get_loc 读取当前函数保存的局部变量，它们最后都可以把对象放到操作数栈。本例先做空值检查，编译后在偏移 7 确实保留了一次独立 get_loc0，于是准备阶段把它换成 v6_get_loc0。若只是紧邻赋值再读取，编译器可能合成 set_loc0，所以要看最终字节码，不能只看 JS 写法猜有没有融合。当前实现只专门融合 arg0 和 loc0，其他槽上的字段读仍能独立用 IC。',['access_examples.js','access_bytecode/method.snapshots.jsonl',str(PK/'modified/quickjs.c')+' : OP_get_loc0 / OP_v6_get_loc0'])

# 12 — direct entry is a reason the standalone handler must remain valid.
s=slide('有的控制流会直接进入 get_field_rdi')
code(s,['function branchRead(a, b, flag) {','    return (flag ? b : a).x;','}'],.9,1.5,9.5,1.65,22,28)
code(s,bcrows(branchS),.95,3.7,7.0,4.0,16.9,23,bold=['goto8','v6_get_arg0','get_field_rdi'])
txt(s,'flag 为真：',8.45,3.6,6.6,.45,24,bold=True)
txt(s,'get_arg1 把 b 压栈\n偏移 4 直接跳到偏移 7\n由 get_field_rdi 读取 b.x。',8.45,4.25,6.6,1.65,23,leading=31)
txt(s,'flag 为假：',8.45,6.3,6.6,.45,24,bold=True)
txt(s,'执行偏移 6 的 v6_get_arg0，\n尝试融合读取 a.x。',8.45,6.95,6.6,1.1,23,leading=31)
notes(s,'这段代码在字节码上保留了一个合法的字段读入口。flag 为真时先把 b 放到栈上，然后从偏移 4 跳到 7，根本没有执行前面的 v6 指令。flag 为假才会执行偏移 6 的融合前缀；两条路线共用偏移 7 的读记录。独立 handler 不仅服务于第二个参数，也服务于这种直接进入读取指令的控制流。',['access_examples.js','access_bytecode/method.snapshots.jsonl'])

# 13 — source + independent mechanism counts; no timing substituted.
s=slide('一份缓存，两处检查：形状失配时可能重复探测',
        '各组先预热 20 次，再统计 100 次读取；缓存状态不清空。')
table(s,['输入与入口','融合尝试 / 命中','读 handler 进入 / 命中','回退 / 更新'],[
 ['arg0，同布局','100 / 100','0 / 0','0 / 0'],
 ['arg1，同布局','0 / 0','100 / 100','0 / 0'],
 ['arg0，两种布局交替','100 / 0','100 / 0','100 / 100'],
 ['分支两条路线交替','50 / 0','100 / 0','100 / 100'],
],.85,2.15,[4.65,3.0,4.1,2.5],.77,20,20)
txt(s,'命中：前缀读同一份记录 → 直接取值 → 跳过 handler',.95,6.5,14.1,.6,24)
txt(s,'普通对象仅 shape 失配：前缀失败 → 压入对象 → handler 再探测 → 正常查找',.95,7.35,14.1,.8,22)
notes(s,'两处检查读的是同一个访问点记录，不是各自有一份缓存。稳定布局命中后不会进入 handler，所以不发生第二次检查；在这组普通对象、仅 shape 不匹配的输入上，失配后才会重复探测，再走正常查找并更新。arg1 的 100 次命中证明独立读 IC 的路径确实执行了。分支例子里只有一半路线经过前缀，不能把所有字段读都数成融合尝试。',[str(WB/'validation04/counts.json'),'arg1_counts/SPARSE.counts.json'])

# 14 — ablation: exact patch + executed bytecode, no hot runtime switch.
s=slide('只关融合，读 IC 依然可以命中')
patch=(WB/'builds/SPARSE_NO_FUSE.release.patch').read_text().splitlines()
code(s,patch,.9,1.55,14.1,3.6,14.2,17.1,bold=['-        if','-            *pc','+        /* NO_FUSE'])
table(s,['同一个 ownRead','偏移 0','偏移 1','偏移 6'],[
 ['A','get_arg0','get_field x','return'],
 ['SPARSE','v6_get_arg0','get_field_rdi x','return'],
 ['NO_FUSE','get_arg0','get_field_rdi x','return']],.9,5.65,[3.5,3.8,4.5,2.5],.63,21)
txt(s,'NO_FUSE：同布局预热后，100 次读 handler 命中；读取缓存仍保留。',.95,8.3,14.2,.5,22)
notes(s,'实验只在准备阶段删去前缀改写，不是在每次读取时加一个关闭开关。后面的字段读仍生成 get_field_rdi，所以它会自己完成 shape 探测、读取、失配查找和更新。NO_FUSE 的同布局独立计数为 100 次 handler 进入、100 次 own 命中。用它对照 SPARSE，才是在看融合这一步的净效果，不能把整版相对 A 的收益全算成融合。',[str(WB/'builds/SPARSE_NO_FUSE.release.patch'),str(WB/'validation04/stable_arg.SPARSE_NO_FUSE.json')])

# 15 — existing full-suite evidence, explicitly the same-batch whitebox run.
s=slide('融合确实省时间，但不是每一项都明显',
        '0bdaf6e 白盒实验：A、SPARSE、NO_FUSE 同批，43 项各五个新进程。')
table(s,['套件','SPARSE 相对 NO_FUSE','SPARSE 相对 A'],[
 ['Octane 整体 GM','−3.00%','−8.09%'],['SunSpider 整体 GM','−0.14%','−3.77%']],.9,2.05,[5.1,4.6,4.6],.73,24)
table(s,['项目','融合命中 / Run','命中 ÷ A 总分派','SPARSE / NO_FUSE'],[
 ['Richards','89,504','9.32%','−19.12%'],['DeltaBlue','136,943','10.12%','−11.13%'],['Boyer','753,731','4.46%','−3.48%']],.9,4.8,[3.6,3.5,3.6,3.6],.68,21)
txt(s,'Richards、DeltaBlue 的融合命中中，loc0 分别占 93.4%、97.1%。',.95,8.1,14.2,.55,22)
notes(s,'这里引用已经完成的同批五轮白盒实验，没有为 PPT 重新跑全集。Octane 按 14 个 suite 分层等权，SunSpider 按 26 项等权；都是耗时，负数更快。9.32% 和 10.12% 只是按 A 总分派量归一化的机制计数，不是时间提速上限；融合还省掉临时引用等工作，不同指令成本也不一样。这两项主要来自 loc0，再次说明不要把整个读取优化理解成只围绕第一个参数。',[str(WB/'analysis/summary.json'),str(WB/'analysis/fusion_total.csv'),str(WB/'analysis/fusion_by_prefix.csv')])

# 16 — retain the current cost decomposition without introducing another IC design.
s=slide('零命中时，关融合也没有消掉全部额外耗时',
        '另一组独立微测：相同 JS、134,217,728 次读取，两种布局交替；SPARSE 融合命中为 0。')
table(s,['版本','五次中位数','相对 A'],[['A','3,778.4 ms','—'],['SPARSE','4,050.1 ms','+7.19%'],['NO_FUSE','3,969.5 ms','+5.06%']],.9,2.15,[5.1,4.6,4.6],.78,24)
txt(s,'关融合回收 80.6 ms，约占额外耗时的 29.6%。',.95,6.05,14.1,.7,26,bold=True)
txt(s,'NO_FUSE 仍有 134,217,728 次常规回退和缓存更新。\n余下 191.2 ms 尚未定位到具体函数。',.95,7.05,14.1,1.2,23,leading=31)
notes(s,'这页把“关融合”和“关读 IC”分开：NO_FUSE 仍然执行原来的读 IC 失配和更新流程。零命中微测中，关闭融合只回收约三成相对 A 的额外时间，剩余五个百分点没有消失。这里比较的是版本净差，不是采样得到的某个 C 函数耗时占比。属性读 IC 不必绑定 get_arg0；当前 v6 前缀才是依赖后续 get_field_rdi 的那层融合，下一步定位剩余成本应继续拆读 IC 本身。',[str(SEL/'micro_parents01/summary.csv'),str(SEL/'analysis/zero_hit_cost_split.json')])

assert len(P.slides)==16
for i,s in enumerate(P.slides,1):
    for sh in s.shapes:
        if sh.has_text_frame:
            for p in sh.text_frame.paragraphs:
                for r in p.runs:
                    assert str(r.font.color.rgb)=='000000'
        assert sh.left>=0 and sh.top>=0 and sh.left+sh.width<=P.slide_width+100 and sh.top+sh.height<=P.slide_height+100,(i,sh.name)
P.save(OUT)
(H/'source_blocks.json').write_text(json.dumps(SOURCES,ensure_ascii=False,indent=2)+'\n')
(H/'content_audit.json').write_text(json.dumps(dict(slides=16,all_text_black=True,no_footer=True,editable_native_shapes=True,code_token_checks=AUDIT,
    source_manifest_sha256=hashlib.sha256((PK/'manifest.json').read_bytes()).hexdigest(),pptx_sha256=hashlib.sha256(OUT.read_bytes()).hexdigest()),ensure_ascii=False,indent=2)+'\n')
(H/'notes.md').write_text('\n\n'.join(f'## {i}\n'+s.notes_slide.notes_text_frame.text for i,s in enumerate(P.slides,1))+'\n')
print('PPTX_CREATED',OUT)
print('SOURCE_TOKEN_AUDIT_PASS',len(AUDIT),'blocks')
print('rows',dict(A=len(afmt),prepare=len(pfmt),GET=[len(r)for r in getparts],probe=len(wrapped(probe,55))))
