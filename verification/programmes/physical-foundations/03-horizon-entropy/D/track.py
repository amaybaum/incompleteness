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
# 2. isolated pair, contact w reads w only through curl mod q: w'' = - curl_f round(al*cen(curl_b w))
def pair(N,q,s):
    r=np.zeros((N,)*3); r[1,1,1]=q; r[1+s,1,1]=-q
    k=2*np.pi*np.fft.fftfreq(N); L=sum(np.meshgrid(*[2*np.cos(k)-2]*3,indexing='ij')); L[0,0,0]=1
    inv=lambda x:np.real(np.fft.ifftn(np.where(L==1,0,np.fft.fftn(x)/L)))
    S=grad(f,inv(r)); S[0,1:1+s,1,1]-=q
    S-=S.mean(axis=(1,2,3),keepdims=True)
    return np.rint(curl(f,np.stack([-inv(S[i]) for i in range(3)]))).astype(np.int64)%q
N,s=12,5; q=100001
for al,frac in ((0.2,0.5),(0.2,0.45),(0.1,0.5),(0.2,0.6)):
    w1=pair(N,q,s); w0=w1.copy(); seq=[]
    for t in range(301):
        E=cen(curl(b,w1),q); r=div(b,E)//q; seq.append(sorted((tuple(map(int,x)),int(r[tuple(x)])) for x in np.argwhere(r)))
        w2=(2*w1-w0-curl(f,np.rint(al*cen(curl(b,w1),q)).astype(np.int64)))%q
        if t==5: w2[1,1,1,1]=(w2[1,1,1,1]+round(frac*q))%q
        w0,w1=w1,w2
    ch=[t for t in range(1,301) if seq[t]!=seq[t-1]]
    print(al,frac,"changes",len(ch),"first/last",ch[:1],ch[-1:],"ticks with exactly 2 charges",sum(len(x)==2 for x in seq),"max number",max(map(len,seq)),"plus-places when 2:",sorted({[p for p,c in x if c>0][0] for x in seq if len(x)==2}),"end",seq[-1])
