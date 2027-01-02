"""Elementary rules, room of n cells, all known surroundings within the light cone, reader = snapshot of everything outside the
room at one deadline t <= T. Per rule: number of classes; does one device tell all classes apart; is the state space
(all preparations allowed) a simplex; the partitions of the contents that single devices produce."""
import numpy as np, itertools
def partitions(f,n,T,chunk=1<<14,exact=False):
    """f: table of 8 next values. set of partitions (tuples of labels)"""
    m=2*T; K=2**n; room=np.arange(K); pairs=list(itertools.combinations(range(K),2)); codes=set()
    pw=np.array([1<<j for j in range(len(pairs))],dtype=np.int64)
    for a in range(0,4**m,chunk):
        o=np.arange(a,min(4**m,a+chunk),dtype=np.int64)
        c=np.zeros((len(o),K,n+2*m),np.uint8)
        for i in range(m): c[:,:,i]=(o>>i&1)[:,None]; c[:,:,m+n+i]=(o>>(m+i)&1)[:,None]
        for i in range(n): c[:,:,m+i]=(room>>i&1)[None,:]
        for t in range(1,T+1):
            c=f[4*c[:,:,:-2]+2*c[:,:,1:-1]+c[:,:,2:]]
            if exact and t<T: continue
            off=m-t; k=c.shape[2]; keep=[i for i in range(k) if not off<=i<off+n]
            R=np.packbits(c[:,:,keep],axis=2); R=np.concatenate([R,np.zeros((*R.shape[:2],8-R.shape[2]),np.uint8)],axis=2) if R.shape[2]<8 else R
            R=np.ascontiguousarray(R).view(np.int64)[:,:,0]
            e=np.zeros(len(o),np.int64)
            for j,(s,u) in enumerate(pairs): e|=(R[:,s]==R[:,u]).astype(np.int64)<<j
            codes|=set(np.unique(e).tolist())
    P=set()
    for e in codes:
        lab=list(range(K))
        for j,(s,u) in enumerate(pairs):
            if e>>j&1: lab[u]=min(lab[u],lab[s])
        P.add(tuple(lab))
    return sorted(P)
def analyse(P):
    K=len(P[0]); lab=[tuple(p[s] for p in P) for s in range(K)]; rep=[lab.index(x) for x in sorted(set(lab))]; k=len(rep)
    one=any(len({p[s] for s in rep})==k for p in P)
    V=np.array([[1]+[int(p[s]==v) for p in P for v in range(K)] for s in rep])
    G=V@V.T                                                       # integer rank, exact by determinant with fractions
    return k,one,rank(G)==k
def rank(M):
    from fractions import Fraction
    M=[[Fraction(int(x)) for x in r] for r in M]; r=0
    for c in range(len(M[0])):
        p=next((i for i in range(r,len(M)) if M[i][c]!=0),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]
        for i in range(r+1,len(M)):
            q=M[i][c]/M[r][c]
            if q: M[i]=[x-q*y for x,y in zip(M[i],M[r])]
        r+=1
    return r
rule=lambda r: np.array([r>>i&1 for i in range(8)],np.uint8)
