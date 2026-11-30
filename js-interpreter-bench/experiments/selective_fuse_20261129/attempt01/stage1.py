from common import *
def main():
    out=HERE/'parent_semantics01';out.mkdir()
    for script in [TESTS/'property_reads.js',TESTS/'safety.js']:
        ref=None
        for label in ['A','SPARSE','SPARSE_NO_FUSE']:
            for mode in ['release','counts']:
                r=capture(label,script,out/f'{script.stem}.{label}.{mode}.json',mode)
                if ref is None:ref=r['stdout']
                assert r['stdout']==ref
    for script,args in [('micro.py',['parents']),('train.py',[])]:
        print('STAGE',script,args,flush=True)
        r=subprocess.run([sys.executable,str(HERE/script),*args],env=ENV,cwd=HERE)
        assert r.returncode==0,script
if __name__=='__main__':main()
