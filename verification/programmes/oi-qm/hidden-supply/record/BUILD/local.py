import sys, itertools, numpy as np
rg=np.random.default_rng(9); w=sys.argv[1]; PL=list(itertools.combinations(range(4),2))
def sh(a,m,s=1): return np.roll(a,-s,axis=m+1)         # value at x+m
def signs(F):                                          # F[(mu,nu)][batch,x,y,z,w]; sign of edge (x,mu)
    S=[np.zeros_like(F[PL[0]]) for _ in range(4)]
    for (m,n) in PL: f=F[(m,n)]; S[m]^=f^np.roll(f,1,axis=n+1); S[n]^=f^np.roll(f,1,axis=m+1)
    return S
def sweep(F,e):
    for pl in PL:
        if e: F[pl]^=(rg.random(F[pl].shape,dtype=np.float32)<e)
        m,n=pl; S=[None]*4                              # only the two signs needed
        for k in (m,n):
            s=np.zeros_like(F[pl])
            for o in range(4):
                if o!=k: f=F[(min(k,o),max(k,o))]; s^=f^np.roll(f,1,axis=o+1)
            if e: s^=(rg.random(s.shape,dtype=np.float32)<e)
            S[k]=s
        F[pl]^=S[m]&S[n]
def lost(F,L):
    G={k:v.copy() for k,v in F.items()}
    for _ in range(4*L): sweep(G,0)
    S=signs(G); bad=np.zeros(len(G[PL[0]]),bool)
    for s in S: bad|=s.any((1,2,3,4))
    for (m,n),f in G.items(): g=f.take(0,axis=n+1).take(0,axis=m+1); bad|=(g.sum((1,2))%2).astype(bool)
    return bad
if w=='4d':
    e=float(sys.argv[2]); mx=int(sys.argv[3])
    for L in [int(x) for x in sys.argv[4].split(',')]:
        B=max(8,int(12000/L**4)); F={p:np.zeros((B,L,L,L,L),bool) for p in PL}; loss=0;ev=5;t=0
        while t<mx and loss<200:
            for _ in range(ev): sweep(F,e)
            t+=ev; b=lost(F,L); loss+=b.sum()
            for p in PL: F[p][b]=False
        print(f'T2 four dimensions, one local rule, e={e}: L={L} life {B*t/max(loss,1):.0f} sweeps ({loss} losses in {B*t})',flush=True)
if w=='toom':
    for d in (.02,.05,.08,.15):
        o=[]
        for L in (4,8,16):
            B=4000//L; A=np.zeros((B,L,L),bool); loss=0;t=0
            while t<6000//L*2 and loss<400:
                A=((A&np.roll(A,1,1))|(A&np.roll(A,1,2))|(np.roll(A,1,1)&np.roll(A,1,2)))^(rg.random(A.shape,dtype=np.float32)<d); t+=1
                b=A.mean((1,2))>.5; loss+=b.sum(); A[b]=False
            o.append((L,round(B*t/max(loss,1)),int(loss)))
        print('T3 plain fact, corner rule, noise',d,': (L, life, losses)',o,flush=True)
