# additive rule, infinite cubic lattice, own route: every known quantity written directly in the digits at step t
import numpy as np, itertools, random, sys, time
R=4
D=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
O=(0,0,0); plus=lambda a,b:(a[0]+b[0],a[1]+b[1],a[2]+b[2])
def A(f):
    r={}
    for c,v in f.items():
        for d in D: k=plus(c,d); r[k]=r.get(k,0)+v
    return r
U={-2:{O:-1},-1:{},0:{O:1}}
for k in range(1,7):
    g=A(U[k-1])
    for c,v in U[k-2].items(): g[c]=g.get(c,0)-v
    U[k]={c:v for c,v in g.items() if v}
def lin(ts):
    r={}
    for c,f in ts:
        for k,v in f.items(): r[k]=r.get(k,0)+c*v
    return {k:v for k,v in r.items() if v}
def dig(m,past,t):      # present digit (past=0) or before digit (past=1) of cell m at step 0, in the digits at step t
    r={(plus(c,m),0):-v for c,v in U[t-2+past].items()}
    r.update({(plus(c,m),1):v for c,v in U[t-1+past].items()}); return r
ball=[c for c in itertools.product(range(-R,R+1),repeat=3) if 0<sum(map(abs,c))<=R]
class S:
    def __init__(s,q,t,extra=()):
        s.q=q; s.K=[dig(m,0,t) for m in ball]+[lin([(1,dig(m,p,t)) for m,p in E]) for E in extra]
        s.T=(dig(O,0,t),dig(O,1,t)); s.t=t
        cells=sorted({k for f in s.K+list(s.T) for k in f}); s.ix={k:i for i,k in enumerate(cells)}; s.cells=cells
        s.M=np.zeros((len(cells),len(s.K)+2),np.int64)
        for j,f in enumerate(s.K+list(s.T)):
            for k,v in f.items(): s.M[s.ix[k],j]=v%q
    def write(s,what,avoid):     # what=0: x, 1: p; returns the vector at step t, zero on the cells in avoid
        rows=[s.ix[c,i] for c in avoid for i in(0,1) if (c,i) in s.ix]; n=len(s.K); q=s.q
        a=s.M[np.ix_(rows,list(range(n))+[n+what])].copy(); piv=[]; r=0
        for j in range(n):
            nz=np.nonzero(a[r:,j])[0]
            if not len(nz): continue
            i=r+nz[0]; a[[r,i]]=a[[i,r]]; a[r]=a[r]*pow(int(a[r,j]),-1,q)%q
            o=a[:,j].copy(); o[r]=0; h=np.nonzero(o)[0]; a[h]=(a[h]-np.outer(o[h],a[r]))%q
            piv.append(j); r+=1
            if r==len(a): break
        if a[r:,n].any(): return None
        z=np.zeros(n+2,np.int64); z[n+what]=1
        for i,j in enumerate(piv): z[j]=-a[i,n]%q
        return s.M @ z %q
    def supp(s,y): return {s.cells[i][0] for i in np.nonzero(y)[0]}
def hunt(s,whats,rng,sec,noO=False):
    end=time.process_time()+sec; near=[c for c in ball if sum(map(abs,c))<=2]+[O]
    while time.process_time()<end:
        B=set(); ok=True
        for w in whats:
            d=rng.choice(D); side=[c for c in near if sum(a*b for a,b in zip(c,d))<=rng.choice((0,-1))]
            y=s.write(w,set(rng.sample(side,rng.randint(1,len(side))))|{O})
            if y is None: ok=False; break
            B|=s.supp(y)
        if not ok: continue
        if noO: return B,None
        z=[s.write(w,B) for w in whats]
        if all(v is not None for v in z): return B,set().union(*[s.supp(v) for v in z])
if __name__=="__main__":
    rng=random.Random(3)
    # identity behind the pair: U_{t-1}^2 - U_t U_{t-2} = 1
    mul=lambda f,g:lin([(v,{plus(c,k):w for k,w in g.items()}) for c,v in f.items()])
    print("identity for t=1..5:",[lin([(1,mul(U[t-1],U[t-1])),(-1,mul(U[t],U[t-2]))])=={O:1} for t in range(1,6)])
    for q in (2,3,5):
        s=S(q,3); h=hunt(s,[0],rng,3); print("q",q,"x fact at step 3:",h and (len(h[0]),len(h[1]),"disjoint",not h[0]&h[1]),flush=True)
        h=hunt(s,[0,1],rng,2,True); print("   one region without the record cell holds x AND p:",h and (len(h[0]),O in h[0]),flush=True)
        h=hunt(s,[0,1],rng,1.5); print("   pair (control, must be None):",h)
    d=(2,0,0)
    for q in (2,3):
        for name,E in (("neighbour before (site at -1 and 0)",[[((1,0,0),1)]]),("site 2e also at step 2 (moments 0 and 2)",[[(plus(d,k),1) for k in D]]),("site 2e also at step -2",[[(d,1),(d,1)] if 0 else [(plus(d,k),1) for k in D]][:0])):
            if not E: continue
            for t in (2,3,4):
                s=S(q,t,E); h=hunt(s,[0,1],rng,2); print("q",q,name,"step",t,"pair:",h and (len(h[0]),len(h[1]),not h[0]&h[1]),flush=True)
                if h: break
