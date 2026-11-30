import re
CLEX=re.compile(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|/\*[\s\S]*?\*/|//[^\n]*|\s+|>>=|<<=|\.\.\.|->|\+\+|--|<=|>=|==|!=|&&|\|\||<<|>>|\+=|-=|\*=|/=|%=|&=|\^=|\|=|##|[A-Za-z_]\w*|\d+|\S')


def ctokens(s):
    return [m.group() for m in CLEX.finditer(s) if not m.group().isspace() and not m.group().startswith(('/*','//'))]


def separate_statements(raw):
    """Separate packed statements; retain for-header semicolons and all tokens."""
    out=[];depth=0
    for line in raw.splitlines():
        if not line.strip():continue
        prefix=line[:len(line)-len(line.lstrip())];last=0
        for match in CLEX.finditer(line):
            value=match.group()
            if value=='(':depth+=1
            elif value==')':depth-=1
            elif value==';' and depth==0:
                rest=line[match.end():]
                if rest.strip() and not rest.lstrip().startswith(('}','/*','//')):
                    out.append(line[last:match.end()] if last==0 else prefix+line[last:match.end()].lstrip())
                    last=match.end()
        if line[last:].strip():out.append(line[last:] if last==0 else prefix+line[last:].lstrip())
    result='\n'.join(out)
    assert ctokens(result)==ctokens(raw)
    return result


def extract(text,start,end,after=0):
    i=text.index(start,after);j=text.index(end,i)
    return text[i:j].rstrip(),text[:i].count('\n')+1


def wrapped(raw,width=64):
    """Whitespace-only wrapping, never break a C string or char literal."""
    rows=[]
    for line0 in raw.splitlines():
        if not line0.strip():continue
        line=line0.rstrip();base=len(line)-len(line.lstrip())
        # Historic aligned parameter declarations needlessly repeat huge indents.
        if base>20 and not line.lstrip().startswith(('*','and ')):
            line=' '*8+line.lstrip();base=8
        while len(line)>width:
            if line.lstrip().startswith('#'):break
            points=[];preferred=[]
            for token in CLEX.finditer(line):
                value=token.group()
                if value.isspace():preferred.append(token.start())
                if value.startswith('/*'):
                    preferred.extend(token.start()+i for i,c in enumerate(value) if c.isspace())
                # A lexical boundary also works for dense historic C lines.
                # The lexer keeps strings and multi-character operators whole.
                points.extend([token.start(),token.end()])
            choices=[p for p in preferred if base+12<p<=width]
            if not choices:choices=[p for p in points if base+4<p<=width]
            if not choices:break
            cut=max(choices);rows.append(line[:cut].rstrip())
            line=' '*(min(base+4,16))+line[cut:].lstrip()
        rows.append(line)
    assert ctokens('\n'.join(rows))==ctokens(raw)
    return rows


