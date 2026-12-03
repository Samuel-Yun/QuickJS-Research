"""Rebuild the original controls and add only the full-L1 admission gate."""
import argparse
import json
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / 'attempt01'
sys.path.insert(0, str(PREVIOUS))
import build_stub as prior

BASE, SCOPED = prior.BASE, prior.SCOPED
STUB = 'STUBCACHE_V8_v2'
LABELS = (BASE, SCOPED, STUB)
common, pic, builder = prior.common, prior.pic, prior.v2.ideas


def sources(label, mode):
    previous = prior.STUB if label == STUB else label
    parent, source = prior.sources(previous, mode)
    if mode == 'release':
        manifest = json.loads((PREVIOUS/previous/'builds/release.json').read_text())
        assert prior.hashes(source) == manifest['sources']
    if label != STUB:
        return parent,source
    gated = source.copy()
    # For keep=1 alt may hold a ProtoRead. Never read that union as a shape.
    gated['read_ic_opcodes.inc'] = prior.once(source['read_ic_opcodes.inc'],
        'if (stub_cache_probe(ctx, p, atom, &val))',
        'if (site->shape && (keep || site->alt.secondary_shape) && stub_cache_probe(ctx, p, atom, &val))')
    return source,gated


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('mode',nargs='+',choices=('release','counts','sanitize'))
    cli.add_argument('--label',action='append',choices=LABELS)
    p = cli.parse_args()
    gcc = subprocess.check_output(['gcc','--version'],text=True).splitlines()[0]
    for label in prior.LABELS:
        frozen = json.loads((PREVIOUS/label/'builds/release.json').read_text())
        assert frozen['compiler']==gcc and '15.2.0' in gcc
        assert frozen['command']==['make','-j2','-o','repl.c','qjs','qjsc']
    builder.HERE,builder.sources = HERE,sources
    for mode in p.mode:
        for label in p.label or LABELS:
            if label != BASE or mode == 'release':
                builder.build(label,mode)
