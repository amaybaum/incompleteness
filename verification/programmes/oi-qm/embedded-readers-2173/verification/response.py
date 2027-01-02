"""Small controls on the two integrated post-review proofs. Python and NumPy."""
from pathlib import Path
import runpy
from itertools import product
import numpy as np

def changed(word,h,i):
    return word[i] != word[i+2] and len(set(word[i+2:i+h+2]))==1

for h in range(2,8):
    # h+1 starting slots 0..h. The last looks up to 2*h+1.
    width = 2*h+2
    peak = 0
    for seq in product([0,1],repeat=width):
        peak=max(peak,sum(changed(seq,h,i) for i in range(h+1)))
    assert peak==2
    aligned=([0]*(h+1)+[1]*(h+1))*2
    success=sum(changed(aligned,h,i) for i in range(width))
    assert success==4
    print('h',h,'window count',peak,'attaining phases',success,'of',width,'tested strings',2**width)

p=runpy.run_path(str(Path(__file__).resolve().parents[1]/'common/joint/law.py'))
R=p['R']
for s in (1,-1):
    fields=p['raw']([p['series'](a,b,k,s)+p['extra'](s) for k,a,b in p['cases']],
                    178,[157,158,177,178])
    checks=0
    for t in [158,178]:
        for u,v in product(range(2),repeat=2):
            x=fields[t].copy()
            x[:,0,0,R+16*s]=p['code'](u,v)
            first=p['step'](fields[t-1],x)
            second=p['step'](x,first)
            assert np.all(first[:,0,0,R+17*s]==3+(u^v))
            assert np.all(second[:,0,0,R+16*s]%2==u)
            checks+=len(x)
    print('direction',s,'after-use trials',checks)
