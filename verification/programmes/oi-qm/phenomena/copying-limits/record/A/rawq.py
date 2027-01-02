# q>=3: random known apparatus on the cells within distance 2 of the origin, quiet elsewhere. Raw exact clone(s) of the state of the cell at 0 at tick T.
import numpy as np, sys
def step(P,C,q):
    s=np.zeros(C.shape,np.int16)
    for a in(1,2,3):
        for d in(1,-1): s+=np.roll(C,d,a)
    return ((s+1)//3-P)%q
def search(q,T,ws,seed,batches,B=400,rad=2):
    """world w: the values of time parity; the two worlds are searched separately and then joined. returns apparatus lists"""
    m=T+rad+1; M=2*m+1; g=np.indices((M,M,M))-m; near=(abs(g).sum(0)<=rad); par=g.sum(0)%2; rng=np.random.default_rng(seed); out={}
    for k in range(batches):
        P=np.where(near,rng.integers(0,q,(B,M,M,M)),0).astype(np.int16);C=np.where(near,rng.integers(0,q,(B,M,M,M)),0).astype(np.int16)
        good=[np.ones(B,bool),np.ones(B,bool)]
        for s in range(q):
            p=P.copy();c=C.copy();p[:,m,m,m]=s;c[:,m,m,m]=s
            for _ in range(T): p,c=c,step(p,c,q)
            for w in ws:
                i=tuple(m+x for x in w); good[0]&=c[(slice(None),)+i]==s; good[1]&=p[(slice(None),)+i]==s   # T odd, w odd: newer slot shares the world of S newer
        for j in(0,1):
            if j not in out and good[j].any():
                n=int(np.argmax(good[j])); out[j]=(P[n],C[n],k*B+n+1)
        if len(out)==2: break
    return out,m,par
def join(out,m,par):
    # j=0: world of S newer (cells: newer slot if par 0, older slot if par 1); j=1 the other
    P=np.where(par==1,out[0][0],out[1][0]);C=np.where(par==0,out[0][1],out[1][1]); return P,C
def verify(q,T,ws,P,C,m):
    for p0 in range(q):
        for c0 in range(q):
            p=P[None].copy();c=C[None].copy();p[0,m,m,m]=p0;c[0,m,m,m]=c0
            for _ in range(T): p,c=c,step(p,c,q)
            if any((p[(0,)+tuple(m+x for x in w)],c[(0,)+tuple(m+x for x in w)])!=(p0,c0) for w in ws): return False
    return True
if __name__=="__main__":
    for q,ws,b in((3,[(1,0,0)],50),(3,[(1,0,0),(-1,0,0)],150),(4,[(1,0,0)],100)):
        for T in(3,5):
            out,m,par=search(q,T,ws,1,b); 
            if len(out)==2:
                P,C=join(out,m,par); print(q,ws,"T",T,"tries",out[0][2],out[1][2],"verified on all",q*q,"states:",verify(q,T,ws,P,C,m)); break
            else: print(q,ws,"T",T,"found worlds",sorted(out),"in",b*400)
