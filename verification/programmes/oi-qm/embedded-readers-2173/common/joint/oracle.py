"""Checksums of all 206 full 3D slices in each independently evaluated trace."""
from pathlib import Path
import json,runpy,hashlib
from itertools import product
import numpy as np
f=runpy.run_path('law.py')
R=f['R']
def program(x,k,s,m,edit,y):
    a,b=divmod(x,2)
    p=f['series'](a,b,None if m==2 else k,s)
    if m==1:
        p=[(t-4*(t>=28),w,d) for t,w,d in p]
    return p+f['extra'](s,1 if m==2 else -1)
def edit(row,t):
    for i,(_,k,s,m,c,y) in enumerate(test):
        a,b=divmod(y,2)
        if c==1 and t==9:
            row[i,0,0,R+s]=3-a
            row[i,0,0,R+3*s]=4-b
        if c==2 and t==(158,154,98)[m]:
            row[i,0,0,R+16*s]=[5,3,2,4][y] if m==2 else f['code'](a,b)
params=[(x,k,s,m,0,0) for x,k,s,m in product(range(4),range(3),(1,-1),range(3)) if m!=2 or k==0]
params.extend([(1,k,-1,m,c,3) for m,k,c in product(range(3),range(3),(1,2)) if m!=2 or (c==2 and k==0)])
output=[]
for start in range(0,len(params),8):
    test=params[start:start+8]
    rows=f['raw']([program(*r) for r in test],199,range(-6,200),edit)
    for i,r in enumerate(test):
        h=hashlib.sha256()
        for t in range(-6,200):
            h.update(rows[t][i].astype(np.uint8).tobytes())
        output.append([list(r),h.hexdigest()])
if __name__=='__main__':
    assert output==json.loads(Path('oracle.json').read_text())
    print('Raw-array checksums confirmed',len(output))
