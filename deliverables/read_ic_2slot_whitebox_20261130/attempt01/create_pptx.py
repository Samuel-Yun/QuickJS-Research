"""Editable source-led slides: named-read IC versus borrowed-load fusion."""
import sys, re, json, hashlib, textwrap, zipfile
import csv, collections, math, statistics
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
OUT=H/'双槽读IC_源码白盒分析_v1.pptx'
P=Presentation();P.slide_width=Inches(16);P.slide_height=Inches(9)
P.core_properties.title='双槽属性读 IC 的实现与实测'
P.core_properties.author='';P.core_properties.subject='READ_IC_2SLOT 源码白盒分析'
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

EXP=ROOT/'js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01'
METHOD=EXP/'builds/work/READ_IC_2SLOT.release'
BASE=PK/'modified'
SOURCE_REFS={}

def source(key,path,start=None,end=None):
    value=path.read_text()
    begin=value.index(start) if start else 0
    stop=value.index(end,begin) if end else len(value)
    raw=value[begin:stop].rstrip()
    SOURCE_REFS[key]=f'{path.relative_to(ROOT)}:{value[:begin].count(chr(10))+1}'
    SOURCES[key]=raw
    return raw

def display(key,raw,width=60,macro=False):
    value=normalized_macro(raw) if macro else textwrap.dedent(raw)
    rows=wrapped(value,width)
    checked(key,raw,rows)
    return rows

def explain(s,value,x,y,w,h,size=22):
    return txt(s,value,x,y,w,h,size,leading=size*1.3)

def native_cells(sh,size,leading,padding=.01):
    for row in sh.table.rows:
        for cell in row.cells:
            cell.margin_top=cell.margin_bottom=Inches(padding)
            for p in cell.text_frame.paragraphs:
                p.line_spacing=Pt(leading)
                for r in p.runs:
                    font(r,size,bold=r.font.bold)

def read_snapshot(path,name='readX'):
    return next(json.loads(line) for line in path.read_text().splitlines()
                if json.loads(line)['function']==name)

manifest=json.loads((PK/'manifest.json').read_text())
for group in ['original','modified']:
    for name,digest in manifest[group].items():
        assert hashlib.sha256((PK/group/name).read_bytes()).hexdigest()==digest
for label in ['SPARSE','READ_IC_2SLOT']:
    stamp=json.loads((EXP/'builds'/f'{label}.release.json').read_text())
    for name,digest in stamp['sources'].items():
        assert hashlib.sha256((Path(stamp['binary']).parent/name).read_bytes()).hexdigest()==digest
assert json.loads((EXP/'audit.json').read_text())['status']=='PASS'

parent_rt=(BASE/'read_ic_runtime.inc').read_text()
new_rt=(METHOD/'read_ic_runtime.inc').read_text()
new_op=(METHOD/'read_ic_opcodes.inc').read_text()
new_types=(METHOD/'read_ic_types.h').read_text()
new_q=(METHOD/'quickjs.c').read_text()
probe_raw=source('parent_probe',BASE/'read_ic_runtime.inc','static force_inline uint32_t rdi_probe(','\n#else')
update_raw=source('parent_update',BASE/'read_ic_runtime.inc','static force_inline void rdi_update(','\nstatic void v6_proto_update')
update_new_raw=source('two_slot_update',METHOD/'read_ic_runtime.inc','static force_inline void rdi_update_own(','\nstatic void v6_proto_update')
record_old=source('parent_record',BASE/'read_ic_types.h','typedef struct ReadICSite {','\n#elif RDI_CAPACITY == 4')
record_new=source('two_slot_record',METHOD/'read_ic_types.h','typedef struct ReadICSite {','\n#elif RDI_CAPACITY == 4')
v6_raw=source('V6_PREPARED_BORROW',METHOD/'quickjs.c','#define V6_PREPARED_BORROW(slot)','\n#if !DIRECT_DISPATCH')
free_raw=source('rdi_free',METHOD/'read_ic_runtime.inc','static void rdi_free(',None)
mark_raw=source('GC_mark',METHOD/'quickjs.c','            for (uint32_t ri = 0; ri < b->read_ic_count; ri++) {','\n#else')
shape_raw=source('shape_update',METHOD/'quickjs.c','/* ensure that the shape can be safely modified */\nstatic int js_shape_prepare_update(JSContext *ctx, JSObject *p,','\nstatic int js_update_property_flags')
parent_q=(BASE/'quickjs.c').read_text()
assert cut(parent_q,'#define V6_PREPARED_BORROW(slot)','\n#if !DIRECT_DISPATCH')==v6_raw
ownA=read_snapshot(H/'A_bytecode/A.snapshots.jsonl')
ownP=read_snapshot(EXP/'validation01/alternating.SPARSE.snapshot.jsonl')
ownN=read_snapshot(EXP/'validation01/alternating.READ_IC_2SLOT.snapshot.jsonl')
micros=json.loads((EXP/'validation01/micro_results.json').read_text())
phase=json.loads((EXP/'phase01/summary.json').read_text())
timings={suite:list(csv.DictReader((EXP/'analysis'/(suite+'.csv')).open())) for suite in ['octane','sunspider']}
historical={suite:list(csv.DictReader((WB/'analysis'/(suite+'_timings.csv')).open())) for suite in ['octane','sunspider']}
summary=json.loads((EXP/'analysis/summary.json').read_text())
diagnostics=json.loads((EXP/'counts01/samples.json').read_text())

# 1. The same static read receives two actual layouts.
s=slide('同一个 o.x，接收两种对象布局')
demo='''function readX(o) { return o.x; }

var a = {x: 3, a: 0};
var b = {pad: 99, x: 5};
var sequence = [a, b];

for (var i = 0; i < 24; i++)
    readX(sequence[i % sequence.length]);

var sum = 0;
for (var i = 0; i < 120; i++)
    sum += readX(sequence[i % sequence.length]);

if (sum !== 480) throw Error('wrong sum');'''
code(s,demo,.85,1.55,8.45,6.45,18.2,24,bold=['return o.x'])
txt(s,'运行时确认的属性槽',9.85,1.6,5.4,.5,23,bold=True)
table(s,['对象','prop[0]','prop[1]'],[['a','x = 3','a = 0'],['b','pad = 99','x = 5']],9.85,2.4,[1.1,2.15,2.15],.72,21)
explain(s,'同一个属性名 x，\n在两个对象里的槽号不同。',9.9,5.0,5.2,1.2,24)
explain(s,'这个读点只建立一份 IC 记录，\n记录里可以放两个布局。',9.9,6.8,5.2,1.2,22)
notes(s,'这里的主角只有 readX 中的一个 o.x。预先创建两种对象，计时或计数时只轮流把它们传入同一个读取位置。A 对象的 x 在槽 0，B 对象的 x 在槽 1，数值也不同，所以读错对象或读错槽都会导致校验失败。这是实验 JS 的主体，页面省去包裹它的 IIFE 和输出语句，保留预热和正式读取的结构。',[str(EXP/'validation01/alternating.js'),str(EXP/'validation01/micro_results.json')])

# 2. Actual buffers and the complete old update function.
s=slide('父版只记一组 shape 和槽号，换布局后重新学习')
for x,title,b in [(.85,'原版 A',ownA),(5.8,'父版 SPARSE',ownP),(10.75,'READ_IC_2SLOT',ownN)]:
    txt(s,title,x,1.38,4.4,.5,21,bold=True)
    code(s,bcrows(b),x+.04,2.02,4.35,1.25,12.8,19,bold=['get_field_rdi'])
txt(s,'父版主槽探测，节选当前编译分支',.85,3.7,6.9,.55,21,bold=True)
code(s,display('parent_probe',probe_raw,59),.9,4.4,6.9,2.5,14.0,18,bold=['s->shape == shape','s->prop_offset'])
explain(s,'shape 相同，按缓存槽号取值。\nshape 不同，继续按属性名查找。',.9,7.3,6.8,1.0,22)
txt(s,'父版完整 rdi_update',8.2,3.7,6.8,.55,21,bold=True)
code(s,display('parent_update',update_raw,59),8.25,4.4,6.9,4.1,14.0,18,bold=['js_dup_shape','s->shape =','s->prop_offset =','js_free_shape_null'])
notes(s,'上面是实际执行缓冲区中的字节码，三版 readX 函数体都只有 7 字节。父版和双槽版仍然使用同样的 v6_get_arg0 与 get_field_rdi，容量放在旁边的 IC 记录里。父版探测只比较一个 shape，失配后正常查找，再由右边这个完整函数覆盖原记录并释放旧引用。左边是节选的主槽编译分支；RDI_CAPACITY 仍为 1，副槽由新增字段和 handler 中的检查实现，未启用原来的四槽 else 分支。IC[0] 是读点记录编号，delta 定位记录，prop_offset 才是属性槽号。',['A_bytecode/A.snapshots.jsonl',str(EXP/'validation01/alternating.SPARSE.snapshot.jsonl'),str(EXP/'validation01/alternating.READ_IC_2SLOT.snapshot.jsonl'),SOURCE_REFS['parent_probe'],SOURCE_REFS['parent_update']])

# 3. The real structures and ABI assertions.
s=slide('给同一份记录追加副槽，每点多用 16 字节')
txt(s,'父版，sizeof = 24B',.85,1.45,6.9,.5,24,bold=True)
code(s,display('parent_record',record_old,59),.95,2.15,6.8,2.6,18,22)
explain(s,'shape 保存主槽的布局。\nprop_offset 是 x 在 prop[] 的槽号。\nholder_shape 用于直接原型读。\natom 保存此读点的属性名。',.95,5.5,6.8,1.8,23)
txt(s,'双槽，sizeof = 40B',8.2,1.45,6.9,.5,24,bold=True)
code(s,display('two_slot_record',record_new,60),8.3,2.15,6.8,5.65,14.0,18,bold=['secondary_shape','secondary_offset','preserve primary'])
txt(s,'主槽原字段偏移保持 0、8、16、20；统一布局让 get_field2 记录也多占 16B。',.85,8.2,14.5,.55,21)
notes(s,'新增的是一个 shape 指针和一个属性下标，加上对齐空隙，本机 x86-64 的 sizeof 从 24 变成 40。主槽四个字段仍在原位置，融合入口继续读这些字段。记录是按函数读点数量统一分配的，所以保留 receiver 的 get_field2 也增加记录空间，但本轮没有给它增加副槽读取逻辑。页面完整保留结构体和实际编译断言。',[SOURCE_REFS['parent_record'],SOURCE_REFS['two_slot_record'],str(EXP/'lifecycle01/record_sizes.json')])

# 4. Whole borrowed-load macro.
s=slide('融合入口仍然只看主槽')
vrows=['CASE(OP_v6_get_arg0):','    V6_PREPARED_BORROW(arg_buf[0]); BREAK;','']+display('V6_PREPARED_BORROW',v6_raw,71,macro=True)
code(s,vrows,.85,1.5,9.6,6.95,16.1,19.2,bold=['site->shape ==','object->prop[site->prop_offset]','pc += 5','JS_DupValue(ctx, receiver)'])
explain(s,'主槽命中\n从参数槽借用对象，\n把 o.x 压栈。\npc 从偏移 1 移到 6，\n直接执行 return。',10.95,1.7,4.3,2.6,23)
explain(s,'主槽失配\n把对象 o 压栈，\n继续进入 get_field_rdi。\n副槽由后面的 handler 检查。',10.95,5.4,4.3,2.7,22)
notes(s,'这个宏在父版和双槽版中逐字相同。它先看对象标签、普通对象类别、exotic 标记和主槽 shape。命中时压入的是字段值，pc 加 5 跳过完整的 get_field_rdi，下一次分派直接到 return。失配时压入对象，下一条读取指令仍然执行，副槽放在那里，融合入口没有第二槽探测。',[SOURCE_REFS['V6_PREPARED_BORROW']])

# 5–7. Every token of the actual read handler, continuously in source order.
raw_lines=new_op.splitlines()
parts=[]
for a,b in [(0,45),(45,75),(75,len(raw_lines))]:
    parts.append(wrapped(normalized_macro('\n'.join(raw_lines[a:b])),60))
checked('GET_READ_IC_complete',new_op,sum(parts,[]))
titles=['get_field_rdi（1/3）先查主槽，再查副槽',
        'get_field_rdi（2/3）两槽失配后，正常查找并填槽',
        'get_field_rdi（3/3）各条路径都回到原有收尾']
subtitles=['接收者来自 sp[-1]；完整宏按左列接右列阅读。',
           '普通自有数据字段的原有资格检查通过后，keep=0 才调用新更新函数。',
           'keep=0 释放临时对象引用，用属性值替换栈顶；异常仍进入原异常出口。']
for i,rows in enumerate(parts):
    s=slide(titles[i],subtitles[i])
    split=(len(rows)+1)//2
    h=6.3 if i<2 else 3.7
    for x,part in [(.85,rows[:split]),(8.2,rows[split:])]:
        code(s,part,x,2.15,6.95,h,13.6,15.8,bold=['obj = sp[-1]','rdi_probe','p->prop[offset]',
             'if (!keep','secondary_shape','secondary_offset','find_own_property','if (keep)',
             'rdi_update_own','JS_FreeValue','GET_READ_IC(get_field_rdi, 0)'])
    if i==2:
        table(s,['进入读取的路径','执行前的栈','完成后'],[
            ['handler 主槽或副槽命中','[obj]','[obj.x]'],
            ['正常查找','[obj]','[obj.x]'],
            ['前面的融合完成','空栈','[obj.x]']],.95,6.15,[6.1,4.1,4.1],.54,20)
    notes(s,[
      '先读左列，再接右列。本页把原来的主槽流程和新增的副槽完整放在一起，副槽检查位于对象 tag、class、exotic 和主槽探测之后。只有 keep 为零、已有主槽自有记录且当前布局已哈希才探副槽，匹配后读当前对象的当前槽值并直接跳到 done。副槽命中已经进入了读取 handler，仍然经历了这次分派。',
      '两槽都没有命中，后面继续执行原来的 find_own_property，先拿真实描述符。getter 等特殊描述符进入慢路径，普通自有字段还要检查普通对象、非 exotic、已哈希布局。keep 为一的读取继续用原 rdi_update 或原型更新，keep 为零才使用新的 rdi_update_own。这里缓存的是属性的位置，字段的新值每次从当前对象里读。',
      'done 标签是这几个结果的共同出口。JS_DupValue 已为读出的值增加引用，keep 为零时释放栈上的对象引用，再把同一格换成字段值。宏下面的两个 CASE 保留独立 handler 的入口。RDI_* 是原有诊断宏，未插桩 Release 中按原定义展开为空操作。'][i],[str(METHOD/'read_ic_opcodes.inc')+f'，连续段 {i+1}/3'])

# 8. Complete new update helper.
s=slide('学习新布局时，把旧主槽移给副槽')
code(s,display('two_slot_update',update_new_raw,70),.85,1.55,9.6,6.95,16.0,20.5,bold=['!s->shape','js_dup_shape','secondary_shape =','secondary_offset =','s->shape =','s->prop_offset =','js_free_shape_null'])
explain(s,'第一次填主槽\n仍用原 rdi_update。',10.95,1.8,4.3,1.2,23)
explain(s,'原来已有主槽 A\n新布局 B 进入主槽，\nA 的引用和槽号移给副槽。',10.95,3.65,4.3,1.8,23)
explain(s,'先发布两槽的新状态，\n再释放被淘汰的副槽。\n已有 A 的引用直接转移。',10.95,6.4,4.3,1.9,22)
notes(s,'这个完整函数只在原来的自有字段学习已经通过时调用，常走的主槽命中不会进入它。主槽为空、存在 holder 或遇到相同 shape 时保留原更新行为。正常学习不同 shape 时先持有新布局，把旧主槽的引用转交给副槽，然后发布新主槽，最后释放旧副槽。被移走的旧主槽已经有引用，所以转移时无需再增减一次引用计数。',[SOURCE_REFS['two_slot_update']])

# 9. Tiny cold run: actual aggregate counters plus a source-derived state trace.
s=slide('从空缓存开始，A、B、A、B 怎样经过两槽',
        '表中状态按源码逐步推演；下面的次数来自四次实际调用，结果和为 16。')
table(s,['读取对象','读取前主 / 副槽','本次路径','读取后主 / 副槽','结果'],[
 ['A','空 / 空','查找并学习','A / 空','3'],
 ['B','A / 空','两槽失配，查找并学习','B / A','5'],
 ['A','B / A','副槽命中','B / A','3'],
 ['B','B / A','主槽融合命中','B / A','5']],.85,2.15,[2.0,3.25,4.25,3.3,1.5],.72,20)
cold={label:json.loads((H/'cold_counts'/(label+'.counts.json')).read_text())['counters'] for label in ['SPARSE','READ_IC_2SLOT']}
table(s,['四次调用的实测计数','融合命中','副槽命中','普通查找','更新'],[
 ['SPARSE',str(cold['SPARSE']['arg0_fuse_hit']),'0',str(cold['SPARSE']['rdi_fallback']),str(cold['SPARSE']['rdi_own_update'])],
 ['双槽',str(cold['READ_IC_2SLOT']['arg0_fuse_hit']),str(cold['READ_IC_2SLOT']['secondary_hit']),str(cold['READ_IC_2SLOT']['rdi_fallback']),str(cold['READ_IC_2SLOT']['rdi_own_update'])]],.85,6.25,[5.0,2.3,2.3,2.35,2.35],.60,20)
notes(s,'先看冷缓存的第一笔，A 需要正常查找。B 到来时两槽失配，再查找一次，旧 A 移到副槽。第三笔 A 从副槽读出 3，缓存仍是主 B、副 A，所以第四笔 B 可以在融合入口直接读出 5。状态表是由源代码规则逐步推演的，下面实际诊断的融合一次、副槽一次、查找两次和更新两次与推演一致。',['cold_trace.js','cold_counts/{SPARSE,READ_IC_2SLOT}.json',SOURCE_REFS['two_slot_update']])

# 10. Full free helper and the actual new marking block.
s=slide('副槽持有的 shape，也要标记和释放')
txt(s,'完整 rdi_free',.85,1.4,7.3,.5,22,bold=True)
code(s,display('rdi_free',free_raw,64),.95,2.05,7.25,6.55,13.6,16.0,bold=['secondary_shape','holder_shape','s->shape'])
txt(s,'函数字节码的 GC 标记，节选',8.65,1.4,6.7,.5,22,bold=True)
mark_rows=wrapped(normalized_macro(mark_raw,12),53)
checked('GC_mark',mark_raw,mark_rows)
code(s,mark_rows,8.75,2.05,6.5,4.3,14.4,18,bold=['secondary_shape'])
explain(s,'主槽移到副槽时，已有引用随它转移。\n副槽被替换时，释放旧副槽的引用。\n函数被释放时，清理两槽。',8.7,6.65,6.5,1.9,22)
notes(s,'副槽里的 shape 是强引用。对象暂时不再出现时，记录仍持有它，GC 因而需要从函数字节码继续标记这个布局。副槽被淘汰时在更新函数里释放，整个函数字节码销毁时由左侧完整 rdi_free 清理两槽。右侧是 GC 的实际当前编译分支节选，未展示未启用的 else 分支；这部分新增行只有 secondary_shape 的标记。',[SOURCE_REFS['rdi_free'],SOURCE_REFS['GC_mark'],str(EXP/'lifecycle01/gate.json')])

# 11. Full shape COW helper proves why old cached offsets stay protected.
s=slide('对象改布局时，shape 守卫让读取回到正常查找')
code(s,display('shape_update',shape_raw,78),.85,1.5,9.6,7.05,15.1,18.4,bold=['sh->is_hashed','ref_count != 1','js_clone_shape','p->shape = sh','is_hashed = FALSE'])
explain(s,'缓存持有原 shape，\n它的引用数因此增加。',10.95,1.8,4.3,1.2,23)
explain(s,'删除字段或改成 getter 时，\n共享的已哈希布局先克隆，\n对象转去新的 shape。\n旧槽号留在旧布局记录里。',10.95,3.7,4.3,2.4,22)
explain(s,'已验证\n删 x 后返回 undefined；\n改 getter 后每次调用 getter；\nGC 和 ASan/UBSan 通过。',10.95,6.6,4.3,1.9,21)
notes(s,'shape 缓存能安全使用槽号，靠的是布局变化时的实际保护。缓存持有已哈希 shape 后，修改对象的描述符会在这个函数里发现引用数不为一，先克隆，再把对象指向新布局。以后对象当前 shape 与旧缓存不同，就不会继续按旧槽读取。测试里把 x 删除并加上 z，或把 x 改成 getter，都保持父版的结果和 getter 调用次数。',[SOURCE_REFS['shape_update'],str(EXP/'semantics.js'),str(EXP/'lifecycle01/gate.json')])

# 12. Requested three micro cases plus a standalone-handler control.
s=slide('预热后，两种布局能留住；三种布局仍要淘汰',
        '每组先预热 24 次，再统计 120 次逻辑读取；下表均为独立计数构建。')
names={'stable':'稳定 A','alternating':'A/B 交替','three_shapes':'A/B/C 轮转','alternating_arg1':'arg1 的 A/B'}
rows=[]
for row in micros:
    c=row['counts']['counters']
    rows.append([names[row['test']],'SPARSE' if row['label']=='SPARSE' else '双槽',
      f'{c["arg0_fuse_hit"]+c["loc0_fuse_hit"]} / {c["arg0_fuse_miss"]+c["loc0_fuse_miss"]}',
      str(c['rdi_own_hit']),f'{c["secondary_probe"]} / {c["secondary_hit"]}',str(c['rdi_fallback']),
      str(c['rdi_own_update']),str(c['secondary_eviction'])])
table(s,['输入','版本','融合中 / 失配','主槽中','副槽探 / 中','查找','更新','淘汰'],rows,.85,2.15,[2.35,1.8,2.35,1.55,2.2,1.4,1.4,1.25],.59,17)
explain(s,'arg1 控制组没有融合：handler 主槽和副槽各命中 60 次，仍然消掉反复查找。',.95,8.0,14.1,.65,21)
notes(s,'稳定布局的主槽和融合没有被副槽逻辑打断，所以副槽探测为零。A/B 交替时主 B 和副 A 都留下来，查找与更新都变为零。超过容量的 A/B/C 每次都还是失配，继续正常查找、更新并淘汰旧副槽。最后的 arg1 控制组绕过融合入口，让我们看到 handler 主槽 60 次、副槽 60 次，两个命中来自不同位置。',[str(EXP/'validation01/micro_results.json')])

# 13. A real supplemental diagnostic shows the pinned-primary effect.
s=slide('读过一次 B，后面的 A 可能一直留在副槽')
phase_js='''function readX(o) { return o.x; }
var a = {x: 3, a: 0};
var b = {pad: 99, x: 5};

for (var i = 0; i < 24; i++) readX(a);
readX(b);

// 只统计下面 120 次读取
var sum = 0;
for (var i = 0; i < 120; i++)
    sum += readX(a);'''
code(s,phase_js,.85,1.6,8.5,5.3,19.0,26)
table(s,['最后 120 次','融合命中','副槽命中','查找'],[
 ['SPARSE','119','0','1'],['双槽','0','120','0']],9.95,1.85,[2.0,1.15,1.15,1.0],.72,17)
explain(s,'双槽一直保持\n主槽 B，副槽 A。',10.0,4.9,5.2,1.2,25)
explain(s,'A 每次都先融合失配，\n压入对象，再进入 handler。',10.0,6.65,5.2,1.35,23)
txt(s,'副槽命中不交换记录，省掉查找的同时，也可能保留一个已经不常用的主槽。',.85,8.2,14.4,.55,21)
notes(s,'这不是额外修改策略，而是用一个很短的输入观察本轮既定规则。SPARSE 在最后一段第一次遇到 A 时查找并把 A 学回主槽，后面 119 次直接融合。双槽认为副槽已经可以读 A，所以保持主 B、副 A，后面的 120 次 A 都要进入 handler。输出数值两版一致，这个例子解释了为什么副槽命中很高时也可能更慢。页面 JS 是原诊断脚本的主体，begin/end 标记和 IIFE 放在附件。',[str(EXP/'phase01/phase.counts.js'),str(EXP/'phase01/summary.json')])

# 14. Actual full benchmark mechanism and independent Release times.
delta=next(r for r in timings['octane'] if r['name']=='DeltaBlue')
s=slide('DeltaBlue 的副槽命中，多数来自原融合路径',
        '独立计数覆盖完整 N=512 的 Run 区间；时间取未插桩 Release。')
fields=[('融合命中','fused_hits'),('handler 主槽命中','handler_main_hits'),('副槽命中','secondary_hits'),
        ('普通查找','normal_lookups'),('更新','updates'),('总分派','total_dispatch')]
table(s,['完整 Run 区间计数','SPARSE','双槽'],[[label,f'{int(delta["SPARSE_"+key]):,}',f'{int(delta["READ_IC_2SLOT_"+key]):,}']for label,key in fields],.9,2.1,[6.1,4.1,4.1],.64,22)
txt(s,f'查找减少 {int(delta["lookups_saved"]):,} 次；融合命中减少 {int(delta["fused_hits_lost"]):,} 次。',.95,7.05,14.1,.55,23)
txt(s,f'Release  {float(delta["SPARSE_ms"]):.4f} → {float(delta["READ_IC_2SLOT_ms"]):.4f} ms/Run  （{float(delta["change_percent"]):+.2f}%）',.95,8.0,14.1,.60,25,bold=True)
notes(s,'读取总量两版相同，handler 的主槽命中数也完全一样。新增加的约 2521 万次副槽命中，主要对应原来的约 2516 万次融合命中损失，真正少掉的正常查找约 5.4 万次。因此新增命中不能全部解释成少做按名查找，更多读取实际上多执行了一次字段读分派。未插桩 Release 同批单轮慢 5.82%，计数版打印的时间没有放进这张时间表。',[str(EXP/'analysis/comparison.csv'),str(EXP/'analysis/all_counts.csv')])

# 15. Keep the local win and the unexplained Tree win visibly separate.
s=slide('Splay 减少了查找，Tree 的时间变化还需另查')
splay=next(r for r in timings['octane'] if r['name']=='Splay')
tree=next(r for r in timings['sunspider'] if r['name']=='access-binary-trees')
table(s,['项目','SPARSE ms/Run','双槽 ms/Run','变化'],[
 ['Splay',f'{float(splay["SPARSE_ms"]):.4f}',f'{float(splay["READ_IC_2SLOT_ms"]):.4f}',f'{float(splay["change_percent"]):+.2f}%'],
 ['access-binary-trees',f'{float(tree["SPARSE_ms"]):.4f}',f'{float(tree["READ_IC_2SLOT_ms"]):.4f}',f'{float(tree["change_percent"]):+.2f}%']],.9,1.6,[5.4,3.3,3.3,2.3],.65,22)
table(s,['Run 区间的原始计数','Splay，原 → 新','Tree，原 → 新'],[
 ['普通查找',f'{int(splay["SPARSE_normal_lookups"]):,} → {int(splay["READ_IC_2SLOT_normal_lookups"]):,}',f'{int(tree["SPARSE_normal_lookups"]):,} → {int(tree["READ_IC_2SLOT_normal_lookups"]):,}'],
 ['更新',f'{int(splay["SPARSE_updates"]):,} → {int(splay["READ_IC_2SLOT_updates"]):,}',f'{int(tree["SPARSE_updates"]):,} → {int(tree["READ_IC_2SLOT_updates"]):,}'],
 ['副槽命中',f'0 → {int(splay["READ_IC_2SLOT_secondary_hits"]):,}','0 → 0']],.9,4.0,[4.2,5.5,4.6],.67,21)
explain(s,'Tree 的读 IC 次数相同，构造相关字节码减少；触发原因尚未定位。\n零副槽探测的 bitops-nsieve-bits 也慢了 10.38%，这一差异同样尚未定位。',.95,7.45,14.1,1.0,21)
notes(s,'Splay 本轮有直接的查找减少证据，同时 Release 时间改善 2.19%，仍然是一轮筛选。Tree 的副槽没有命中，读 IC 的融合和查找计数一样，不能用副槽读取解释它的 17.49% 改善。其 put_field 少了约 2839 万次、return_undef 少了约 946 万次，构造相关执行发生变化，但这轮没有继续定位触发原因。还有没有副槽探测的项目变慢，所以不能把整体时间差都算成探测本身的成本。',[str(EXP/'results.md'),str(EXP/'counts01/samples.json')])

# 16–17. Entire suites, exactly one native table per page.
def gm(values):
    return math.exp(statistics.mean(math.log(x)for x in values))

def full_table(suite,title):
    current=timings[suite]
    old={r['case']:r for r in historical[suite]}
    rows=[]
    a_groups=collections.defaultdict(list)
    for row in current:
        hist=old[row['case']]
        assert int(row['N'])==int(hist['N'])
        av=float(hist['A_median_ms'])
        a_groups[row['group']if suite=='octane'else row['case']].append(av)
        rows.append([row['name'],f'{av:.4f}',f'{float(row["SPARSE_ms"]):.4f}',
                     f'{float(row["READ_IC_2SLOT_ms"]):.4f}',f'{float(row["change_percent"]):+.2f}%'])
    a_gm=gm([gm(v)for v in a_groups.values()])
    st=summary[suite]
    rows.append(['整体 GM',f'{a_gm:.4f}',f'{st["SPARSE"]["GM_ms"]:.4f}',f'{st["READ_IC_2SLOT"]["GM_ms"]:.4f}',f'{st["change_percent"]:+.2f}%'])
    s=slide(f'{title} 完整耗时，双槽相对父版 {st["change_percent"]:+.2f}%')
    txt(s,'单位 ms/Run；A 为 11 月 29 日五轮中位数，父版和双槽为 11 月 30 日同批单轮。',.75,1.22,14.5,.55,17.5)
    y=2.02 if suite=='octane'else 1.86
    height=.325 if suite=='octane'else .225
    size=16.0 if suite=='octane'else 12.8
    widths=[5.0,2.5,2.5,2.65,1.65]
    sh=table(s,['表项','原版 A（历史）','父版 SPARSE','READ_IC_2SLOT','相对父版'],rows,.85,y,widths,height,size)
    native_cells(sh,size,17.0 if suite=='octane'else 13.8,.01 if suite=='octane'else .008)
    sh.table.rows[0].height=Inches(.42 if suite=='octane'else .36)
    sh.table.rows[len(rows)].height=Inches(.36 if suite=='octane'else .32)
    for j in range(5):
        for r in sh.table.cell(0,j).text_frame.paragraphs[0].runs:font(r,15.0 if suite=='octane'else 13.3,bold=True)
        for r in sh.table.cell(len(rows),j).text_frame.paragraphs[0].runs:font(r,size,bold=True)
    metric='Octane 按 14 个 suite 分层等权 GM。' if suite=='octane'else 'SunSpider 按 26 项等权 GM。'
    notes(s,'三版都是相同输入和 N 的毫秒每 Run。A 沿用最近一次读融合白盒实验的五轮中位数，父版和双槽用本轮同批单次结果，因此与 A 的比较跨批次。最后一列只计算双槽相对本批父版的耗时变化，正数更慢。'+metric+'原始出场顺序有一批试跑，修正后按每套内部交替先后重跑正式一轮，表中仅使用正式 timing01。',[str(WB/'analysis'/(suite+'_timings.csv')),str(EXP/'analysis'/(suite+'.csv')),str(EXP/'timing01/protocol.json')])
    return [dict(suite=suite,case=r['case'],name=r['name'],N=int(r['N']),A_history_median_ms=float(old[r['case']]['A_median_ms']),SPARSE_current_ms=float(r['SPARSE_ms']),READ_IC_2SLOT_current_ms=float(r['READ_IC_2SLOT_ms']),vs_parent_percent=float(r['change_percent']),A_batch='20261129;median of 5',parent_child_batch='20261130;same batch;single process')for r in current]

data=full_table('octane','Octane')+full_table('sunspider','SunSpider')
with (H/'slide_data.csv').open('w',newline='') as f:
    w=csv.DictWriter(f,fieldnames=list(data[0]));w.writeheader();w.writerows(data)

assert len(P.slides)==17
for index,s in enumerate(P.slides,1):
    for sh in s.shapes:
        assert sh.left>=0 and sh.top>=0 and sh.left+sh.width<=P.slide_width+100 and sh.top+sh.height<=P.slide_height+100,(index,sh.name)
P.save(OUT)
(H/'source_blocks.json').write_text(json.dumps(dict(blocks=SOURCES,locations=SOURCE_REFS),ensure_ascii=False,indent=2)+'\n')
(H/'notes.md').write_text('\n\n'.join(f'## {i}\n'+s.notes_slide.notes_text_frame.text for i,s in enumerate(P.slides,1))+'\n')
(H/'content_audit.json').write_text(json.dumps(dict(slides=17,code_token_checks=AUDIT,
    all_data_cases=len(data),original_A_batch='20261129 median of 5',parent_child_batch='20261130 single',
    source_manifest_sha256=hashlib.sha256((PK/'manifest.json').read_bytes()).hexdigest(),
    pptx_sha256=hashlib.sha256(OUT.read_bytes()).hexdigest()),ensure_ascii=False,indent=2)+'\n')
print('PPTX_CREATED',OUT)
print('SOURCE_TOKEN_AUDIT_PASS',len(AUDIT),'blocks; read-handler rows',list(map(len,parts)))

