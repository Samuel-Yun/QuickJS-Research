from common import *
def main():
    commands=[['build.py','--modes','release','counts'],['validate.py'],['measure.py','timing'],['measure.py','counts'],['control.py'],['analyze.py']]
    for cmd in commands:
        if cmd[0]=='validate.py'and(HERE/'validation_gate.json').exists():continue
        print('STAGE',cmd,flush=True)
        r=subprocess.run([sys.executable,str(HERE/cmd[0]),*cmd[1:]],cwd=HERE,env=ENV)
        assert not r.returncode,cmd
    save(HERE/'completed.json',dict(status='PASS',timing_processes=645,counting_processes=129,extra_zero_control_release=15))
if __name__=='__main__':main()
