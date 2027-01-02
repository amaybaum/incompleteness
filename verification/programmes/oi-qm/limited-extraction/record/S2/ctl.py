from fractions import Fraction as Fr
from itertools import product
from functools import lru_cache
import math, random
import numpy as np
half=Fr(1,2)
# ---------- exact optimum over all adaptive contact strategies ----------
def best(bel,T,contacts,m,q):
    """bel: tuple of ((u,h),p) unnormalised; payoff = average over s of best guess of u_s"""
    @lru_cache(None)
    def V(bel,T):
        v=Fr(0)
        for s in range(m):
            w={}
            for (u,h),p in bel: w[u[s]]=w.get(u[s],0)+p
            v+=max(w.values())
        v/=m
        if T==0: return v
        for c in contacts:
            br={}
            for (u,h),p in bel:
                for pr,h2,o in c(u,h):
                    if pr==0: continue
                    d=br.setdefault(o,{}); d[(u,h2)]=d.get((u,h2),0)+p*pr
            v=max(v,sum(V(tuple(sorted(d.items())),T-1) for d in br.values()))
        return v
    return V(tuple(sorted(bel)),T)
def start(m,q,h0):
    us=list(product(range(q),repeat=m)); return [((u,h0),Fr(1,len(us))) for u in us]
print("A open  :",[str(1-best(start(2,2,0),T,[lambda u,h,s=s:[(1,h,u[s])] for s in(0,1)],2,2)) for T in range(4)])
for n in (2,3,5):
    C=[lambda u,h,s=s,n=n:[(1,(h+1)%n,u[s] if h==0 else 0)] for s in(0,1)]
    print("B clock n=%d: loss for T=0.. :"%n,[str(1-best(start(2,2,0),T,C,2,2)) for T in range(n+3)])
for d in (Fr(0),Fr(1,10),Fr(1,4),half):
    # hidden h = kick already suffered by (u0,u1)
    def mk(s):
        def c(u,h):
            o=(u[s]+h[s])%2; k=list(h); k[1-s]^=1
            return [(1-d,h,o),(d,tuple(k),o)]
        return c
    print("C kick d=%s: loss T=0..4:"%d,[str(1-best(start(2,2,(0,0)),T,[mk(0),mk(1)],2,2)) for T in range(5)],"d/2 =",d/2)
for catch in (0,1):
    def mk(s):
        def c(u,h):
            if h: return [(1,1,(0,0))]
            return [(1,1,(u[s],u[1-s] if catch else 0))]
        return c
    print("D waste caught=%d:"%catch,[str(1-best(start(2,2,0),T,[mk(0),mk(1)],2,2)) for T in range(4)])
# ---------- E lock world, displays cannot be read/copied: words of contacts ----------
def lock(q,cells,L,copy):
    us=list(product(range(q),repeat=2))
    def ask(s,i):
        def f(st):
            u,f_,D=st
            if f_==0 and D[i]==0: 
                D=list(D);D[i]=u[s];return (u,1+s,tuple(D))
            if f_==1+s and D[i]==u[s]:
                D=list(D);D[i]=0;return (u,0,tuple(D))
            return st
        return f
    def cp(i,j):
        def f(st):
            u,f_,D=st;D=list(D);D[j]=(D[j]+D[i])%q;return (u,f_,tuple(D))
        return f
    ops=[ask(s,i) for s in(0,1) for i in range(cells)]
    if copy: ops+=[cp(i,j) for i in range(cells) for j in range(cells) if i!=j]
    for o in ops: # bijectivity control
        S=[(u,f,D) for u in us for f in range(3) for D in product(range(q),repeat=cells)]
        assert len({o(x) for x in S})==len(S)
    seen={tuple((u,0,(0,)*cells) for u in us)}; fr=set(seen); bestv=0; out=[]
    def val(v):
        t=0
        for s in(0,1):
            w={}
            for (u,f,D) in v: w.setdefault(D,{}); w[D][u[s]]=w[D].get(u[s],0)+1
            t+=sum(max(x.values()) for x in w.values())
        return Fr(t,2*len(us))
    for l in range(L+1):
        bestv=max([bestv]+[val(v) for v in fr]); out.append(str(1-bestv))
        nf=set()
        for v in fr:
            for o in ops:
                w=tuple(o(x) for x in v)
                if w not in seen: seen.add(w); nf.add(w)
        fr=nf
    return out,len(seen),"closed" if not fr else "not exhausted"
for q in(2,3,5): print("E lock q=%d no copy 3 cells:"%q,lock(q,3,40,False), "one-question loss (1-1/q)/2 =",(1-Fr(1,q))/2)
print("E lock q=2 with copy :",lock(2,3,5,True)[0])
# ---------- F greedy bound ----------
rng=np.random.default_rng(1)
def H(p):
    p=p[p>0]; return -(p*np.log2(p)).sum()
def I(j): return H(j.sum(1))+H(j.sum(0))-H(j.ravel())
def fam(kind,nu,m):
    if kind==0: # bits of u, noisy
        r=rng.uniform(0,.5); return [np.array([[1-r,r] if ((u>>s)&1)==0 else [r,1-r] for u in range(nu)]) for s in range(m)]
    if kind==1: return [np.eye(2)[rng.integers(0,2,nu)] for _ in range(m)]
    return [rng.dirichlet([.3,.3,.3],nu) for _ in range(m)]
worst=-9;ctl=-9;cnt=0
for t in range(150):
    nu=16;m=[4,12,12][t%3];K=fam(t%3,nu,m);pu=rng.dirichlet([1]*nu)
    # equal-preparations version: each question meets a new equal record
    for k in(2,3,5,8):
        N=pu[:,None]; J=H(pu)   # joint (u,n)
        eps=J/k; asked=0
        while True:
            def cmi(P):
                tot=0
                for n in range(N.shape[1]):
                    j=N[:,n][:,None]*P; z=j.sum()
                    if z>1e-14: tot+=z*I(j/z)
                return tot
            g=[cmi(P) for P in K]; s=int(np.argmax(g))
            if g[s]<=eps: break
            N=(N[:,:,None]*K[s][:,None,:]).reshape(nu,-1); N=N[:,N.sum(0)>0]; asked+=1
        assert asked<=k-1
        for P in K:
            w=rng.integers(0,2,(nu,P.shape[1])).astype(float) if t%2 else (P>=P.max(1,keepdims=True)).astype(float)
            late=(pu[:,None]*P*w).sum(); early=sum((N[:,n]@w).max() for n in range(N.shape[1]))
            L=late-early; cnt+=1
            worst=max(worst,L-math.sqrt(math.log(2)*J/(2*k))); ctl=max(ctl,L-math.sqrt(math.log(2)*J/20/(2*k)))
print("F cases",cnt,"max(loss-bound)=%.4f (must be <=0); control with J/20: %.4f"%(worst,ctl))
# ---------- G accounting ----------
nx,nr,ne=4,4,2; w=-9;wc=-9
def acct(perm,pU,cond,px,pe):
    # cond[u,r]
    nu=len(pU); jx=np.zeros((nu,nx));jr=np.zeros((nu,nr));je=np.zeros((nu,ne))
    for u in range(nu):
        for x in range(nx):
            for r in range(nr):
                for e in range(ne):
                    p=pU[u]*cond[u,r]*px[x]*pe[e]; a=perm[(x*nr+r)*ne+e]; e2=a%ne;r2=a//ne%nr;x2=a//ne//nr
                    jx[u,x2]+=p;jr[u,r2]+=p;je[u,e2]+=p
    F=math.log2(nx)-H(px)+math.log2(nr)-H(pU@cond)+math.log2(ne)-H(pe)
    I0=I(pU[:,None]*cond)
    return I(jx)+I(jr)+I(je)-I0,F
for t in range(300):
    pU=rng.dirichlet([1]*4);cond=rng.dirichlet([.2]*4,4);px=rng.dirichlet([.2]*4);pe=rng.dirichlet([.2]*2)
    a,F=acct(rng.permutation(nx*nr*ne),pU,cond,px,pe); w=max(w,a-F); wc=max(wc,a)
P=[((( (x+r)%4)*nr+r)*ne+e) for x in range(4) for r in range(4) for e in range(2)]
a,F=acct(P,np.ones(4)/4,np.eye(4),np.eye(4)[0],np.ones(2)/2)
print("G random max(excess-F)=%.4f ; copy: excess %.3f, F %.3f ; control without F (must be >0): %.3f"%(w,a,F,max(wc,a)))
