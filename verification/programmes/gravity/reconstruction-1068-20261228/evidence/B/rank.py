import numpy as np, sys
P=32749
def rank(M):
    M=M%P; r=0; n,m=M.shape
    for c in range(m):
        nz=np.flatnonzero(M[r:,c]); 
        if nz.size==0: continue
        k=r+nz[0]
        if k!=r: M[[r,k]]=M[[k,r]]
        M[r,c:]=M[r,c:]*pow(int(M[r,c]),P-2,P)%P
        rows=r+1+np.flatnonzero(M[r+1:,c])
        if rows.size: M[rows,c:]=(M[rows,c:]-M[rows,c][:,None]*M[r,c:][None,:])%P
        r+=1
        if r==n: break
    return r
def test(name,G,q,w,seed=1):
    rng=np.random.default_rng(seed); L=2*w+3; U=q**(2*w); R=U+60
    p=rng.integers(0,q,(R,L)); y=rng.integers(0,q,(R,L))
    # half of rows with small support differences for good coverage
    def F(p,y):
        s=np.roll(y,1,1)+np.roll(y,-1,1); return y,(G(s)-p)%q
    def cnt(p,y):
        s=p*q+y; idx=np.zeros_like(s)
        for j in range(w): idx=idx*(q*q)+np.roll(s,-j,1)
        M=np.zeros((R,U),dtype=np.int64); 
        for j in range(L): np.add.at(M,(np.arange(R),idx[:,j]),1)
        return M
    M=cnt(*F(p,y))-cnt(p,y)
    r=rank(M); triv=q**(2*(w-1)); print(f"{name} q={q} w={w} unknowns={U} rank={r} null={U-r} trivial={triv} excess={U-r-triv}",flush=True)
f3=lambda s:(s+1)//3
f2=lambda s:s//2
f23=lambda s:2*s//3
idn=lambda s:s
if __name__=="__main__":
  for a in sys.argv[1:]:
      g,q,w=a.split(','); test(g,dict(f3=f3,f2=f2,f23=f23,id=idn)[g],int(q),int(w))
