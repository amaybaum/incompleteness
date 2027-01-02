"""raw simulation (wrong-cell law, N x N columns, rest blank) of a device found by per.py, driven by words"""
import json,sys,numpy as np, itertools
from lab import step
def load(fn):
    d=json.load(open(fn)); N,H,T=d['N'],d['H'],d['T']; A=np.zeros((2,T,N,N,2*H+1),np.uint8)
    for w in (0,1):
        for t,x,y,z in d['w%d'%w]: A[w,t,x,y,z+H]=1
    return N,H,T,A
def sim(fn,words,extra=1,pad=1):
    N,H,T,A=load(fn); K=len(words[0]); TT=T*(K+extra); L=TT+T+H+4; Z=2*L+1; n=N+2*pad; m=N//2+pad
    S=[np.zeros((len(words),n,n,Z),np.uint8) for _ in (0,1)]
    for t in (0,1):
        for z in range(-L,L+1):
            k=max(abs(z)-H,0); S[t][:,pad:n-pad,pad:n-pad,z+L]=A[0,(t-k)%T][:,:,min(max(z,-H),H)+H]
        for j in range(K):
            z=-H-1+t-j*T
            S[t][:,m,m,z+L]^=np.array([w[j] for w in words],np.uint8)
    a,b=S; out=[a,b]
    for t in range(2,TT): a,b=step(a,b); out.append(b)
    return np.array(out),(N,H,T,L,m,pad)
if __name__=="__main__":
    fn=sys.argv[1]; words=list(itertools.product((0,1),repeat=3)); D,(N,H,T,L,m,pad)=sim(fn,words)
    W=np.array(words)
    down=[(t) for t in range(D.shape[0]) if (D[t][:,:,:,:L-H]!=D[t][:1,:,:,:L-H]).any(0).sum()>0]
    dd=0
    for t in range(D.shape[0]):
        d=(D[t]!=D[t][:1]); 
        for j in range(3):
            z=-H-1+t-j*T
            if z<-H: d[:,m,m,z+L]=False
        dd+=d[:,:,:,:L-H].sum()
    print('differences below the window, arriving signals excepted:',dd)
    for j in range(3):
        r=[(t,x-pad,y-pad,z-L) for t,x,y,z in np.argwhere((D[:,:,pad:-pad,pad:-pad,L-H:L+H+1]==W[None,:,j,None,None,None]).all(1)) ] if False else []
        E=(D[:,:,:,:,L-H:L+H+1]^D[:,:1,:,:,L-H:L+H+1]); q=np.argwhere((E==W[None,:,j,None,None,None]).all(1))
        q=[tuple(int(v) for v in (t,x-pad,y-pad,z-H)) for t,x,y,z in q if (x,y)!=(m,m)]
        print('bit',j,'shown (up to a known complement) off the lane at',len(q),'cell-ticks, first',q[:5])
    print('wrong cells per slice in the window, no signal:',D[:T,0,:,:,L-H:L+H+1].sum((1,2,3)))
    print('beyond the N x N columns:',int(D[:,:,0].sum()+D[:,:,-1].sum()+D[:,:,:,0].sum()+D[:,:,:,-1].sum()))
