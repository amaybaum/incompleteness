# exact counting (nonnegative sums, float64) of integer fluxes |h|<=K on an L^d box with outflow-inflow = e(x)
import numpy as np, itertools, math, sys
def site(d,K,e):
    q=2*K+1; v=range(-K,K+1); T=np.zeros((q,)*(2*d))
    for s in itertools.product(range(q),repeat=2*d):
        if sum(s[d:])-sum(s[:d])==e: T[s]=1   # out(+faces)-in(-faces)
    return T
def count(L,d,K,e,bc=None):
    """e: dict site->charge. bc None: all boundary fluxes free (summed). bc: dict (site,axis,side)->outward flux, others 0"""
    q=2*K+1; one=np.ones(q)
    TT={c:site(d,K,c) for c in set(e.values())|{0}}
    def bvec(x,a,side):
        if bc is None: return one
        f=bc.get((x,a,side),0); f=f if side>0 else -f
        w=np.zeros(q); w[f+K]=1; return w
    # frontier: dict of open links -> axis order list
    S=np.ones(()); axes=[]
    for x in itertools.product(range(L),repeat=d):
        # attach incoming boundary links
        for a in range(d):
            if x[a]==0: S=np.multiply.outer(S,bvec(x,a,-1)); axes.append((x,a))
        inc=[(x,a) for a in range(d)]
        idx=[axes.index(l) for l in inc]
        S=np.tensordot(S,TT[e.get(x,0)],axes=(idx,list(range(d))))
        axes=[l for l in axes if l not in inc]
        out=[]
        for a in range(d):
            y=tuple(x[i]+(i==a) for i in range(d)); out.append((y,a))
        axes+=out
        for a in range(d):
            y=out[a][0]
            if y[a]==L:
                k=axes.index(out[a]); S=np.tensordot(S,bvec(x,a,1),axes=(k,0)); axes.pop(k)
    return float(S)
if __name__=="__main__":
    # control 1: d=1, K=1, L=3, no charge: 3 ; one charge at centre: h in {-1,0}: 2
    print("ctrl d1",count(3,1,1,{}),count(3,1,1,{(1,):1}))
    # control 2: brute force d=2 L=2
    def brute(L,K,e):
        links=[]; 
        for x in range(L+1):
            for y in range(L): links.append(('x',x,y))
        for x in range(L):
            for y in range(L+1): links.append(('y',x,y))
        ix={l:i for i,l in enumerate(links)}; n=0
        for h in itertools.product(range(-K,K+1),repeat=len(links)):
            if all(h[ix['x',x+1,y]]-h[ix['x',x,y]]+h[ix['y',x,y+1]]-h[ix['y',x,y]]==e.get((x,y),0) for x in range(L) for y in range(L)): n+=1
        return n
    print("ctrl d2 L2",count(2,2,1,{}),brute(2,1,{}),count(2,2,1,{(0,0):1}),brute(2,1,{(0,0):1}))
    for K in (1,2):
        for L in ((3,5,7,9) if K==1 else (3,5)):
            c=L//2; z=math.log(count(L,2,K,{})); r=[]
            r.append(math.log(count(L,2,K,{(c,c):1}))-z)
            r.append(math.log(count(L,2,K,{(c,c):1,(c-1,c):1}))-z)
            r.append(math.log(count(L,2,K,{(c,c):2}))-z)
            print("d2 K",K,"L",L,"lnM0/V %.4f"%(z/L**2),"dlnM: 1 charge, 2 adjacent, one of 2:",["%.4f"%t for t in r])
    # filling: number of charges n placed in a row-major even pattern, d=2
    L=8; z=math.log(count(L,2,1,{})); 
    import random; random.seed(1); sites=list(itertools.product(range(L),repeat=2)); random.shuffle(sites)
    print("d2 L8 random filling n, lnM-lnM0:",[(n,round(math.log(count(L,2,1,{s:1 for s in sites[:n]}) or 1e-300)-z,3)) for n in (1,2,4,8,12,16,20)])
    for L in (2,3):
        c=L//2; z=math.log(count(L,3,1,{}))
        print("d3 K1 L",L,"lnM0/V %.4f"%(z/L**3),"1 charge %.4f"%(math.log(count(L,3,1,{(c,c,c):1}))-z),"2 adj %.4f"%(math.log(count(L,3,1,{(c,c,c):1,(c-1,c,c):1}))-z), "one of 2 %.4f"%(math.log(count(L,3,1,{(c,c,c):2}))-z))
        # fixed boundary: closed vs one exit
        z0=math.log(count(L,3,1,{},{})); z1=math.log(count(L,3,1,{(c,c,c):1},{((c,c,L-1),2,1):1}))
        print("   fixed boundary: lnM(0) %.4f, lnM(1 charge, one exit)-lnM(0) %.4f"%(z0,z1-z0))
