from core import *
import itertools,math
# --- octahedral broadcast: own backward construction. Fields live on one parity; build blank bg by running rule backward from cone data.
def broadcast(q,N,extra=None):
    L=2*N+4; g=(np.arange(L)+L//2)%L-L//2
    X=np.stack(np.meshgrid(g,g,g,indexing='ij')); r=abs(X).sum(0); nz=(X!=0).sum(0)
    x1,x2,x3=X; neg=(X<0).sum(0)
    A=np.zeros_like(r); 
    A[(nz==2)&(x1>0)&(x2>0)]=1; A[(nz==2)&(x1<0)&(x3>0)]=1; A[(nz==2)&(x2<0)&(x3<0)]=1
    A[nz==3]=(neg%2)[nz==3]
    # value on graph h: r<=N -> time r value 0 ; r=N+1 -> time N-1 value A ; beyond alternate, value 0
    h=np.where(r<=N,r,np.where((r-N)%2==1,N-1,N)); V=np.where(r==N+1,A,0).astype(int)
    def lower(h,V,sel):
        S=sum(np.roll(V,d,ax) for ax in range(3) for d in(1,-1)); nb=[np.roll(h,d,ax) for ax in range(3) for d in(1,-1)]
        assert all((n[sel]==h[sel]-1).all() for n in nb)
        V=np.where(sel,(R(S)-V)%q,V); return np.where(sel,h-2,h),V
    for k in range(N,0,-1): h,V=lower(h,V,h==k)
    # now heights 0 (even r) and -1 (odd r)
    h1,V1=h.copy(),V.copy(); h2,V2=lower(h,V,h==0)   # heights -2 (even), -1 (odd)
    b=np.where(h1==0,V1,0);a=np.where(h1==-1,V1,0)   # parity r+t even
    b+=np.where(h2==-1,V2,0); a+=np.where(h2==-2,V2,0)  # shifted by one tick
    return a,b,r
def outputs(a,b,r,q,N,A,B,flip=None):
    a,b=a.copy(),b.copy()
    if flip is not None: b[flip]=(b[flip]+1)%q
    b[0,0,0]=(b[0,0,0]+A)%q; a[0,0,0]=(a[0,0,0]-B)%q
    s=Sim(q,a,b,0); o1=np.full(r.shape,-1);o2=o1.copy()
    for t in range(0,N+2):
        s.to(t); o1[r==t]=s.b[r==t]; o2[r==t-1]=s.b[r==t-1]
    return o1,o2
for q in (2,8):
    for N in (8,16):
        a,b,r=broadcast(q,N); m=r<=N
        for A,B in itertools.product((0,1),repeat=2):
            o1,o2=outputs(a,b,r,q,N,A,B); assert (o1[m]==A).all() and (o2[m]==B).all()
print('broadcast ok')
rng=np.random.default_rng(1)
N=16
for q in (2,8):
    a,b,r=broadcast(q,N)
    # fragility: random single-cell flip: fraction of sites that still get bit A right (A difference)
    fr=[];ray=[]
    for k in range(12):
        fl=tuple(rng.integers(-6,7,3)); 
        if fl==(0,0,0): continue
        x0,_=outputs(a,b,r,q,N,0,0,fl);x1,_=outputs(a,b,r,q,N,1,0,fl)
        m=(r<=N)&(r>0); fr.append((x0[m]!=x1[m]).mean())
    print(q,'one flip: fraction of sites whose slot still depends on the message',np.round(sorted(fr),2))
    for p in (1e-3,1e-2):
        a2,b2=a.copy(),b.copy()
        for z in(a2,b2): mm=rng.random(z.shape)<p; z[mm]=(z[mm]+1)%q
        x0,_=outputs(a2,b2,r,q,N,0,0);x1,_=outputs(a2,b2,r,q,N,1,0); m=(r==N); print('   density',p,'outer shell still message dependent',round(float((x0[m]!=x1[m]).mean()),3))
# generic (random) background: how often does the same readout slot depend on the message?
a=rng.integers(0,2,(36,)*3);b=rng.integers(0,2,(36,)*3)
g=(np.arange(36)+18)%36-18; r=sum(np.meshgrid(abs(g),abs(g),abs(g),indexing='ij'))
x0,_=outputs(a,b,r,2,16,0,0);x1,_=outputs(a,b,r,2,16,1,0)
print('random background, dependence by radius',[round(float((x0[r==k]!=x1[r==k]).mean()),2) for k in(1,2,4,8,16)])
