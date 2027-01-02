from own import *
import numpy as np, math
from collections import Counter
# what a pause leaves: after bit b the source stops writing altogether
for b in(0,1):
    s=[0,0]+READY+[0,0]
    for m in M[b]: s[1],s[-2]=m,mir(m); s=step(s)
    r=[]
    for w in range(31):
        if w in(0,1,2,5,30): r.append((w,s[2:-2]==READY,'%04X'%s[1]))
        s=step(s)
    print('source silent after bit',b,'(ticks, core ready, written slice):',r)
    c=READY if False else s[2:-2]; print('   then answers 0,1:',msg(c,0)[1][3],msg(c,1)[1][3])
# conflicts in the two other versions: do later equal messages heal?
def common():
    s=step([0,0xD00B]+CORE+[mir(0xD00B),0]); s[0]=s[-1]=0; s[1],s[-2]=0x0420,mir(0x0420); return step(s)[2:-2]
c=common()
for m in H('5A48 0420 0521 025A 1200 5250'): c=drive(c,m)
P0=c;PK={0:H('69D2 B677 F669 6BF7'),1:H('0160 4396 A7EF 6FB5')}
def packet(core,l,r):
    s=[0]+PK[l]+core+[mir(m) for m in PK[r]][::-1]+[0]
    for t in range(4):
        s=step(s)
        if t==2:o=cube(s[6],s[7])
    return s[5:9],o
c=common()
for m in H('125A 0124 0001'): c=drive(c,m)
B=c
def one(c,l,r):
    for i,m in enumerate(H('0A02 6FF6 E5A7 9669 A4B1')):
        c=drive(c,m|(0x40 if l and i==0 else 0),m|(0x40 if r and i==0 else 0))
        if i==3:o=cube(c[1],c[2])
    return c,o
def closure(c0,f,home):
    seen={tuple(c0)};lev=[tuple(c0)];wrong=0
    while lev and len(seen)<3000:
        nx=[]
        for c in lev:
            for b in(0,1):
                d,o=f(list(c),b);d=tuple(d);wrong+=o!=b
                if d not in seen:seen.add(d);nx.append(d)
        lev=nx
    return len(seen),wrong,tuple(home) in seen,sum(0 in c[len(c)//2-1:len(c)//2+1] for c in seen),bool(lev)
for name,g,home in(('packet',packet,P0),('one-site',one,B)):
    for l,r in((0,1),(1,0)):
        d,o=g(home,l,r);print(name,'after conflict',l,r,'later equal messages: states,wrong,returns home,with blank centre,unfinished =',closure(d,lambda c,b:g(c,b,b),home))
    R=Counter()
    for k in range(64):
        c=home[:];c[k//16]^=1<<(k%16);n,w,h,dead,u=closure(c,lambda c,b:g(c,b,b),home);R['all sequences right' if not w else 'some wrong','returns' if h else 'never returns','can die' if dead else '-']+=1
    print(name,'one flip of the ready state, 64 sites, all later sequences:',dict(R))
# number of six-slice states that become the ready state in ONE step with drive 4812 on both sides
sig=Counter()
A=np.zeros(65536,int);Bm=np.zeros(65536,int);X=np.arange(65536)
for q,(a,b) in enumerate(SQ): A|=((X&a)==a).astype(int)<<q; Bm|=((X&b)==b).astype(int)<<q
key,idx,cnt=np.unique(A*512+Bm,return_inverse=True,return_counts=True);a=key>>9;b=key&511;n=len(key)
print('signatures',n)
face=[0]*512
for f in range(512):
    for q in range(9):
        if f>>q&1:face[f]^=SQ[q][0]|SQ[q][1]
inv={v:i for i,v in enumerate(face)};print('distinct face contributions',len(inv))
tr=lambda f:None
def push(v,f):
    out=np.zeros(n)
    nz=np.nonzero(v)[0]
    for j in range(n):
        ok=((a[nz]&b[j])|(b[nz]&a[j]))==f; out[j]=v[nz][ok].sum()
    return out
def count(L,R,T):
    ia=lambda m:idx[m]
    tot=0;c0s={int((a[ia(L)]&b[j])|(b[ia(L)]&a[j])) for j in range(n)}
    for f0 in sorted(c0s):
        fs=[f0];x=face[f0]
        for t in T: x^=t;fs.append(inv.get(x))
        if None in fs:continue
        v=np.zeros(n);v[ia(L)]=1
        for f in fs[:-1]: v=push(v,f)*cnt; 
        j=ia(R);tot+=v[((a&b[j])|(b&a[j]))==fs[-1]].sum()
    return tot,len(c0s)
import sys
if __name__=="__main__":
  t,k=count(0x4812,mir(0x4812),READY);print('states becoming READY in one step under drive 4812: about 2^%.1f of 2^96'%math.log2(t),'cases',k)
