# every way to split: list all writings x+k and p+k (k known) at step t and look for two disjoint regions
from o2 import fresh
from o import *
def reps(K,t,L,d,q,r):
    N=L**d; k=len(K); C=np.array(list(itertools.product(range(q),repeat=k)),dtype=np.int64) if q**k<=7000 else None
    base=np.zeros((2,2*N),dtype=np.int64); base[0,r]=1; base[1,N+r]=1
    M=np.vstack([base,K]); a,b=M[:,:N],M[:,N:]
    for _ in range(t): a,b=back(a,b,L,d,q)
    G=np.hstack([a,b]).astype(np.int16); W=(C.astype(np.int16) @ G[2:])%q; res=[]
    for i in (0,1):
        F=(W+G[i])%q; s=(F[:,:N]!=0)|(F[:,N:]!=0); s=np.unique(s,axis=0)
        s=np.hstack([s,np.zeros((len(s),(-N)%64),bool)]); res.append(np.packbits(s,axis=1).view(np.uint64))
    return res
def disj(A,B):
    o=np.zeros((len(A),len(B)),bool)
    for i in range(0,len(A),256):
        z=np.ones((len(A[i:i+256]),len(B)),bool)
        for w in range(A.shape[1]): z&=(A[i:i+256,w][:,None]&B[:,w][None])==0
        o[i:i+256]=z
    return o
def verdict(K,t,L,d,q,r):
    X,P=reps(K,t,L,d,q,r); xx=disj(X,X); pp=disj(P,P); o=("x" if xx.any() else "")+("p" if pp.any() else "")
    if o=="xp":
        xp=disj(X,P)
        for i,j in zip(*np.nonzero(xx)):
            if i<=j:
                p2=np.nonzero(xp[i])[0]; p1=np.nonzero(xp[j])[0]
                if len(p1) and len(p2) and pp[np.ix_(p1,p2)].any(): return "xp!"
    return o or "-"
print("D. ALL splits (x fact, p fact, ! pair fact), steps 1,2,3,..")
for d,L,R,q,ts in ((1,9,1,2,5),(1,9,1,3,5),(2,9,1,2,5),(2,9,1,3,3),(3,7,1,2,3)):
    S,dist,c=world(L,d); r=int(np.where(dist==0)[0][0]); P=np.where(dist<=R)[0]
    for T in (0,1,2):
        K=fresh(P,T,r,L,d,q); print(f" d{d} L{L} q{q} R{R} T{T} rest[{len(K)},{brk(K,q)}]",[verdict(K,t,L,d,q,r) for t in range(1,ts+1)],flush=True)
