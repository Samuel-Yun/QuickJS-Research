from common import *
def main():
    while not(HERE/'training01/complete.json').exists():time.sleep(10)
    jobs=[['select.py'],['build.py','--labels','SELECTIVE_FUSE','--modes','release','counts'],['validate.py'],['micro.py','selected'],['micro.py','heldout'],['measure.py','counts'],['measure.py','timing'],['analyze.py']]
    for job in jobs:
        print('STAGE2',job,flush=True)
        start=time.monotonic();r=subprocess.run([sys.executable,str(HERE/job[0]),*job[1:]],cwd=HERE,env=ENV)
        save(HERE/('stage_'+job[0]+('_'+job[1]if len(job)>1 else'')+'.json'),dict(job=job,exit_code=r.returncode,wall_ms=(time.monotonic()-start)*1000))
        assert not r.returncode,job
    save(HERE/'completed.json',dict(status='PASS'))
if __name__=='__main__':main()
