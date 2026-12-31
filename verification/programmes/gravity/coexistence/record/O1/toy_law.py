# mean response of the toy rule (one wrong A-token), ensemble over directions n and phases; compare with cos(c k T)
import numpy as np,sys
c=1/3**.5
def hil(n,d): # d array -> (a,b) on n x n Hilbert curve
    t=d.copy();x=np.zeros_like(d);y=np.zeros_like(d);s=1
    while s<n:
        rx=1&(t//2);ry=1&(t^rx)
        f=(ry==0)&(rx==1);x=np.where(f,s-1-x,x);y=np.where(f,s-1-y,y)
        sw=ry==0;x,y=np.where(sw,y,x),np.where(sw,x,y)
        x=x+s*rx;y=y+s*ry;t=t//4;s*=2
    return x,y
def sample(T,N,rng,comp=True):
    n=np.abs(rng.normal(size=(N,3)));n/=np.linalg.norm(n,axis=1)[:,None]
    l=n.sum(1);al=n/l[:,None];u=rng.random((N,3))
    def P(nu): # nu (N,m)
        s=np.floor(c*l[:,None]*nu+u[:,[0]]);p1=np.floor(al[:,[0]]*s+u[:,[1]]);p2=np.floor(al[:,[1]]*s+u[:,[2]])
        return np.stack([p1,p2,s-p1-p2],-1)
    M=1024;i0=rng.integers(0,M*M-T-2,size=N)[:,None];a,b=hil(M,i0+np.arange(T+1)[None]);
    a=a-a[:,[0]];b=b-b[:,[0]];sg=rng.choice([-1,1],size=(N,1));a=a*sg
    j=np.stack([a,b-a,-b],-1).astype(float) # a*(1,-1,0)+b*(0,1,-1)
    dv=2*np.round(-(j@n[:,:,None])[:,:,0]/(2*c)) if comp else 0*a
    b0=P(np.zeros((N,1)))
    tag=rng.integers(0,2,size=(N,1))   # A on the front or on the rear packet of its pair
    f=P(T+dv+1-tag)+j-b0; r=P(T+dv-tag)+j-b0; A=P(T+dv)+j-b0
    return f[:,:T],r[:,:T],A[:,T]
if __name__=='__main__':
    rng=np.random.default_rng(1)
    for comp in(True,False):
        for T in(50,200,800):
            N=4000000//T//10;ks=np.linspace(.02,.5,13);acc=np.zeros(len(ks));B=8
            for _ in range(B):
                f,r,A=sample(T,N,rng,comp);S=lambda x,k:np.sinc(k*np.linalg.norm(x,axis=-1)/np.pi)
                acc+=[S(A,k).mean()+(S(f,k)-S(r,k)).sum(1).mean() for k in ks]
            acc/=B
            print(comp,T,[(round(k,2),round(v,2),round(np.cos(c*k*T),2)) for k,v in zip(ks,acc)][:9])
