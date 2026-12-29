import numpy as np, sys
rg=np.random.default_rng(3)
def lin(N):
    S=1<<N
    while True:
        c=rg.integers(0,S,N); p=np.zeros(S,int)
        for i in range(N): p^=np.where(np.arange(S)>>i&1,c[i],0)
        if len(np.unique(p))==S: return p
def opt(N,R,T,kind,starts,sweeps):
    S=1<<N;K=1<<R;A=2*K
    f=lin(N) if kind=='lin' else rg.permutation(S); P=[f if kind in('lin','fix') else rg.permutation(S) for _ in range(T)]
    I=np.empty((S,K)); best=0
    D0=np.zeros((S,K));D0[0::2,0]=1;D0[1::2,0]=-1
    for st in range(starts):
        g=[rg.permutation(A) for _ in range(T)]; last=-1
        def fwd(D,t,gt=True):
            E=np.empty_like(D);E[P[t]]=D;E=E.reshape(S//2,A)
            if not gt: return E
            F=np.empty_like(E);F[:,g[t]]=E;return F.reshape(S,K)
        for sw in range(sweeps):
            Ds=[D0]
            for t in range(T): Ds.append(fwd(Ds[-1],t))
            sg=np.sign(Ds[-1].sum(0));sg[sg==0]=1; V=np.broadcast_to(sg,(S,K)).copy()
            for t in range(T-1,-1,-1):                       # best g[t] given the rest: assignment problem
                E=fwd(Ds[t],t,False); C=E.T @ V.reshape(S//2,A); r,c=LSA(-C); g[t]=c; val=C[r,c].sum()/S
                V=V.reshape(S//2,A)[:,g[t]].reshape(S,K)[P[t]]
            if val<last+1e-9: break
            last=val
        best=max(best,last)
    return best
def diary(N,T,kind,swap):
    S=1<<N; f=lin(N) if kind=='lin' else rg.permutation(S); s=np.arange(S); h=np.zeros(S,np.int64); out=[]
    for t in range(T):
        s=(f if kind in('lin','fix') else rg.permutation(S))[s]; h=h*2+(s&1); s=s&~1 if swap else s; _,h=np.unique(h,return_inverse=True)
        d=np.zeros(h.max()+1);np.add.at(d,h,1-2*(np.arange(S)&1)); out.append(np.abs(d).sum()/S)
    return out
if __name__=='__main__':
    w=sys.argv[1]
    if w=='d':
        for k in('rand','lin'):
            for N in(6,8,10,12):
                o=np.mean([diary(N,2*N,k,sw) for sw in(0,1) for _ in range(6)],0); print('full diary',k,'N',N,'mean advantage after N/2,N-2,N,N+2,3N/2 readings',[round(float(o[i-1]),2) for i in(N//2,N-2,N,N+2,3*N//2)])
    else:
        for a in sys.argv[2:]:
            N,R,T,k,st,sw=a.split(','); v=[opt(int(N),int(R),int(T),k,int(st),int(sw)) for _ in range(2)]; print('best plan found: N',N,'memory',R,'steps',T,k,[round(x,3) for x in v],flush=True)
