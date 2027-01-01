"""Replay from this directory with a fresh build, no network or third-party Python modules."""
from pathlib import Path
import os, resource, subprocess, sys, tempfile

def run(*cmd,env=None):
    p=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,env=env)
    if p.returncode!=0:raise RuntimeError(p.stdout.decode())
    return p.stdout

SCRIPTS=('collide','parity','nor','stream','raw','bare','terminal')

def controls():
    return b''.join(('## '+p+'.py\n').encode('ascii')+
             run(sys.executable,'-B',p+'.py') for p in SCRIPTS)

def check(lean):
    assert run(lean,'--version').startswith(b'Lean (version 4.33.0,')
    with tempfile.TemporaryDirectory() as build:
        env=dict(os.environ,LEAN_PATH=build)
        source=run(lean,'-j1','-o',str(Path(build)/'Renewal.olean'),'Renewal.lean',env=env)
        assert not source,source
        axioms=run(lean,'-j1','RenewalAxioms.lean',env=env)
    assert axioms==Path('AXIOMS.txt').read_bytes()
    names=[l.split()[-1] for l in Path('RenewalAxioms.lean').read_text().splitlines()
           if l.startswith('#print axioms ')]
    assert len(set(names))==len(names)==len(axioms.splitlines())==107
    for name,msg in zip(names,axioms.decode('ascii').splitlines()):
        assert msg.startswith("'"+name+"' ")
        if msg.endswith('does not depend on any axioms'):continue
        assert msg.endswith(']')
        assert set(msg.split('[')[1][:-1].split(', '))<={'propext','Classical.choice','Quot.sound'}
    print('Fresh Lean build. All 107 theorem dependency reports match.')
    assert controls()==Path('RESULTS.txt').read_bytes()
    print('All seven control outputs match.')
    c=resource.getrusage(resource.RUSAGE_CHILDREN)
    print('Replay child CPU seconds %.3f'%(c.ru_utime+c.ru_stime))

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization flags.')
    check(sys.argv[1] if len(sys.argv)>1 else 'lean')
