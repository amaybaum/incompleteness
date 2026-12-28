import numpy as np
r=np.random.default_rng(1)
def S(x,ax):return sum(np.roll(x,s,a) for a in ax for s in(1,-1))
def width(m): # bool (batch,L)
    L=m.shape[1];f=m.argmax(1);l=L-1-m[:,::-1].argmax(1);return l-f+1
def A(q,W,d,T):
    n=W**d;N=q**(2*n);L=W+2*T+2;c=np.arange(1,N);D=np.empty((N-1,2*n),np.int8)
    for i in range(2*n):D[:,i]=c%q;c=c//q
    u=np.zeros((N-1,)+(L,)*d,np.int8);v=u.copy();s=(slice(None),)+(slice(T+1,T+1+W),)*d
    u[s]=D[:,:n].reshape((-1,)+(W,)*d);v[s]=D[:,n:].reshape((-1,)+(W,)*d);ax=range(1,d+1);last=0;ws=[]
    for t in range(T+1):
        m=(u!=0)|(v!=0);w=np.array([width(m.any(tuple(a for a in ax if a!=b))) if d>1 else width(m) for b in ax]);ws.append(w)
        ins=(w<=W).all(0)
        if ins.any():last=t
        k=ins.sum()
        u,v=(-v)%q,(u+S(v,ax))%q
    ws=np.array(ws);print('A d',d,'q',q,'W',W,'last tick inside',last,'of',T,'number inside at end',k,'convex',bool((np.diff(ws,2,axis=0)>=0).all()),flush=True)
A(2,1,2,12);A(3,1,2,12);A(4,1,2,12);A(2,2,2,12);A(3,2,2,7);A(3,2,1,12)
x=np.arange(2**8);b=(x[:,None]>>np.arange(8))&1;p,y=b[:,:4].reshape(-1,2,2),b[:,4:].reshape(-1,2,2);yn=(S(y,(1,2))-p)%2
E=lambda p,y:(p+y).sum((1,2));print('A control L=2 q=2: real sum of all contents kept',(E(p,y)==E(y,yn)).all())
a,b_=1,1;o=[]
for t in range(7):a,b_=b_,6*b_-a;o.append(b_)
print('B uniform',o)
def first(y0,p0):
    p,y=p0,y0
    for t in range(1,16):
        p,y=y,S(y,(0,1,2))-p
        if abs(y).max()>32767:return t,int(y.flat[abs(y).argmax()])
g=np.indices((40,)*3)-20;r2=(g**2).sum(0);one=(r2==0).astype(np.int64)
print('B one cell',first(one,0*one))
for A0,s in((1,3),(10,3),(10,1.5)):
    l=np.rint(A0*np.exp(-r2/2/s**2)).astype(np.int64);print('B lump',A0,s,first(l,l),'cells',int((l!=0).sum()))
for q in(65536,6,2):
    X=[r.integers(0,q,(6,)*3) for _ in range(2)]
    for _ in range(3):X.append((S(X[-1],(0,1,2))-X[-2])%q)
    up=lambda x,i:np.roll(x,-1,i);dn=lambda x,i:np.roll(x,1,i)
    rho=lambda t:X[t]**2-X[t+1]*X[t-1]
    P=lambda i,t:X[t+1]*up(X[t],i)-up(X[t+1],i)*X[t]
    def T(i,j,t,z=0):
        x=X[t]
        if i==j:return (x**2-up(x,i)*dn(x,i))*(1-z)
        return up(x,i)*up(x,j)-x*up(up(x,i),j)
    e1=((rho(2)-rho(1)-sum(P(i,1)-dn(P(i,1),i) for i in range(3)))%q).any()
    def bal(z):return any(((P(i,2)-P(i,1)-sum((up(T(i,i,2,z),i)-T(i,i,2,z)) if i==j else (T(i,j,2)-dn(T(i,j,2),j)) for j in range(3)))%q).any() for i in range(3))
    print('C q',q,'energy misfit',e1,'flow misfit',bal(0),'must fail',bal(1),'total',int((rho(1).sum()-(X[0]**2+X[1]**2-X[0]*S(X[1],(0,1,2))).sum())%q))
f=r.integers(-9,9,8);n=np.indices((8,)*3);G=lambda t:(-1)**n[1]*f[(n[0]-t)%8]
print('D glider',all((S(G(t),(0,1,2))-G(t-1)==G(t+1)).all() for t in range(3)))
