import numpy as np, itertools
def test():
    L,q=5,3; rng=np.random.default_rng(0); S=np.array(list(itertools.product(range(q),repeat=2*L))); a,b=S[:,:L],S[:,L:]
    n=(np.floor_divide(np.roll(b,1,1)+np.roll(b,-1,1)+1,3)-a)%q; w=q**np.arange(2*L); idx=lambda x,y:np.concatenate([x,y],1)@w
    V=[1,2,3]; codeV=lambda s:s[:,V+[v+L for v in V]]@(q**np.arange(6)); Dp=lambda p:np.log(len(p))+np.sum(p[p>0]*np.log(p[p>0]))
    T=np.concatenate([b,n],1); ok=len(set(T@w))==len(S); eps=.2; mx=0
    for k in range(6):
        # law: V concentrated, neighbours informative -> try to push departure into V
        p=rng.random(len(S))**(4**k); p/=p.sum()
        d0=Dp(np.bincount(codeV(S),p,q**6)); d1=Dp(np.bincount(codeV(T),p,q**6)); mx=max(mx,d1-d0); ok&=d1<=d0+2*np.log(q)+1e-9
        m=np.bincount(codeV(S),p,q**6).reshape([q]*6); c=np.transpose(m,(0,3,1,4,2,5)).reshape(q*q,q*q,q*q); e=c
        for i in range(3): e=(1-eps)*e+eps*e.mean(i,keepdims=True)
        ok&=Dp(e.ravel())<=(1-eps)*Dp(c.ravel())+1e-9
    # departure does flow in through the boundary: older values at the two inner boundary cells equal to what the rule subtracts
    g=lambda x,y:np.floor_divide(x+y+1,3)%q
    p=((a[:,1]==g(b[:,0],b[:,2]))&(a[:,3]==g(b[:,2],b[:,4]))).astype(float);p/=p.sum()
    gain=Dp(np.bincount(codeV(T),p,q**6))-Dp(np.bincount(codeV(S),p,q**6))
    return bool(ok and gain>.5 and gain<=2*np.log(q)+1e-9)
if __name__=='__main__': print(test())
