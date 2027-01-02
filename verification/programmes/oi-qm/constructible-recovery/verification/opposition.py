"""Reproduce the independent opposition checks outside the source tree."""
import hashlib, os, subprocess, sys, tempfile
from pathlib import Path

assert __debug__, 'enable assertions'
reviews=Path(__file__).resolve().parent.parent/'review'
env={**os.environ,'OPENBLAS_NUM_THREADS':'1','PYTHONDONTWRITEBYTECODE':'1'}
def sequence(commands,expected):
    actual=b''.join(subprocess.check_output(command,env=env,cwd=folder) for command in commands)
    assert actual==(folder/expected).read_bytes(),(folder.name,expected)
    print(folder.name,expected,hashlib.sha256(actual).hexdigest(),flush=True)

def run(command,expected):
    sequence([command],expected)

for letter in (sys.argv[1:] or list('ABCDS')):
    folder=reviews/letter
    for line in (folder/'SHA256SUMS').read_text().splitlines():
        digest,filename=line.split('  ',1)
        assert hashlib.sha256((folder/filename).read_bytes()).hexdigest()==digest
    if letter=='A':
        with tempfile.TemporaryDirectory() as scratch:
            path=str(Path(scratch)/'agent-a')
            subprocess.run(['g++','-Wall','-Wextra','-O2','-std=c++17','challenge.cpp','-o',path],
                           env=env,cwd=folder,check=True)
            run([path],'OUTPUT.txt')
    elif letter=='B':
        run([sys.executable,'-IB','audit.py'],'RESULTS.txt')
    elif letter=='C':
        run([sys.executable,'-B','field.py'],'FIELD.txt')
        run([sys.executable,'-B','audit.py'],'AUDIT.txt')
    elif letter=='D':
        sequence([[sys.executable,'-B',f] for f in ['archive_check.py','four_check.py','loads_check.py']],'CHECKS.txt')
    elif letter=='S':
        sequence([[sys.executable,'-B',f] for f in ['test_price.py','test_ports.py']],'RESULTS.txt')
    else:
        raise ValueError(letter)
