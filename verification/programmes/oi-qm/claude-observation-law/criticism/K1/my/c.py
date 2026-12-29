import sys; sys.path.insert(0,'my')
import numpy as np, itertools, math
from collections import Counter
# 1. released rule d=2: distance of nearest nonzero cell to origin, over time, seed (0,1)
for d,q in ((1,3),(2,2),(2,3),(2,5),(3,2),(3,3)):
    T=60 if d<3 else 28; n=2*T+3; o=n//2; p=np.zeros((n,)*d,np.int16); c=p.copy(); c[(o,)*d]=1; r=[]; dens=[]
    ax=np.abs(np.arange(n)-o); D=sum(np.meshgrid(*[ax]*d,indexing='ij'))
    for t in range(1,T+1):
        s=sum(np.roll(c,e,a) for a in range(d) for e in(1,-1)); p,c=c,(s-p)%q
        nz=(p!=0)|(c!=0); r.append(int(D[nz].min()))
    print('local trace d',d,'q',q,'max over t of distance of nearest nonzero cell',max(r),'times beyond distance 1:',[t+1 for t,x in enumerate(r) if x>1][:12])
# 2. rounded rules: deterministic duplicates of linear quantities, all known values averaged/public, ring 4 and ring 5
def ent(k): 
    _,n=np.unique(k,return_counts=True); f=n/n.sum(); return -(f*np.log2(f)).sum()
def cell(q,n,G,tmax,known,val):
    free=[('p',0),('c',0)]+[(('c' if known=='p' else 'p'),i) for i in range(1,n)]
    N=q**len(free); idx=np.arange(N); P=np.zeros((N,n),int);C=P.copy()
    (P if known=='p' else C)[:,1:]=val
    for k,(w,i) in enumerate(free): (P if w=='p' else C)[:,i]=(idx//q**k)%q
    lab=P[:,0]*q+C[:,0]; p0,c0=P[:,0].copy(),C[:,0].copy(); dup=0;mx=-9;mn=9;tot=0
    for t in range(tmax):
        s=np.roll(C,1,1)+np.roll(C,-1,1); P,C=C,(G(s)-P)%q; O={}; I={}
        for r in range(2**n):
            key=np.zeros(N,np.int64)
            for i in range(n):
                if r>>i&1: key=(key*q+P[:,i])*q+C[:,i]
            u,f,inv=np.unique(key,return_index=True,return_inverse=True)
            O[r]={(a,b) for a in range(q) for b in range(q) if (((a*p0+b*c0)%q)==((a*p0+b*c0)%q)[f[inv]]).all()}
            I[r]=2*math.log2(q)+ent(key)-ent(key*q*q+lab)
        for r in O:
            tot+=1; e=(I[r]+I[2**n-1-r])/math.log2(q)-2; mx=max(mx,e); mn=min(mn,e)
            dup+=any((a*f-b*e2)%q for a,b in O[r] for e2,f in O[2**n-1-r])
    return dup,tot,mn,mx
for q,n,nm,G in ((3,4,'linear',lambda s:s),(3,4,'floor/2',lambda s:s//2),(5,4,'floor/2',lambda s:s//2),(3,5,'floor/2',lambda s:s//2),(3,4,'s+s^2',lambda s:s+s*s),(3,4,'s^2',lambda s:s*s)):
    D=T=0;mn=9;mx=-9
    for known in 'pc':
        for val in itertools.product(range(q),repeat=n-1) if q**n<100 else [(0,)*(n-1),(1,)*(n-1)]:
            a,b,x,y=cell(q,n,G,5,known,list(val)); D+=a;T+=b;mn=min(mn,x);mx=max(mx,y)
    print('rule',nm,'q',q,'ring',n,'noncommuting exact duplicates',D,'of',T,'mutual-information excess',round(mn,3),round(mx,3))
# 3. fully known supply: share of regions where law still exact; a quantity held by NEITHER under half-known supply
# ring 4 q3 half known (c): region {1} at t=1 -> holds c0, rest holds c0 ; p0 held by nobody
q,n=3,4; st=list(itertools.product(range(q),repeat=2+3)); 
hold={}
for R in ((1,),(0,2,3)):
    for nm,l in (('p0',lambda z:z[0]),('c0',lambda z:z[1])):
        D={}
        for z in st:
            # p known =0 for supply, c free
            p=[z[0],0,0,0]; c=[z[1],z[2],z[3],z[4]]
            c2=[(c[(i+1)%4]+c[(i-1)%4]-p[i])%q for i in range(4)]
            D.setdefault(tuple((c[i],c2[i]) for i in R),set()).add(l(z))
        hold[R,nm]=all(len(s)==1 for s in D.values())
print('p known, t=1:',hold)
for w in ((0,),(1,),(0,1,2,3)):
    pass
# 4. Markov register WITH source still present: V=(last k copies), static tape s, blank memory shift
k=3;N=8;ok=True
from collections import defaultdict
nx=defaultdict(Counter)
for s in itertools.product((0,1),repeat=N):
    X=[tuple(s[t-1-i] if t-1-i>=0 else 0 for i in range(k)) for t in range(N+1)]
    for t in range(N): nx[t,tuple(X[:t+1])][X[t+1]]+=1
by=defaultdict(set)
for (t,h),cn in nx.items():
    tot=sum(cn.values()); by[t,h[-1]].add(tuple(sorted((a,b/tot) for a,b in cn.items())))
print('copying register with source kept: Markov at all orders',all(len(v)==1 for v in by.values()),'; holds k=3 bits of still-present source')
