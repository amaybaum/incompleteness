import numpy as np, itertools, sys
P=2147483647
rng=np.random.default_rng(5)
def rankmod(M):
    M=M.copy()%P; r=0; m,n=M.shape
    for c in range(n):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        i=r+nz[0]; M[[r,i]]=M[[i,r]]
        M[r]=M[r]*pow(int(M[r,c]),P-2,P)%P
        o=np.nonzero(M[:,c])[0]; o=o[o!=r]
        M[o]=(M[o]-(M[o,c][:,None]*M[r])%P)%P
        r+=1
        if r==m: break
    return r
def nodeN(a,d):   # a[c], c=2j:+ , 2j+1:-
    S=a.sum(0); ok=S%d==0
    opp=a[[c^1 for c in range(2*d)]]
    b=np.where(ok,S//d-opp,a)
    return np.stack([np.roll(b[c],1 if c%2==0 else -1,axis=c//2) for c in range(2*d)])
def stepW(s,d):
    u,v=s; S=sum(np.roll(v,k,axis=j) for j in range(d) for k in(1,-1))
    return np.stack([v,np.where(S%d==0,S//d-u,u)])
def feats(a,d,rs):
    K=a.shape[0]; out=[];ax=tuple(range(d))
    for r in rs:
        for c in range(K):
            for e in range(K):
                if (tuple(-x for x in r),e,c)<(tuple(r),c,e): continue
                out.append(int((a[c]*np.roll(a[e],[-x for x in r],axis=ax)).sum()))
    out+= [int(a[c].sum()) for c in range(K)]
    return out
def test(name,step,K,d,L,rs,mult=1,sz=6):
    n=len(feats(np.zeros((K,)+(L,)*d,int),d,rs)); rows=[]
    for _ in range(n+25):
        a=mult*rng.integers(-sz,sz+1,(K,)+(L,)*d)
        b=step(a,d); assert True
        rows.append([y-x for x,y in zip(feats(a,d,rs),feats(b,d,rs))])
    M=np.array(rows,dtype=np.int64); rk=rankmod(M); print(name,'unknowns',n,'conserved',n-rk,flush=True)
box=lambda d,R:list(itertools.product(range(-R,R+1),repeat=d))
nn=lambda d:[(0,)*d]+[tuple(s*(i==j) for i in range(d)) for j in range(d) for s in(1,-1)]
test('N d=2 range1',nodeN,4,2,6,box(2,1))
test('N d=2 range1, all divisible (control)',nodeN,4,2,6,box(2,1),2)
test('N d=1 range1 (control)',nodeN,2,1,8,box(1,1))
test('N d=3 nn',nodeN,6,3,4,nn(3))
test('W d=2 range2',stepW,2,2,7,box(2,2))
test('W d=2 range2, all divisible (control)',stepW,2,2,7,box(2,2),2)
test('W d=3 range1',stepW,2,3,5,box(3,1))
