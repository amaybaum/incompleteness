import numpy as np, itertools, time, sys
P=1000003
def rank_mod(M,p=P):
    M=(M%p).astype(np.int64).copy(); r=0; rows,cols=M.shape
    for c in range(cols):
        if r==rows: break
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        k=r+nz[0]
        if k!=r: M[[r,k]]=M[[k,r]]
        M[r]=M[r]*pow(int(M[r,c]),p-2,p)%p
        idx=r+1+np.nonzero(M[r+1:,c])[0]
        if len(idx): M[idx,c:]=(M[idx,c:]-M[idx,c][:,None]*M[r,c:])%p
        r+=1
    return r
def step(u,v,q,d,al=None):
    S=sum(np.roll(v,s,a) for a in range(d) for s in(1,-1))
    if al is None: f=(S+1)//3 if d==3 else (S+(1 if d==1 else 2))//(2*d)   # d=3 rounded rule
    else: f=al*S
    return v,(f-u)%q
def counts(u,v,q,d,wins):
    out=[]
    for w in wins:
        code=np.zeros_like(u)
        for (sl,off) in w:
            a=u if sl==0 else v
            code=code*q+np.roll(a,[-o for o in off],tuple(range(d)))
        out.append(np.bincount(code.ravel(),minlength=q**len(w)))
    return np.concatenate(out)
def starcounts(u,v,q,d):
    # cubic-symmetric star window: histogram classes of neighbours of u and of v (q=2)
    nu=sum(np.roll(u,s,a) for a in range(d) for s in(1,-1)); nv=sum(np.roll(v,s,a) for a in range(d) for s in(1,-1))
    m=2*d*(q-1)+1
    return np.bincount(((u*q+v)*m+nu).ravel()*m+nv.ravel(),minlength=q*q*m*m)
def run(q,d,L,wins,ticks=1,al=None,star=False,seed=0,extra=60):
    rng=np.random.default_rng(seed)
    cnt=(lambda u,v:starcounts(u,v,q,d)) if star else (lambda u,v:counts(u,v,q,d,wins))
    n=len(cnt(np.zeros((L,)*d,int),np.zeros((L,)*d,int)))
    D=[];C=[];ref=None
    for i in range(n+extra):
        # mixture of densities, so rare patterns occur
        pr=rng.dirichlet(np.ones(q)*rng.choice([.3,1,3])); 
        u=rng.choice(q,(L,)*d,p=pr);v=rng.choice(q,(L,)*d,p=rng.dirichlet(np.ones(q)) if i%2 else pr)
        a=cnt(u,v); C.append(a)
        for _ in range(ticks): u,v=step(u,v,q,d,al)
        D.append(cnt(u,v)-a)
    C=np.array(C);D=np.array(D)
    null_D=n-rank_mod(D); trivial=n-rank_mod(C[1:]-C[0])
    return n,null_D-trivial
def box(shape):
    return [(s,o) for s in(0,1) for o in itertools.product(*[range(k) for k in shape])]
def orient(shape):
    return [box(p) for p in sorted(set(itertools.permutations(shape)))]
if __name__=="__main__":
    t=time.time()
    print("control d=1 basic rule q=2 w=2 (moving marks kept):",run(2,1,24,[box((2,))],al=1))
    print("control d=1 basic q=3 w=2",run(3,1,24,[box((2,))],al=1))
    for q in(2,3,4):
        for tk in(1,2):
            print("d=3 rounded q",q,"1 cell ticks",tk,run(q,3,6,[box((1,1,1))],tk),flush=True)
    for q in(2,3):
        for tk in(1,2):
            print("d=3 rounded q",q,"2 cells",tk,run(q,3,6,orient((2,1,1)),tk),round(time.time()-t,1),flush=True)
    for tk in(1,2): print("d=3 q=2 star symmetric",tk,run(2,3,6,None,tk,star=True),round(time.time()-t,1),flush=True)
    for tk in(1,2): print("d=3 q=2 2x2x1",tk,run(2,3,6,orient((2,2,1)),tk),round(time.time()-t,1),flush=True)
