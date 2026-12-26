"""Preservation extract. Cross-check computed outputs without old logs."""
from pathlib import Path
import re,sys,subprocess
from ast import literal_eval
from itertools import product
from fractions import Fraction as F
from collections import Counter

here=Path(__file__).resolve().parent
physical=here.parents[1]/'physical'
context=here.parents[1]/'context'
def replay(code,log):
    out=subprocess.check_output([sys.executable,'-B',str(code)],cwd=here)
    print('computed',code.relative_to(here.parents[1]))
    return out.decode()
data={name:replay(here/(name+'.py'),here/(name+'.log')) for name in
      ('channel','history','context','sources')}
first={name:replay(physical/(name+'.py'),physical/(name+'.log'))
       for name in ('assay','receiver','controls')}
first['binary']=replay(context/'controls.py',context/'binary.log')
table=lambda s,rx:{(int(q),name):literal_eval(row) for q,name,row in re.findall(rx,s)}
left=table(data['channel'],r'(\d) (\w+) counts for all A (.*)')
right=table(first['receiver'],r'(\d) (\w+) counts out of \d+ (.*)')
assert len(left)==4 and left==right
assert Counter(re.findall(r'local (\S+ \S+) with independent same-coordinate reference (\S+ \S+)',data['channel']))==Counter(re.findall(r'external equality pair, one even companion (\S+ \S+) (\S+ \S+)',first['receiver']))
print('matching raw tables and pair and companion probabilities')
q=None
mass={}
for line in data['history'].splitlines():
    if 'G base counts' in line:
        q=int(line.split()[4])
        mass[q]={}
    if line.startswith('law '):
        mass[q][line.split()[1]]=F(line.split()[3])
matches=0
for line in first['assay'].splitlines():
    m=re.search(r'fair fallback (\d) (\(.*?\)) (\S+)',line)
    if m:
        q=int(m.group(1))
        h=literal_eval(m.group(2))
        assert F(m.group(3))==sum(mass[q][str(t)] for t in h)/len(h)
        matches+=1
assert matches==6
print('matching all selected-history rates')
for own,other in [('denominator, preserving, deterministic 3 442','3 3 10000 442'),
                  ('tight 3 5708 61 0 29','3 5708 61 29 116'),
                  ('3: 320, 1: 96, 5: 96','1: 96, 3: 320, 5: 96')]:
    assert own in data['context'] and other in first['binary']
print('matching shared context counts')
# The archived programmed control has two nonzero query choices.
# The first reveals one bit, the second restores a fresh pair with that bit replaced.
# To learn the original other bit the third must query that other coordinate.
words=[(a,b,3-a) for a,b in product((1,2),repeat=2)]
assert str(words) in first['controls']
print('post-consultation check of the stated programmed control',words)
