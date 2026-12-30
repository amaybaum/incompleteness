from r0 import *
from ev2 import thru
from collections import Counter
import time;t0=time.time();c=Counter()
for line in open('r0c.txt'):
    w=line.split();j=w.index('C');D=list(map(int,w[w.index('D')+1:j]));C=list(map(int,w[j+1:]))
    ser,sn,z=simulate([310]+D,[310]+C,[],6400,Z0=2300,probes=(700,),snap=())
    r=[x[1] for x in decode(ser[700],700) if x[0]=='R']; c[tuple(x%6 for x in r)]+=1
    if len(r)>=2:
        l0=(r[0]-8)%6; s=thru(r[1:],l0)
        if s%4==2: print(w[2],D,C,r,'s',s,'l0',l0,flush=True)
    if time.time()-t0>70: break
print(c)
