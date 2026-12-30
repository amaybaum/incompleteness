import numpy as np, itertools, time, sys
def world(L,d):
    S=list(itertools.product(range(L),repeat=d)); c=L//2
    dist=np.array([sum(abs(a-c) for a in s) for s in S]); return S,dist,c
def Ad(x,L,d):
    y=x.reshape((x.shape[0],)+(L,)*d); return sum(np.roll(y,s,a+1) for a in range(d) for s in (1,-1)).reshape(x.shape)
def back(a,b,L,d,q): return (-b)%q,(a+Ad(b,L,d))%q      # quantity at t written by the state at t+1
def fwd(a,b,L,d,q): return (Ad(a,L,d)+b)%q,(-a)%q        # quantity at t+1 written by the state at t
def elim(M,q,cols):
    M=M.copy()%q; r=0
    for c in cols:
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        k=r+nz[0]; M[[r,k]]=M[[k,r]]; M[r]=M[r]*pow(int(M[r,c]),-1,q)%q
        o=np.nonzero(M[:,c])[0]; o=o[o!=r]; M[o]=(M[o]-np.outer(M[o,c],M[r]))%q
        r+=1
        if r==len(M): break
    return M,r
def inside(K,q,keep):  # combinations of K living only on the columns "keep"
    out=[c for c in range(K.shape[1]) if not keep[c]]
    M,r=elim(K,q,out); M=M[r:]; return M[np.any(M,axis=1)]
def brk(K,q):
    if len(K)==0: return 0
    N=K.shape[1]//2; G=(K[:,:N] @ K[:,N:].T - K[:,N:] @ K[:,:N].T)%q
    return elim(G,q,range(G.shape[1]))[1]
def known(P,T,L,d,q):
    N=L**d; I=np.eye(N,dtype=np.int64)[P]; Z=np.zeros_like(I)
    a=np.vstack([I,Z]); b=np.vstack([Z,I])
    for _ in range(T): a,b=back(a,b,L,d,q)
    return np.hstack([a,b])
def two(m): return np.concatenate([m,m])
def gives(B,t,K,r,L,d,q):
    N=L**d; I=np.eye(N,dtype=np.int64)[B]; Z=np.zeros_like(I); a=np.vstack([I,Z]); b=np.vstack([Z,I])
    for _ in range(t): a,b=fwd(a,b,L,d,q)
    M=np.vstack([np.hstack([a,b]),K])%q
    oth=[c for c in range(2*N) if c not in (r,N+r)]
    M,k=elim(M,q,oth); R=M[k:][:,[r,N+r]]; R=R[np.any(R,axis=1)]
    s=set()
    if len(R):
        E,k=elim(R,q,[0,1])
        if k==2: return "x,p"
        v=E[0]; return "x" if v[1]==0 else ("p" if v[0]==0 else "mix%s"%list(map(int,v)))
    return "-"
if __name__=="__main__":
    print("A. patch radius R, time T: by distance of the cell 0,1,2..: B both digits, b only before, n only now, . none; [dim,rank] of all known; surroundings of centre within radius 2: [dim,rank]")
    for d,L,Rs,qs in ((1,17,(3,),(2,3,5)),(3,9,(2,3),(2,3,5))):
        S,dist,c=world(L,d); N=L**d; r=int(np.where(dist==0)[0][0])
        for q in qs:
            for R in Rs:
                P=np.where(dist<=R)[0]
                for T in range(0,R+3):
                    K=known(P,T,L,d,q); line=""
                    for D in range(0,5):
                        kinds=set()
                        for s in np.where(dist==D)[0][: (1 if D==0 else 200)]:
                            keep=np.zeros(2*N,bool); keep[[s,N+s]]=True
                            if D>R-T+2 and T<R: kinds.add("?"); break
                            Q=inside(K,q,keep)
                            kinds.add("." if len(Q)==0 else "B" if len(Q)==2 else "b" if Q[0,s]==0 else "n" if Q[0,N+s]==0 else "m")
                            pass
                        line+="/".join(sorted(kinds))+" "
                    keep=two((dist<=2)&(dist>0)); Q=inside(K,q,keep)
                    print(f"d{d} q{q} R{R} T{T}: {line} all[{len(K)},{brk(K,q)}] near[{len(Q)},{brk(Q,q)}]",flush=True)
