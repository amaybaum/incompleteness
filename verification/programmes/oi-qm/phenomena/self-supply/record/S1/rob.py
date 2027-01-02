# one extra wrong cell near the running device: is the reader still right for later bits?
from ca import *
import random
def go(bits,Q,flip,ft,z0=-31,warm=0):
    a,b=set([(0,0,0)]),set([(0,2,-1),(1,1,1)])
    for j,x in enumerate(bits):
        if x:b.add((2,2,z0-Q*j));a.add((2,2,z0-1-Q*j))
    T=-z0+Q*len(bits)+2*sum(bits)+20; f=[]
    for t in range(1,T):
        if t==ft and flip: b=b^{flip}
        f.append((1,2,0) in b)
        a,b=b,step(a,b)
    return f,a,b
rnd=random.Random(1)
bits=[1,0,1,1,0,0,1,0,1,1,1,0]; Q=12
ref,_,_=go(bits,Q,None,0)
from collections import Counter
C=Counter();D=Counter();ex={}
for x in range(-1,4):
  for y in range(-1,5):
    for z in range(-5,6):
      for ft in (40,41,42,43):
        if (x+y+z+ft)%2: continue
        f,a,b=go(bits,Q,(x,y,z),ft)
        # sequence of reads after the flip: compare count and values in windows : same up to a delay of 0..4 ticks?
        same=f==ref
        r1=[t for t in range(len(f)) if f[t]];r0=[t for t in range(len(ref)) if ref[t]]
        def late(k): # last 6 bits right up to common shift
            u=[t for t in r1 if t>60];v=[t for t in r0 if t>60]
            return len(u)==len(v) and all(abs(p-q)<=4 for p,q in zip(u,v))
        k='same' if same else 'right, shifted' if late(0) else 'wrong'
        C[k]+=1;D[(x,y),k]+=1
print(C)
for k in sorted(D):print(k,D[k])
