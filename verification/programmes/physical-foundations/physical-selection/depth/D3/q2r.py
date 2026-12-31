"""Second-order binary rules without gas.  (a) energy transport in the ordered phase of T={3}; (b) which backgrounds form from block starts, T={3} against the rounded rule T={2,3,4}."""
import numpy as np
def nb(X): return sum(np.roll(X,s,a) for a in range(3) for s in(1,-1))
def step(X,P,T): n=nb(X);return P^np.isin(n,T).astype(np.int8),X
def transport(L=48,r=.10,runs=6):
    x=np.arange(L);out={}
    for nm in(1,2,3,4):
        e=np.cos(2*np.pi*nm*x/L)[:,None,None];c=[]
        for sd in range(runs):
            rng=np.random.default_rng(sd);pr=r*(1+.6*e)*np.ones((L,)*3)
            X=(rng.random((L,)*3)<pr).astype(np.int8);P=(rng.random((L,)*3)<pr).astype(np.int8);y=[]
            for t in range(121):
                if t%4==0:
                    d=sum((P!=np.roll(X,s,a)).mean((1,2)) for a in range(3) for s in(1,-1));y.append((d*np.cos(2*np.pi*nm*x/L)).mean())
                X,P=step(X,P,(3,))
            c.append(np.array(y)/y[0])
        out[nm]=np.mean(c,0)
    return out
def order(X):
    """largest share of the variance in one Fourier mode after folding out the mean: 1 = one simple periodic pattern (uniform counts too)"""
    F=np.abs(np.fft.fftn(2.*X-1))**2/X.size**2;return float(F.max()),tuple(int(v) for v in np.unravel_index(F.argmax(),F.shape))
def formation(T,L,start,rng,ticks):
    if start=='blocks':
        b=rng.integers(0,2,(L//4,)*3).repeat(4,0).repeat(4,1).repeat(4,2);X=(b^(rng.random((L,)*3)<.05)).astype(np.int8);P=(b^(rng.random((L,)*3)<.05)).astype(np.int8)
    else: X=(rng.random((L,)*3)<start).astype(np.int8);P=(rng.random((L,)*3)<start).astype(np.int8)
    o0=order(X)
    for _ in range(ticks): X,P=step(X,P,T)
    return round(o0[0],3),round(order(X)[0],3),order(X)[1],round(float(X.mean()),3)
if __name__=='__main__':
    o=transport();print('T={3}, 10 % wrong: energy wave of n waves on 48 cells, cosine part at ticks 0,20,40,80,120')
    for n,y in o.items(): print(n,[round(float(y[i]),3) for i in(0,5,10,20,30)])
    for T in((3,),(2,3,4)):
        for s in('blocks',.02,.005):
            print('T',T,'start',s,[formation(T,32,s,np.random.default_rng(sd),4000) for sd in range(4)],flush=True)
