"""Exact S in tiny closed worlds: n two-valued cells on a line, one law everywhere, independent (biased) start.
q = ANY function of the start cells wing A may read, r = ANY function of those wing B may read; best S by alternating maximisation."""
import numpy as np, itertools as it, sys
def world(n,T,rng,p):
    st=((np.arange(2**n)[:,None]>>np.arange(n))&1).astype(np.int8)
    w=np.ones(2**n)
    for i in range(n): w=w*np.where(st[:,i]==1,p[i],1-p[i])
    rule=rng.integers(0,2,8)
    c=st.copy()
    for _ in range(T):
        L=np.roll(c,1,1).copy();R=np.roll(c,-1,1).copy();L[:,0]=0;R[:,-1]=0
        c=rule[4*L+2*c+R].astype(np.int8)
    return st,w,c
def bestS(w,a,b,vA,vB,rng,starts=6,a_none=None):
    """a,b in {0,1,2}, 2 = no laboratory/aborted. vA,vB = integer label of what each wing can read"""
    N=np.array([[w[(a==x)&(b==y)].sum() for y in (0,1)] for x in (0,1)])
    if N.min()<=1e-15: return None
    keep=(a<2)&(b<2); W=np.where(keep,w/N[np.minimum(a,1),np.minimum(b,1)],0)
    best=0; nA=vA.max()+1;nB=vB.max()+1
    for m in range(4):
        sg=np.where((2*a+b)==m,-1.,1.)*W
        for _ in range(starts):
            r=rng.choice([-1.,1.],nB)
            old=-1
            while True:
                q=np.sign(np.bincount(vA,sg*r[vB],nA));q[q==0]=1
                g=np.bincount(vB,sg*q[vA],nB); r=np.sign(g);r[r==0]=1
                v=np.abs(g).sum()
                if v<=old+1e-13: break
                old=v
            best=max(best,v)
    return best
def lab(st,cells): 
    out=np.zeros(len(st),int)
    for k,c in enumerate(cells): out+=st[:,c].astype(int)<<k
    return out
def f_region(c,cells,rng,k=2):
    t=rng.integers(0,k,2**len(cells)); return t[lab(c,cells)]
def run(N=3000,seed=1,n=9):
    rng=np.random.default_rng(seed); res={k:[] for k in("T1","T2","T2h","words","abort")}
    for _ in range(N):
        p=rng.choice([0,.1,.25,.5,.5,.8,1.],n); T=int(rng.integers(1,3))
        st,w,c=world(n,T,rng,p)
        i=int(rng.integers(0,n-1)); 
        # T1: a from region {i..}, b from region {j}, pasts disjoint
        i=int(rng.integers(0,n-2*T-1)); j=int(rng.integers(i+2*T+1,n))
        a=f_region(c,[i],rng); b=f_region(c,[j],rng)
        pa=[v for v in range(n) if abs(v-i)<=T]; pb=[v for v in range(n) if abs(v-j)<=T]
        vA=lab(st,[v for v in range(n) if v not in pb]); vB=lab(st,[v for v in range(n) if v not in pa])
        s=bestS(w,a,b,vA,vB,rng); 
        if s: res["T1"].append(s)
        # T2: a = any function of everything except cell n-1 with cell 0 entering one-to-one (fair cell); b likewise
        p2=p.copy();p2[0]=p2[-1]=.5; st,w,c=world(n,T,rng,p2)
        A=[v for v in range(n) if v!=n-1];B=[v for v in range(n) if v!=0]
        vA=lab(st,A);vB=lab(st,B)
        a=f_region(st,A[1:],rng)^st[:,0]; b=f_region(st,B[:-1],rng)^st[:,n-1]
        s=bestS(w,a,b,vA,vB,rng); res["T2"].append(s)
        # laboratory exists only for some shared histories; the chance does not depend on the setting
        ha=f_region(st,A[1:],rng);hb=f_region(st,B[:-1],rng)
        s=bestS(w,np.where(ha,a,2),np.where(hb,b,2),vA,vB,rng); 
        if s: res["T2h"].append(s)
        # words only: the setting uses the fresh source somehow
        a1=f_region(st,A,rng);b1=f_region(st,B,rng); s=bestS(w,a1,b1,vA,vB,rng)
        if s: res["words"].append(s)
        # fresh fair settings, abort may look at the setting and the shared cells
        ha=f_region(st,A,rng);hb=f_region(st,B,rng)
        s=bestS(w,np.where(ha,a,2),np.where(hb,b,2),vA,vB,rng)
        if s: res["abort"].append(s)
    return res
if __name__=="__main__":
    r=run(int(sys.argv[1]))
    for k,v in r.items(): print(k,len(v),"max",max(v),"mean",np.mean(v))
