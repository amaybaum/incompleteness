# fresh record put at the centre at time T; the rest keeps what the patch left known. Which facts appear t steps later?
from o import *
def fresh(P,T,r,L,d,q):
    N=L**d; K=known(P,T,L,d,q); keep=np.ones(2*N,bool); keep[[r,N+r]]=False
    return inside(K,q,keep)
def bits(M): return [sum(1<<int(j) for j in np.nonzero(w)[0]) for w in M]
if __name__=="__main__":
    print("B. line of 9 cells, q=2, ALL splits into two regions: x fact, p fact, pair fact, by t=1..5")
    L,d,q=9,1,2; S,dist,c=world(L,d); N=L; r=c
    for R in (1,2):
        P=np.where(dist<=R)[0]
        for T in range(0,R+3):
            K=fresh(P,T,r,L,d,q); kb=bits(K); row=[]
            for t in range(1,6):
                I=np.eye(N,dtype=np.int64); Z=0*I; a=np.vstack([I,Z]); b=np.vstack([Z,I])
                for _ in range(t): a,b=fwd(a,b,L,d,q)
                f=bits(np.hstack([a,b])); X,Pp=1<<r,1<<(N+r); g=[]
                def red(v,bs):
                    for w in bs: v=min(v,v^w)
                    return v
                def add(bs,v):
                    v=red(v,bs)
                    return bs if v==0 else sorted(bs+[v],reverse=True)
                def full(vs):
                    bs=[]
                    for v in vs: bs=add(bs,v)
                    return bs
                base=full(kb)
                for m in range(1<<N):
                    bs=base
                    for i in range(N):
                        if m>>i&1: bs=add(add(bs,f[i]),f[N+i])
                    g.append((red(X,bs)==0)|((red(Pp,bs)==0)<<1))
                A=(1<<N)-1
                row.append("".join(ch for ch,ok in (("x",any(g[m]&1 and g[A^m]&1 for m in range(1<<N))),("p",any(g[m]&2 and g[A^m]&2 for m in range(1<<N))),("!",any(g[m]==3 and g[A^m]==3 for m in range(1<<N)))) if ok) or "-")
            print(f" R{R} T{T}: known of the rest [{len(K)},{brk(K,q)}]",row,flush=True)
    print("C. half of the world (B, its mirror image is the other half): what it gives, t=1..4")
    for d,L,R in ((2,9,2),(3,5,1)):
        S,dist,c=world(L,d); N=L**d; r=int(np.where(dist==0)[0][0]); P=np.where(dist<=R)[0]
        B=np.array([i for i,s in enumerate(S) if next((z-c for z in s if z!=c),0)>0])
        for q in (3,):
            for T in range(0,R+3):
                K=fresh(P,T,r,L,d,q)
                print(f" d{d} L{L} q{q} R{R} T{T}: rest [{len(K)},{brk(K,q)}]",[gives(B,t,K,r,L,d,q) for t in (1,2,3,4)],flush=True)

