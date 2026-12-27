import numpy as np, time
rng=np.random.default_rng(3)
# K1.46 attained: (|00>|e0>+|11>|e1>)/sqrt2
Z=np.diag([1.,-1]);X=np.array([[0,1],[1,0.]])
for D in(0,.3,.6,.8,1):
    s=(1-D*D)**.5; e0=np.array([1,0.]);e1=np.array([s,D]); psi=(np.kron(np.kron([1,0],[1,0]),e0)+np.kron(np.kron([0,1],[0,1]),e1))/2**.5
    r=np.outer(psi,psi); w,u=np.linalg.eigh(np.outer(e0,e0)-np.outer(e1,e1)); h=(u*np.sign(w+1e-15*(w==0)))@u.T
    Dh=abs(np.trace(r@np.kron(np.kron(Z,np.eye(2)),h))); T=np.array([[np.trace(r@np.kron(np.kron(a,b),np.eye(2))) for b in(Z,X)] for a in(Z,X)])
    S=2*np.linalg.norm(T); print("K1.46 D",D,"Zh %.4f S^2+4D^2 = %.5f"%(Dh,S*S+4*Dh*Dh))
# K1.44: random ball models: r_k^+ + r_k^- =(P-Q)z, w sum P+Q, maximise rho per k by sampling
m=-9
for _ in range(20000):
    P,Q=rng.random(2); w=(P+Q)*rng.random(); w2=P+Q-w; z=(P-Q)*rng.normal(.5,.5); z2=P-Q-z
    a,b=w*w-z*z,w2*w2-z2*z2
    if a>=0 and b>=0: m=max(m,min(a,b)**.5-(P*Q)**.5)
print("K1.44 max(rho-sqrt(PQ)):",m)
# K1.49: worst case bodies: K=hull of orbit closure under exp(-gt)R(wt); check disc ratio
for g in(.01,.05,.1):
    t=np.linspace(0,60,60001); 
    p=np.exp(-g*t)[:,None]*np.c_[np.cos(t),np.sin(t)]; p=np.r_[p,-p*0]
    u=np.linspace(0,2*np.pi,721); h=(p@np.c_[np.cos(u),np.sin(u)].T).max(0); print("K1.49 one-orbit hull: inner/outer %.4f >= q^2 = %.4f"%(h.min()/h.max(),np.exp(-2*np.pi*g)))
# bonus: two partners, only pairwise ball constraints |c|^2+|d|^2-(c.d)^2<=1 (|c|,|d|<=1)
def S(c0,c1): return np.linalg.norm(c0+c1)+np.linalg.norm(c0-c1)
def pen(v):
    c=v.reshape(4,2); f=max(max(np.linalg.norm(x) for x in c)-1,0)
    for i in(0,1):
        for j in(2,3): f=max(f,np.linalg.norm(c[i]+c[j])/2+np.linalg.norm(c[i]-c[j])/2-1)
    return f
def val(v):
    c=v.reshape(4,2); k=1+pen(v); return (S(c[0],c[1])**2+S(c[2],c[3])**2)/k**2   # scaling restores feasibility
best=0;t0=time.process_time()
while time.process_time()-t0<9:
    v=rng.normal(size=8); f=val(v); st=.5
    for _ in range(1500):
        n=v+st*rng.normal(size=8); g=val(n)
        if g>f: v,f=n,g; st*=1.1
        else: st*=.985
    if f>best: best,bv=f,v/(1+pen(v))
print("bonus: max S_AB^2+S_AE^2 under pairwise constraints %.5f"%best, bv.round(3).tolist())
