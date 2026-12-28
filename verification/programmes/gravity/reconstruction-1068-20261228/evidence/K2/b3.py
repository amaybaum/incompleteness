import numpy as np
G=lambda s:(s+1)//3
def test(q,L,N=200000,exh=False):
    if exh:
        k=np.arange(q**(2*L));D=np.array([(k//q**i)%q for i in range(2*L)]).T;p,y=D[:,:L],D[:,L:]
    else: p,y=np.random.default_rng(1).integers(0,q,(2,N,L))
    X=lambda v:np.where(v<q//2,1,-1);s=(-1)**np.arange(L)
    E=lambda p,y:(s*X(p)*(X(np.roll(y,-1,1))-X(np.roll(y,1,1)))).sum(1)
    yn=(G(np.roll(y,1,1)+np.roll(y,-1,1))-p)%q
    a,b=E(p,y),E(y,yn);print("q",q,"ring",L,"states",len(p),"violations",int((a!=b).sum()),"values",sorted(set(a.tolist()))[:12])
test(4,4,exh=True);test(4,8);test(4,12);test(6,8);test(5,8)
