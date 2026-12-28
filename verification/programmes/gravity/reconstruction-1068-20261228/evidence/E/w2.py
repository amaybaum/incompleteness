import numpy as np, sympy as sp
k,l=sp.symbols('k l',positive=True)
u=sp.symbols('u')
def ser(D): # 1-cos w = D(k); w^2 series
    # w^2 = 2D + D^2/3 + 4D^3/45 ... (acos^2)
    w2=2*D+D**2/3+sp.Rational(4,45)*D**3+D**4/35
    return sp.series(sp.series(D,k,0,10).removeO()*0+w2,k,0,8).removeO()
for name,n in (("axis",(1,0,0)),("face",(1,1,0)),("body",(1,1,1))):
    N=sp.sqrt(sum(x*x for x in n)); D=l/3*sum(1-sp.cos(k*x/N) for x in n)
    s=sp.expand(ser(D)); c2=s.coeff(k,2);B=sp.factor(-s.coeff(k,4)/c2);C=sp.factor(s.coeff(k,6)/c2)
    print(name,"c^2",c2,"B",B,"C6",C,"at l=1: B,C6,C6/B^2",B.subs(l,1),C.subs(l,1),(C/B**2).subs(l,1) if B.subs(l,1)!=0 else None,"front h",max(n)/N)
rng=np.random.default_rng(1); K=np.linspace(-np.pi,np.pi,4001); worst=[9,9,-9];cnt=0;viol=0;pos=0
for t in range(20000):
    R=rng.integers(1,6); p=rng.normal(size=R)*rng.random(R)
    if t%2: p=abs(p)
    r=np.arange(1,R+1); D=(p[:,None]*(1-np.cos(np.outer(r,K)))).sum(0)
    if D.min()<-1e-12 or p@r**2<=1e-9: continue
    p=p*(2/D.max()*rng.uniform(.3,1)); D=(p[:,None]*(1-np.cos(np.outer(r,K)))).sum(0); T=1-D
    dT=(p[:,None]*r[:,None]*np.sin(np.outer(r,K))).sum(0); m=1-T**2>1e-6
    M2=p@r**2;M4=p@r**4;h=R
    worst[0]=min(worst[0],h-np.sqrt((dT[m]**2/(1-T[m]**2)).max())); b=(M4/M2-M2)
    worst[1]=min(worst[1],h**4/M2-M2-b)
    if (p>=0).all(): pos+=1; worst[2]=max(worst[2],b-(h*h-M2))
    elif b>h*h-M2+1e-9: viol+=1
    cnt+=1
print("stable laws",cnt,"positive",pos,"min(h-|group|)",worst[0],"min slack general B bound",worst[1],"max excess positive-law bound",worst[2],"signed laws breaking the positive-law bound",viol)
# two-component walk: coin angle th, massless th=0 -> linear; else |group|<1
for th in (0,.3):
    q=np.linspace(-3.14,3.14,2001); w=np.arccos(np.cos(th)*np.cos(q)); print("walk",th,"max group",abs(np.gradient(w,q)[2:-2]).max())
