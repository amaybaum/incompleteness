# K1: rule RI from the text (ONELAW + M2 rule R). Bond flips are not needed below: heat is 0 and every bond is checked to have W<0 (can't open; cold can't close).
import sys,random
from itertools import product
C=2
class W:
    def __init__(s): s.z=[];s.r=[];s.l=[];s.x=[];s.s=[];s.f=[];s.b=[];s.a={};s.noturn=s.nopush=False
    def add(s,z,r=(0,0),l=None,x=0,slot=None):
        s.z.append(tuple(z));s.r.append(tuple(r));s.l.append(tuple(r if l is None else l));s.x.append(x);s.s.append(slot);s.f.append(None);s.b.append(None);return len(s.z)-1
    def bond(s,i,j,a=(5,0)): # legal: z_j-z_i=a+lam_i-rho_j
        s.f[i]=j;s.b[j]=i;s.a[i]=a
        assert all(s.z[j][d]-s.z[i][d]==a[d]+s.l[i][d]-s.r[j][d] for d in(0,1)),"illegal bond"
    def contact(s):
        at={}
        for i,z in enumerate(s.z): at.setdefault(z,[]).append(i)
        jobs=[]
        for z,g in at.items():
            if len(g)!=2 or s.f[g[0]]==g[1] or s.f[g[1]]==g[0]: continue
            sl=[]
            for i in g:
                if s.b[i] is not None: sl.append(((s.r,i),(s.l,s.b[i])))
                elif s.f[i] is not None: sl.append(((s.r,s.f[i]),(s.l,i)) if len(at[s.z[s.f[i]]])==1 else None)
                else: sl.append(((s.r,i),(s.l,i)))
            if None in sl: continue   # not said in ONELAW; nothing happens
            jobs.append((g,sl))
        for g,sl in jobs:
            u=[tuple(A[0][A[1]][d]+B[0][B[1]][d] for d in(0,1)) for A,B in sl]
            fast=[4 in map(abs,v) for v in u]; loose=[s.f[i] is None and s.b[i] is None for i in g]; full=[s.s[i] is not None for i in g]; push=True
            if full[0]!=full[1]:
                if fast[0]!=fast[1]:
                    push=False
                    if loose[fast.index(True)]: s.s[g[0]],s.s[g[1]]=s.s[g[1]],s.s[g[0]]
                else:
                    F,B=(g[0],g[1]) if full[0] else (g[1],g[0])
                    if s.x[B]==1 and not s.noturn: s.x[F],s.s[F]=s.s[F],s.x[F]
            elif not full[0]: push=s.x[g[0]]==1 and s.x[g[1]]==1
            if push and not s.nopush:
                D=[u[1][d]-u[0][d] for d in(0,1)]
                if any(v%2 for v in D): continue
                new=[]
                for (A,B),sg in zip(sl,(1,-1)):
                    for (arr,i) in(A,B): new.append((arr,i,tuple(arr[i][d]+sg*D[d]//2 for d in(0,1))))
                if all(abs(v)<=C for n in new for v in n[2]):
                    for arr,i,v in new: arr[i]=v
    def move(s):
        n=len(s.z);R=[None]*n;L=[None]*n
        for i in range(n):
            s.z[i]=tuple(s.z[i][d]+s.r[i][d]+s.l[i][d] for d in(0,1))
            if s.f[i] is None:L[i]=s.r[i]
            else:R[s.f[i]]=s.r[i]
            if s.b[i] is None:R[i]=s.l[i]
            else:L[s.b[i]]=s.l[i]
        s.r[:]=R;s.l[:]=L
    def unmove(s):
        n=len(s.z);R=[None]*n;L=[None]*n
        for i in range(n):
            R[i]=s.l[i] if s.f[i] is None else s.r[s.f[i]]
            L[i]=s.r[i] if s.b[i] is None else s.l[s.b[i]]
        s.r[:]=R;s.l[:]=L
        for i in range(n): s.z[i]=tuple(s.z[i][d]-s.r[i][d]-s.l[i][d] for d in(0,1))
    def step(s): s.contact();s.chk();s.move()
    def back(s): s.unmove();s.contact()
    def chk(s):
        for i,a in s.a.items():
            j=s.f[i];st=[s.l[i][d]-s.r[j][d] for d in(0,1)]
            assert all(s.z[j][d]-s.z[i][d]==a[d]+st[d] for d in(0,1)); 
            s.hot=getattr(s,'hot',False) or sum(v*v-(v%2) for v in st)/2-3>=0
    def E(s): return sum(v*v for q in s.r+s.l for v in q)
    def P(s): return tuple(sum(q[d] for q in s.r+s.l) for d in(0,1))
    def st(s): return (tuple(s.z),tuple(s.r),tuple(s.l),tuple(s.x),tuple(s.s))
    def vis(s): return (tuple(s.z),tuple(s.r),tuple(s.l),tuple((x if p is None else 'F') for x,p in zip(s.x,s.s)))
