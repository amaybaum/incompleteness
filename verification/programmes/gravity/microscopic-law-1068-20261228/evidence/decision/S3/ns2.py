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
rng=np.random.default_rng(2)
def run(m,L,T):
    x=rng.integers(-5,6,(L,)*3);y=rng.integers(-5,6,(L,)*3);X=(x,y,[rng.integers(-1,2,(L,)*3) for _ in range(m)])
    k=2*np.pi*np.fft.fftfreq(L);kz=k[:L//2+1]
    c=(np.cos(k)[:,None,None]+np.cos(k)[None,:,None]+np.cos(kz)[None,None,:])/3;w=np.arccos(np.clip(c,-1,1))
    A=np.zeros(c.shape,complex);W=0;rot=np.exp(-1j*w);ph=np.ones(c.shape,complex)
    for t in range(T):
        Y=step(X,m);eta=(3*Y[0]-nb(X[0])+3*X[1])/3
        h=np.sin(np.pi*(t+.5)/T)**2;W+=h*h;A+=h*ph*np.fft.rfftn(eta);ph*=rot;X=Y
    P=abs(A)**2/W/L**3;z=2-2*c;g=(z>1e-9)&(z<0.5);xs=np.log(z[g]);pw=P[g];b=np.linspace(xs.min(),xs.max()+1e-9,7);hx=[];hy=[]
    for i in range(6):
        t=(xs>=b[i])&(xs<b[i+1])
        if t.sum()>5:hx.append(np.log(np.exp(xs[t]).mean()));hy.append(np.log(pw[t].mean()))
    print(f"m={m} L={L} T={T} slope={np.polyfit(hx,hy,1)[0]:.3f} mean power={P.mean():.4f} longest-wave power={np.exp(hy[0]):.2e}",flush=True)
for L,T in ((16,500),(32,500)):
    for m in range(4):run(m,L,T)
