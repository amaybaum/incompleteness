import sync,numpy as np
from sync import *
def key(a,b): return (a.astype(np.int8).tobytes(),b.astype(np.int8).tobytes())
zr=np.arange(-300,301); m=abs(zr)<=100
ra,rb=[(clock(t)*(abs(zr)==72)+pulse(zr,t,0)).astype(np.int8) for t in(-1,0)]; ref={}
for t in range(1,T+1):
    ra,rb=step(ra,rb); ref[key(ra[m],rb[m])]=t
sync.lags=np.arange(330,330+1628,4)
def level(states):
    res={}
    A,B=sync.runinj(states,1,1); M=len(sync.lags)
    out=[]
    for j,l in enumerate(sync.lags):
        ss=[(A[i*M+j][win].copy(),B[i*M+j][win].copy()) for i in range(len(states))]
        out.append((int(l),ss,len({key(*s) for s in ss}),[ref.get(key(*s)) for s in ss]))
    return out
L1=level(S)
from collections import Counter
print('level1',Counter(x[2] for x in L1),[ (x[0],x[3]) for x in L1 if any(x[3])][:10])
seen={}
for l,ss,n,r in L1:
    k=tuple(key(*s) for s in ss)
    seen.setdefault(k,(l,ss,n))
print('distinct level1',len(seen))
cnt=0
for k,(l,ss,n) in seen.items():
    if n>2: continue
    u=[];kk=[]
    for s in ss:
        if key(*s) not in kk: kk.append(key(*s));u.append(s)
    for l2,s2,n2,r2 in level(u):
        if n2==1: print('merge',l,l2,r2,flush=True);cnt+=1;
        if cnt%6==5: break
