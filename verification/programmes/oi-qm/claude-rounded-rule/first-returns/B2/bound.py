# bound on the strength of any exact compact/moving pattern in a W-cube (energy norm of the linear rule)
import numpy as np,sys
for W,TS in ((2,(3,4,5,6,8)),(3,(5,6,8,10,12)),(4,(6,8,10,12))):
    n=W**3;best=None
    for T in TS:
        L=W+2*T+4;o=T+2;K=2*n
        A=np.zeros((K,L,L,L),dtype=np.float32);B=np.zeros_like(A);i=0
        for t in (0,1):
            for x in range(W):
                for y in range(W):
                    for z in range(W):
                        (B if t else A)[i,o+x,o+y,o+z]=1;i+=1
        nb=lambda U:sum(np.roll(U,s,a) for s in (1,-1) for a in (1,2,3))
        idx=[(o+x,o+y,o+z) for x in range(W) for y in range(W) for z in range(W)]
        # Gram matrix in V
        G=np.zeros((K,K));Adj=np.array([[1. if sum(abs(p[q]-r[q]) for q in range(3))==1 else 0. for r in idx] for p in idx])
        G[:n,:n]=np.eye(n);G[n:,n:]=np.eye(n);G[:n,n:]=-Adj/6;G[n:,:n]=-Adj/6
        for t in range(T):
            A,B=B,nb(B)/3-A
        # inner products <basis shifted by d, evolved>: u=t slice B, v=t-1 slice A: <s,s'>=uu'+vv'-(u S_v'+ v S_u')/6
        SA=nb(A);SB=nb(B);C=np.linalg.cholesky(G);Ci=np.linalg.inv(C);rho=0;arg=None
        FA=A-SB/6;FB=B-SA/6
        D=[(a,b,c) for a in range(0,T+1) for b in range(0,a+1) for c in range(0,b+1) if a<=T]
        for d in D:
            if max(d)+W>T+W+1:continue
            ix=np.array([(p[0]+d[0],p[1]+d[1],p[2]+d[2]) for p in idx]).T
            M=np.concatenate([FA[:,ix[0],ix[1],ix[2]],FB[:,ix[0],ix[1],ix[2]]],1).astype(float) # K x K : <e_j(shift), L^T e_i>
            s=np.linalg.norm(Ci@M@Ci.T,2)
            if s>rho:rho,arg=s,d
        na=n+6*W*W; E=na*T*T/9/(1-rho)**2 if rho<1 else np.inf
        lam=1-np.cos(np.pi/(W+1));r=(W,T,round(rho,3),arg,round(E,1),round((E/lam)**.5,1),round((E/lam/2/n)**.5,1))
        if best is None or E<best[4]:best=r
        print('W T rho worst-shift Emax |u|max rms',r)
    print('best',best)
