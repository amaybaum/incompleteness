import numpy as np
rng=np.random.default_rng(2)
def f(a,i): return np.roll(a,-1,i)-a
def b(a,i): return a-np.roll(a,1,i)
def curl(D,w): return np.stack([D(w[(i+2)%3],(i+1)%3)-D(w[(i+1)%3],(i+2)%3) for i in range(3)])
def div(D,w): return sum(D(w[i],i) for i in range(3))
def cen(x,q): return (x+(q-1)//2)%q-(q-1)//2
def lap(a): return sum(f(b(a,i),i) for i in range(3))
def grad(D,c): return np.stack([D(c,i) for i in range(3)])
# 1. selected rule mod q, random start: whole-number field = centred residue of a curl
N,q=6,7; a=pow(3,-1,q)
w0,w1=(rng.integers(0,q,(3,N,N,N)) for _ in range(2)); v0=(w0+grad(b,rng.integers(0,q,(N,)*3)))%q; v1=(w1+grad(b,rng.integers(0,q,(N,)*3)))%q
fl=[];err=0
for t in range(8):
    w0,w1=w1,(a*(lap(w1.transpose(1,2,3,0)).transpose(3,0,1,2)+6*w1)-w0)%q
    v0,v1=v1,(a*(lap(v1.transpose(1,2,3,0)).transpose(3,0,1,2)+6*v1)-v0)%q
    E=cen(-(curl(b,w1)-curl(b,w0)),q); E2=cen(-(curl(b,v1)-curl(b,v0)),q); err+=(E!=E2).any()
    d=div(b,E); err+=(d%q).any(); c=slice(1,4)
    F=sum((E[i].take(3,i)-E[i].take(0,i))[c,c].sum() for i in range(3)); err+=F!=d[c,c,c].sum(); fl.append(int(F//q))
print("1 selected rule: errors",err,"; cube charge in units of q:",fl)
# 2. isolated pair, contact w reads w only through curl mod q: w'' = - curl_f round(al*cen(curl_b w))
def pair(N,q,s):
    r=np.zeros((N,)*3); r[1,1,1]=q; r[1+s,1,1]=-q
    k=2*np.pi*np.fft.fftfreq(N); L=sum(np.meshgrid(*[2*np.cos(k)-2]*3,indexing='ij')); L[0,0,0]=1
    inv=lambda x:np.real(np.fft.ifftn(np.where(L==1,0,np.fft.fftn(x)/L)))
    S=grad(f,inv(r)); S[0,1:1+s,1,1]-=q
    S-=S.mean(axis=(1,2,3),keepdims=True)
    return np.rint(curl(f,np.stack([-inv(S[i]) for i in range(3)]))).astype(np.int64)%q
N,s=12,5; q=100001; al=0.2
for frac in (0,0.3,0.5,0.8):
  for hold in (1,3):
    w1=pair(N,q,s); w0=w1.copy(); hist=[]
    for t in range(41):
        E=cen(curl(b,w1),q); r=div(b,E)//q; hist.append(sorted((tuple(map(int,x)),int(r[tuple(x)])) for x in np.argwhere(r)))
        w2=(2*w1-w0-curl(f,np.rint(al*cen(curl(b,w1),q)).astype(np.int64)))%q
        if 5<=t<5+hold: w2[1,1,1,1]=(w2[1,1,1,1]+round(frac*q))%q   # push by neighbouring matter; reads nothing of w
        w0,w1=w1,w2
    seen=[]
    for h in hist:
        if not seen or seen[-1]!=h: seen.append(h)
    print("push",frac,"ticks",hold,"changes",len(seen)-1,"end",hist[-1][:6],len(hist[-1]),"total",sum(x[1] for x in hist[-1]))
