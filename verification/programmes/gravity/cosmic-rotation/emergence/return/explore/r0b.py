from r0 import *
from ev2 import thru
from collections import Counter
c=Counter();n=0
import time;t0=time.time()
for line in open('r0.txt'):
    w=line.split();D=list(map(int,w[w.index('D')+1:w.index('C')]))
    o,r,l=offs(D,H=5000,Z0=1900,pr=(150,-151))
    if len(r)>=2:
        k=tuple(x%12 for x in r[1:]);c[k]+=1
        s=thru(r[1:],0)
        if s%4==2 and n<12: n+=1;print(D,o,r,'s',s,l,flush=True)
    if time.time()-t0>95: break
print(c)
