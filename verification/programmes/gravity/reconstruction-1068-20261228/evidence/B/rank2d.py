import numpy as np, sys
from rank import rank
def test(name,G,q,seed=2,L=5):
    rng=np.random.default_rng(seed); U=q**4; R=U+40
    p=rng.integers(0,q,(R,L,L)); y=rng.integers(0,q,(R,L,L))
    S=sum(np.roll(y,s,a) for a in(1,2) for s in(1,-1)); a,b=y,(G(S)-p)%q
    def cnt(p,y):
        s=p*q+y; i=(s*q*q+np.roll(s,-1,1)).reshape(R,-1); M=np.zeros((R,U),dtype=np.int64)
        for j in range(L*L): np.add.at(M,(np.arange(R),i[:,j]),1)
        return M
    r=rank(cnt(a,b)-cnt(p,y)); print(f"2D pair window {name} q={q}: null={U-r} trivial={q*q} excess={U-r-q*q}",flush=True)
test('f3',lambda s:(s+1)//3,4); test('f3',lambda s:(s+1)//3,5); test('f2',lambda s:s//2,5)
