from core import *
import itertools
from t13f import frames
nb=lambda X:sum(np.roll(X,d,ax) for ax in(-3,-2,-1) for d in(1,-1))
Cc=np.array([1,0,-1,0]); g=np.arange(4); a_,b_,c_=np.meshgrid(g,g,g,indexing='ij')
Fold=(-1)**b_*((a_+b_)%2==1)*Cc[c_]+(-1)**c_*((b_+c_)%4==1)*Cc[a_]+(-1)**a_*((c_+a_)%4==3)*Cc[b_]
fr=[(np.array(M),h) for M,h in frames()]
def rotated(F):
    g=np.indices((4,4,4)).reshape(3,-1); out=[];hs=[]
    for M,h in fr:
        G=F[tuple((M@g)%4)].reshape(4,4,4)
        for tr in itertools.product(range(4),repeat=3): out.append(np.roll(G,tr,(0,1,2))); hs.append(h)
    return np.array(out),np.array(hs)
def odd(F,tips,T,n=8):   # n=8 torus: the light cone |x|<=T<=3 does not wrap
    assert T<=4
    G,hs=rotated(F); G=np.tile(G,(1,n//4,n//4,n//4)); s=(1,1,-1,-1); res=[]
    for ph in range(4):
        a=(s[ph-1]*G).astype(np.int32); b=(s[ph]*G).astype(np.int32)
        for k,v in enumerate(tips):
            e=[0,0,0];e[k]=1; b[(slice(None),*e)]+=v
        for t in range(T): a,b=b,R(nb(b))-a
        d=b[:,0,0,0]-s[(ph+T)%4]*G[:,0,0,0]; res.append((d[hs>0].sum(),d[hs<0].sum()))
    return res
def chiral(seed=8):
    rng=np.random.default_rng(seed); F=np.zeros((4,4,4),int)
    for p in rng.permutation(64)[:rng.integers(4,40)]:
        i=np.unravel_index(p,(4,4,4)); v=rng.choice([-1,1]); F[i]=v
        if abs(nb(F)).max()>1: F[i]=0
    return F
