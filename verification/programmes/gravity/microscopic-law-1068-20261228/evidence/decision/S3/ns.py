import numpy as np, sys
from math import comb
def nb(x): return sum(np.roll(x,s,a) for a in range(3) for s in (1,-1))
def step(X,m,q=0):
    x,y,e=X  # e in thirds, ints
    v3=nb(x)-3*y+sum((-1)**j*comb(m,j)*e[j-1] for j in range(1,m+1))
    xn=(v3+1)//3; en=3*xn-v3
    if q: xn=(xn+q//2)%q-q//2
    return xn,x,([en]+e[:-1] if m else [])
def inv(X,m):
    xn,x,e=X; en=e[0]; # v3=3xn-en = S(x)-3y - sum_{j<m} - (-1)^m e_m
    old=e[1:]
    z=nb(x)-(3*xn-en)+sum((-1)**j*comb(m,j)*old[j-1] for j in range(1,m))  # =3y+(-1)^m e_m
    y=(z+1)//3; em=-(-1)**m*(z-3*y)
    return x,y,old+[em]
rng=np.random.default_rng(1)
def heat(m,L,T):
    x=rng.integers(-5,6,(L,)*3);y=rng.integers(-5,6,(L,)*3);e=[rng.integers(-1,2,(L,)*3) for _ in range(m)]
    X0=(x,y,e);X=X0
    if m:
        for _ in range(5):X=step(X,m)
        for _ in range(5):X=inv(X,m)
        ok=all((a==b).all() for a,b in zip([X[0],X[1]]+X[2],[x,y]+e))
    else: ok=None
    X=X0
    for t in range(T): X=step(X,m)
    k=2*np.pi*np.fft.fftfreq(L);c=(np.cos(k)[:,None,None]+np.cos(k)[None,:,None]+np.cos(k)[None,None,:])/3
    w=np.arccos(np.clip(c,-1,1)); fx,fy=np.fft.fftn(x),np.fft.fftn(y)
    s=np.sin(w); g=s>1e-6; s=np.where(g,s,1)
    U=lambda n:np.sin(n*w)/s
    a=np.fft.fftn(X[0])-(U(T+1)*fx-U(T)*fy); b=np.fft.fftn(X[1])-(U(T)*fx-U(T-1)*fy)
    H=(abs(a)**2+abs(b)**2-2*c*(a*b.conj()).real)/L**3/T
    z=2-2*c; tot=H[g].mean()
    sel=g&(z<0.5); xs=np.log(z[sel]); 
    bins=np.linspace(xs.min(),xs.max()+1e-9,7); hx=[];hy=[]
    for i in range(6):
        t=(xs>=bins[i])&(xs<bins[i+1])
        if t.sum()>5: hx.append(xs[t].mean());hy.append(np.log(H[sel][t].mean()))
    print(f"m={m} L={L} inverse={ok} slope={np.polyfit(hx,hy,1)[0]:.3f} total={tot:.4f}",flush=True)
for L,T in ((24,150),(48,100)):
    for m in range(4): heat(m,L,T)
def wave(m,q,start):
    L=24;n=np.arange(L);k=2*np.pi/L;co=np.cos(k*n)[:,None,None]*np.ones((L,L,L));w=np.arccos((2+np.cos(k))/3)
    A=q/8
    x=np.rint(A*co).astype(int);y=np.rint(A*np.cos(w)*co).astype(int);e=[rng.integers(-1,2,(L,)*3) for _ in range(m)]
    if start=="even": x=(x+rng.integers(0,q,x.shape)+q//2)%q-q//2;y=(y+rng.integers(0,q,x.shape)+q//2)%q-q//2
    X=(x,y,e);pa=None
    for t in range(1,6*q*q):
        X=step(X,m,q)
        a=2*(X[0]*co).mean();b=2*(X[1]*co).mean()
        amp=np.sqrt(max(0,(a*a+b*b-2*np.cos(w)*a*b)))/np.sin(w)
        if amp<A/2: print(f"q={q} m={m} {start}: half gone at t={t}, rms={X[0].std():.1f}",flush=True);return
        if t>int(sys.argv[1]): print(f"q={q} m={m} {start}: still {amp/A:.2f} at {t}, rms={X[0].std():.1f}",flush=True);return
for q in (64,128,256): wave(0,q,"cold"); wave(1,q,"cold"); wave(2,q,"cold")
wave(2,256,"even")
