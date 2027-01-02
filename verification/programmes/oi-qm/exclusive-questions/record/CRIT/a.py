# crossing facts on the real cubic lattice, additive rule, exact pullbacks over the integers
import numpy as np, itertools, sys
D=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
add=lambda a,b:(a[0]+b[0],a[1]+b[1],a[2]+b[2])
def comb(ts):
    r={}
    for c,d in ts:
        for k,v in d.items():
            r[k]=r.get(k,0)+c*v
    return {k:v for k,v in r.items() if v}
memo={}
def u(c,t):
    if t==0: return {(c,0):1}
    if t==-1: return {(c,1):1}
    if (c,t) not in memo:
        memo[c,t]=comb([(1,u(add(c,d),t-1)) for d in D]+[(-1,u(c,t-2))])
    return memo[c,t]
O=(0,0,0)
U=[u(d,2) for d in D]; V=[u(d,1) for d in D]
rec=lambda f:(f.get((O,0),0),f.get((O,1),0))
print("record part (x,p) of now,before of the neighbours:",[rec(f) for f in U],[rec(f) for f in V])
def out(f): return {k:v for k,v in f.items() if k[0]!=O}
def pair(f,g): return sum(v*g.get((c,1),0) for (c,i),v in f.items() if i==0)-sum(v*g.get((c,0),0) for (c,i),v in f.items() if i==1)
def verify(q,B,X,P):
    # B[i]=(row,col); X,P integer lists of (now,before) weights per neighbour
    f=lambda W,s:comb([(W[i][0],U[i]) for i in s]+[(W[i][1],V[i]) for i in s])
    R=[[i for i in range(6) if B[i][0]==r] for r in (0,1)]
    C=[[i for i in range(6) if B[i][1]==c] for c in (0,1)]
    Fs=[f(X,R[0]),f(X,R[1]),f(P,C[0]),f(P,C[1])]
    recs=[tuple(z%q for z in rec(g)) for g in Fs]
    ps=[pair(out(a),out(b))%q for a,b in itertools.combinations(Fs,2)]
    return recs==[(1,0),(1,0),(0,q-1),(0,q-1)] and not any(ps), recs, ps
rng=np.random.default_rng(1)
parts=[((0,0),(0,0),(0,1),(1,0),(1,1),(1,1)),((0,0),(0,0),(0,0),(0,1),(1,0),(1,1)),((0,0),(0,1),(1,0),(1,1),(2,2),(2,2))]
print("q=3 all weights -1, four cells:",verify(3,parts[2],[(0,2)]*4+[(0,0)]*2,[(2,0)]*4+[(0,0)]*2))
print("control, one weight changed:",verify(3,parts[2],[(0,2)]*3+[(0,1)]+[(0,0)]*2,[(2,0)]*4+[(0,0)]*2)[0])
for q in (2,3,4,5,6,8,12,0):
    ok=None
    for B in parts[:2]:
        N=60000
        W=rng.integers(-1 if q==0 else 0, 2 if q==0 else q,(N,6,2)); m=(lambda z:z) if q==0 else (lambda z:z%q)
        r=np.array([b[0] for b in B]); c=np.array([b[1] for b in B])
        S=lambda s:W[:,s].sum(1)
        gx=np.ones(N,bool); gp=gx.copy()
        for k in (0,1):
            s=S(np.where(r==k)[0]); gx&=(m(s[:,1]-1)==0)&(m(s[:,0])==0)
            s=S(np.where(c==k)[0]); gp&=(m(s[:,0]-1)==0)&(m(s[:,1])==0)
        XX=W[gx][:1500]; PP=W[gp][:1500]
        good=np.ones((len(XX),len(PP)),bool)
        for i in (0,1):
            for j in (0,1):
                s=np.where((r==i)&(c==j))[0]
                br=XX[:,s,0] @ PP[:,s,1].T - XX[:,s,1] @ PP[:,s,0].T   # [now,before]=1
                good&=(m(br+1)==0)      # must equal [x,-p]=-1
        h=np.argwhere(good)
        if len(h):
            X=XX[h[0][0]].tolist(); P=PP[h[0][1]].tolist()
            ok=(B,X,P,[verify(k,B,X,P)[0] for k in ([q] if q else range(2,14))]); break
    print("q",q if q else "integers",ok)
