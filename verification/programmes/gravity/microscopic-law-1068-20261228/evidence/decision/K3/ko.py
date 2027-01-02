import numpy as np
from math import comb
rng=np.random.default_rng(77)
S=lambda x: np.roll(x,1,0)+np.roll(x,-1,0)+np.roll(x,1,1)+np.roll(x,-1,1)+np.roll(x,1,2)+np.roll(x,-1,2)
C=lambda x,q: x if not q else (x+q//2)%q-q//2
def fwd(now,old,reg,m,q):            # reg[j]: carry of j+1 ticks ago, in thirds
    t=S(now)-3*old
    for j in range(m): t=t+(-1)**(j+1)*comb(m,j+1)*reg[j]
    new=np.floor_divide(t+1,3); r=3*new-t
    return C(new,q),now,([r]+reg)[:m], r
def back(new,now,reg,m,q):
    r=reg[0]; t=S(now)-3*new+r       # t = v3 shifted: 3new-r = S-3old+sum
    for j in range(m-1): t=t+(-1)**(j+1)*comb(m,j+1)*reg[j+1]
    # t = 3 old - (-1)^m reg_m   (mod 3q)
    old=np.floor_divide(t+1,3); last=(3*old-t)*(-1)**m
    return now,C(old,q),reg[1:]+[last]
for m in (1,2,3):
  for q in (0,64):
    a=rng.integers(-30,30,(8,8,8));b=rng.integers(-30,30,(8,8,8));R=[rng.integers(-1,2,(8,8,8)) for _ in range(m)]
    s=(a,b,R);
    for _ in range(20): n=fwd(*s,m,q)[:3]; p=back(*n,m,q); assert all((np.array(u)==np.array(v)).all() for u,v in zip(p,s)); s=n
print('exact inverse ok, m=1,2,3, integers and q=64')
L,T=24,700
k=2*np.pi*np.arange(L)/L;c=np.cos(k);cc=(c[:,None,None]+c[None,:,None]+c[None,None,:L//2+1])/3;w=np.arccos(np.clip(cc,-1,1));z=2-2*cc
for m in range(4):
    s=(rng.integers(-6,7,(L,)*3),rng.integers(-6,7,(L,)*3),[0*rng.integers(-1,2,(L,)*3) for _ in range(m)]);acc=0;ph=1;W=0;hist=[np.zeros((L,)*3)]*m;tot=0
    for t in range(T):
        *s,r=fwd(*s,m,0); hist=[r/3]+hist; kick=sum((-1)**j*comb(m,j)*hist[j] for j in range(m+1)); hist=hist[:m]; tot+=(kick**2).mean()
        h=(1-np.cos(2*np.pi*(t+.5)/T))**2/4;W+=h*h;acc=acc+h*ph*np.fft.rfftn(kick);ph=ph*np.exp(1j*w)
    P=abs(acc)**2/W/L**3; g=(z>1e-9)&(z<.7);u=np.round(z[g],6);v=P[g];Z=np.unique(u);p=np.array([v[u==q_].mean() for q_ in Z]);n=np.array([(u==q_).sum() for q_ in Z])
    X=np.log(Z);wt=np.sqrt(n);sl=np.polyfit(X,np.log(p)+0.577/n/1.0*0.5,1,w=wt)[0]
    print(f'm={m} total heat {tot/T:.4f} slope {sl:.2f} P/z^m at shells {np.round((p/Z**m)[:5],3)}')
x=np.arange(L)
for q in (64,):
  for m in (0,1,2):
    A=q/8;f=2*np.pi/L;w0=np.arccos((2+np.cos(f))/3);sh=np.cos(f*x)[:,None,None]*np.ones((L,)*3)
    s=(np.rint(A*sh).astype(int),np.rint(A*np.cos(w0)*sh).astype(int),[np.zeros((L,)*3,int)]*m);dead=0
    for t in range(1,1201):
        *s,_=fwd(*s,m,q);a=2*(s[0]*sh).mean();b=2*(s[1]*sh).mean();am=np.sqrt(max(0,a*a+b*b-2*np.cos(w0)*a*b))/np.sin(w0)
        if am<A/2: dead=t;break
    print(f'q={q} m={m}', f'half gone at {dead}' if dead else f'alive at 1200, {am/A:.2f}','rms',round(float(s[0].std()),1))
