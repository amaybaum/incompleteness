import numpy as np, math, itertools
from collections import defaultdict
def plain2(m):
    r=np.arange(m); a,b,c,d=np.meshgrid(r,r,r,r,indexing='ij')
    A1=(a+b).ravel();A2=(c+d).ravel();P1=(a-b).ravel();P2=(c-d).ravel()
    q=A1-A2; E=A1+A2                       # q=2Q
    o=np.lexsort((q,P2,P1,E)); key=(E*(4*m)+P1+m)*(4*m)+P2+m; k=key[o]; q=q[o]
    st=np.r_[0,np.flatnonzero(np.diff(k))+1,len(k)]
    tot=0.;jen=0.
    ix=np.arange(len(k)); s=np.searchsorted(st,ix,side='right')-1
    rev=st[s]+st[s+1]-1-ix
    tot=((q+q[rev])**2).sum()/(2*(q**2).sum())
    n=np.diff(st); mean=np.add.reduceat(q,st[:-1])/n
    jen=2*(n*mean**2).sum()/(q**2).sum()
    return tot,jen
print("d=2 plain alphabet: m, exact minimum of eta over all tables, Jensen lower bound")
for m in [2,3,4,6,8,12,16,24,32]:
    print(m,*["%.4f"%x for x in plain2(m)])
rng=np.random.default_rng(1); N=2_000_000
n=rng.uniform(-1,1,(4,N)); p1=abs(n[0]-n[1]);p2=abs(n[2]-n[3]); e=abs(n.sum(0))/2
mu=np.minimum(abs(p1-p2)/2,e); print("d=2 limit m->inf: 6<mu^2> = %.4f +- %.4f"%(6*(mu**2).mean(),6*(mu**2).std()/N**.5))
# weighted Jensen bound, any d, via convolution: for each P: h_P(A)
def jensen(vals,w,d):
    w=w/w.sum(); N=vals.max(); off=2*N
    h=defaultdict(lambda:np.zeros(4*N+1))
    for x,wx in zip(vals,w):
        for y,wy in zip(vals,w): h[x-y][x+y+off]+=wx*wy
    A=np.arange(-2*N,2*N+1.)
    num=0.
    ps=[p for p in h if p>=0]; mult={p:(1 if p==0 else 2) for p in ps}
    var=2*(w*vals**2).sum()*(1-1/d)*d
    for P in itertools.combinations_with_replacement(ps,d):
        perm=math.factorial(d)
        for p in set(P): perm//=math.factorial(P.count(p))
        wt=perm*np.prod([mult[p] for p in P])
        f=[h[p] for p in P]
        if d==2: den=np.convolve(f[0],f[1])
        else: den=np.convolve(np.convolve(f[0],f[1]),f[2])
        E=np.arange(len(den))-d*2*N
        for i in range(d):
            g=[f[j]*(A if j==i else 1) for j in range(d)]
            t=np.convolve(g[0],g[1]); t=t if d==2 else np.convolve(t,g[2])
            ok=den>1e-300; q=t[ok]-E[ok]/d*den[ok]
            num+=wt*(q*q/den[ok]).sum()
    return 2*num/var
print("Jensen lower bound, plain (values -N..N) d=2 | d=3")
for N in [1,2,4,7]: 
    v=np.arange(-N,N+1); print(2*N+1,"%.4f | %.4f"%(jensen(v,np.ones(len(v)),2),jensen(v,np.ones(len(v)),3)))
print("control: bell weights, N=6s: s, d=2, d=3")
for s in [0.5,1,1.5,2]:
    N=int(6*s)+1; v=np.arange(-N,N+1); w=np.exp(-v**2/(2*s*s)); print(s,"%.2e"%jensen(v,w,2), "%.2e"%jensen(v,w,3) if s<=1 else "-")
print("--- arithmetic")
lp=1.616e-35;hc=1.9733e-16  # GeV m
ly=9.4607e15
L=450e6*ly; k1=1000/hc*lp; ticks1=3**.5*L/lp
nu1=1/(ticks1*k1**2/2); print("k(1 TeV)/cell %.2e ticks %.2e nu needed at a=l_p %.2e"%(k1,ticks1,nu1))
for name,lam,dist in [("light 500 nm, 450 Mly",5e-7,450e6),("light 500 nm, 10 Gly",5e-7,1e10),("grav wave 100 Hz, 450 Mly",3e6,450e6),("CMB 2 mm, 14 Gly",2e-3,1.4e10)]:
    k=2*math.pi*lp/lam; print(name,"k=%.1e, loss exponent/nu at a=l_p: %.1e"%(k,3**.5*dist*ly/lp*k*k/2))
def gasbits(a):
    nu=nu1/a; s=(0.037/nu)**.5; K=1/nu; return math.log2(s),math.log2(K),math.log2(s*K*(2*math.pi)**.5)
a=1.
for it in range(30):
    b=gasbits(a); sig=b[2]*math.log(2); a2=(6*sig)**.5
    if it==0: print("a=1: bits s,labels,total per number",["%.1f"%x for x in b],"per cell %.0f"%(6*b[2]))
    a=a2
print("self-consistent with area law, sigma=ln(states per number): a=%.1f l_p, sigma=%.1f, bits %.1f per number, %.0f per cell; eps=2sqrt(sigma)=%.1f l_p"%(a,sig,b[2],6*b[2],2*sig**.5))
print("LIV coefficient 0.1333*sigma=%.1f, over 1e-3 bound: %.0f; sigma allowed <= %.4f"%(.13333*sig,.13333*sig/1e-3,1e-3/.13333))
print("E3 on one cubic cell: bits <= 6a^2/4/ln2: a=1: %.1f, a=2.45: %.1f, needed 820: a>=%.1f"%(1.5/math.log(2),9/math.log(2),(820*math.log(2)/1.5)**.5))
# sigma=1 mode: width and loss
s=math.e/(2*math.pi*math.e)**.5; print("sigma=1 nat, bell shape: s=%.2f, nu~0.037/s^2=%.3f, needed %.1e"%(s,.037/s/s,nu1/6**.5))
