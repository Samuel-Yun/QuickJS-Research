"""Preview saved editable PPTX XML, including native tables, with local fonts.

This is a layout approximation, not a PowerPoint rendering engine. Screenshots
are review artifacts; the delivered PPTX retains the editable native objects.
"""
from pathlib import Path
import html
import json
import re
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import zipfile

H = Path(__file__).resolve().parent
PPTX = H / '双槽读IC_源码白盒分析_v1.pptx'
NS = {'a': 'http://schemas.openxmlformats.org/drawingml/2006/main',
      'p': 'http://schemas.openxmlformats.org/presentationml/2006/main'}
EMU = 914400


def px(v):
    return float(v) / EMU * 100


def fill(e, default='transparent'):
    c = e.find('a:solidFill/a:srgbClr', NS) if e is not None else None
    return '#' + c.get('val') if c is not None else default


def paragraph(p):
    pp = p.find('a:pPr', NS)
    spacing = pp.find('a:lnSpc/a:spcPts', NS) if pp is not None else None
    runs = []
    maxsize = 0
    for r in p.findall('a:r', NS):
        t, rp = r.find('a:t', NS), r.find('a:rPr', NS)
        if t is None:
            continue
        size = float(rp.get('sz', '2000')) / 100 if rp is not None else 20
        maxsize = max(maxsize, size)
        latin = rp.find('a:latin', NS) if rp is not None else None
        face = latin.get('typeface') if latin is not None else 'Times New Roman'
        family = ("'DejaVu Sans Mono','AR PL UKai CN',monospace" if 'Mono' in face
                  else "'Times New Roman','Liberation Serif','AR PL UKai CN',serif")
        weight = '700' if rp is not None and rp.get('b') == '1' else '400'
        style = f'font-size:{size*100/72}px;font-family:{family};font-weight:{weight};color:{fill(rp,"#000000")}'
        runs.append('<span style="' + html.escape(style, quote=True) + '">' + html.escape(t.text or '') + '</span>')
    leading = float(spacing.get('val')) / 100 if spacing is not None else maxsize * 1.25
    # Give the inline line box the actual run font. A zero-size strut adds
    # spurious descent space, especially in dense native table rows.
    family = family if runs else "serif"
    style = f'font-size:{maxsize*100/72}px;font-family:{family};line-height:{leading*100/72}px;height:{leading*100/72}px'
    return '<p style="' + html.escape(style, quote=True) + '"><span class="natural">' + ''.join(runs) + '</span></p>'


def geom(xf):
    off, ext = xf.find('a:off', NS), xf.find('a:ext', NS)
    return [px(v) for v in (off.get('x'), off.get('y'), ext.get('cx'), ext.get('cy'))]


def render_table(shape, ident):
    off, ext = shape.find('p:xfrm/a:off', NS), shape.find('p:xfrm/a:ext', NS)
    x, y = px(off.get('x')), px(off.get('y'))
    tbl = shape.find('a:graphic/a:graphicData/a:tbl', NS)
    widths = [px(c.get('w')) for c in tbl.findall('a:tblGrid/a:gridCol', NS)]
    parts = []
    cy = y
    for ri, row in enumerate(tbl.findall('a:tr', NS)):
        rh = px(row.get('h'))
        cx = x
        for ci, cell in enumerate(row.findall('a:tc', NS)):
            pr = cell.find('a:tcPr', NS)
            ml, mr, mt, mb = [px(pr.get(n, '0')) for n in ('marL', 'marR', 'marT', 'marB')]
            content = ''.join(paragraph(p) for p in cell.findall('a:txBody/a:p', NS))
            w = widths[ci]
            style = f'left:{cx}px;top:{cy}px;width:{w}px;height:{rh}px;background:{fill(pr,"white")};padding:{mt}px {mr}px {mb}px {ml}px'
            parts.append(f'<div class="cell" style="{style}"><div class="textbox" data-id="{ident}-{ri}-{ci}" style="width:{w-ml-mr}px;height:{rh-mt-mb}px;display:flex;flex-direction:column;justify-content:center">{content}</div></div>')
            cx += w
        cy += rh
    return ''.join(parts)


def main():
    reports = []
    with zipfile.ZipFile(PPTX) as z:
        root = ET.fromstring(z.read('ppt/presentation.xml'))
        sz = root.find('p:sldSz', NS)
        w, h = px(sz.get('cx')), px(sz.get('cy'))
        files = sorted((n for n in z.namelist() if re.fullmatch(r'ppt/slides/slide\d+.xml', n)),
                       key=lambda n: int(re.search(r'slide(\d+)', n).group(1)))
        assert len(files) == 17
        assert not any(n.startswith('ppt/media/') for n in z.namelist())
        for index, name in enumerate(files, 1):
            slide = ET.fromstring(z.read(name))
            parts, outside = [], []
            for i, shape in enumerate(slide.find('p:cSld/p:spTree', NS)):
                kind = shape.tag.split('}')[-1]
                if kind == 'graphicFrame':
                    parts.append(render_table(shape, i))
                    continue
                if kind not in ('sp', 'cxnSp'):
                    continue
                sp = shape.find('p:spPr', NS)
                xf = sp.find('a:xfrm', NS)
                if xf is None:
                    continue
                x, y, sw, sh = geom(xf)
                if min(x, y) < -.1 or x + sw > w + .1 or y + sh > h + .1:
                    outside.append(i)
                if kind == 'cxnSp':
                    parts.append(f'<div style="position:absolute;left:{x}px;top:{y}px;width:{sw}px;border-top:1px solid #D4D4D4"></div>')
                    continue
                body = shape.find('p:txBody', NS)
                paras = ''.join(paragraph(p) for p in body.findall('a:p', NS)) if body is not None else ''
                style = f'left:{x}px;top:{y}px;width:{sw}px;height:{sh}px;background:{fill(sp)}'
                parts.append(f'<div class="shape textbox" data-id="{i}" style="{style}">{paras}</div>')
            document = f'''<!doctype html><meta charset="utf-8"><style>
html,body{{margin:0;width:{w}px;height:{h}px;background:white;overflow:hidden}}
.shape,.cell{{position:absolute;box-sizing:border-box;overflow:visible}}
.cell{{border:1px solid #C8C8C8}}
p{{margin:0;padding:0;white-space:pre;font-size:0;display:flex;align-items:flex-start;flex-shrink:0}}
.natural{{display:inline-block;white-space:pre}}
</style>''' + ''.join(parts) + '''
<script>
document.fonts.ready.then(()=>{
 const failures=[];
 for(const el of document.querySelectorAll('.textbox')){
  const box=el.getBoundingClientRect();
  for(const child of el.querySelectorAll('.natural')){
   const r=child.getBoundingClientRect();
   if(r.width>box.width+1||r.bottom>box.bottom+1||r.top<box.top-1)
    failures.push({id:el.dataset.id,text:child.innerText,width:r.width,available:box.width,bottom:r.bottom,parentBottom:box.bottom});
  }
 }
 const node=document.createElement('script');node.id='layout-check';node.type='application/json';
 node.textContent=JSON.stringify({status:failures.length?'FAIL':'PASS',overflow:failures});document.body.append(node);
});
</script>'''
            page, png = H / f'preview_{index}.html', H / f'preview_{index}.png'
            page.write_text(document)
            with tempfile.TemporaryDirectory(prefix='read-ic-chrome-') as profile:
                cmd = ['google-chrome', '--headless', '--no-sandbox', '--disable-gpu', '--disable-dev-shm-usage',
                       '--disable-background-networking', '--no-first-run', '--hide-scrollbars',
                       '--user-data-dir=' + profile, '--window-size=1600,900', '--force-device-scale-factor=1',
                       '--virtual-time-budget=1500', '--screenshot=' + str(png), '--dump-dom', page.as_uri()]
                r = subprocess.run(cmd, capture_output=True, text=True, timeout=45)
                (H / f'preview_{index}.chrome.log').write_text(r.stderr)
                assert r.returncode == 0 and png.exists(), r.stderr[-1200:]
                match = re.search(r'<script id="layout-check" type="application/json">(.*?)</script>', r.stdout, re.S)
                assert match, 'missing DOM layout report'
                report = json.loads(html.unescape(match.group(1)))
                report.update(slide=index, outside_canvas=outside)
                if outside:
                    report['status'] = 'FAIL'
                reports.append(report)
                print(f'PAGE {index}: {report["status"]} ({len(report["overflow"])} text overflow)', flush=True)
    from PIL import Image, ImageDraw
    contact = Image.new('RGB', (1600, 9 * 470), '#E5E5E5')
    for i in range(17):
        contact.paste(Image.open(H / f'preview_{i+1}.png').resize((800, 450)), ((i % 2) * 800, (i // 2) * 470))
        ImageDraw.Draw(contact).text(((i % 2) * 800 + 8, (i // 2) * 470 + 451), str(i + 1), fill='black')
    contact.save(H / 'preview_all.png')
    (H / 'layout_check.json').write_text(json.dumps(reports, ensure_ascii=False, indent=2) + '\n')
    print('ALL_PASS' if all(r['status'] == 'PASS' for r in reports) else 'FIX_LAYOUT')


if __name__ == '__main__':
    main()
