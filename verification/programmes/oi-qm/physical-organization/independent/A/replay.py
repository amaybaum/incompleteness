"""Recheck exact logs. Use the Lean 4.33.0 executable as the sole argument."""
import subprocess, sys, time, resource, pathlib

def check(path,*cmd):
    start=time.monotonic()
    p=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,check=True)
    assert p.stdout==pathlib.Path(path).read_bytes(),path
    usage=resource.getrusage(resource.RUSAGE_CHILDREN)
    print(f'{path} identical cumulative_cpu={usage.ru_utime+usage.ru_stime:.6f} wall={time.monotonic()-start:.6f}')
if __name__=='__main__':
    for name in ('trials','feedback','renew'):
        check(name+'.log',sys.executable,'-B',name+'.py')
    for name,log in [('Family','lean1'),('Local','local')]:
        check(log+'.log',sys.argv[1],name+'.lean')
