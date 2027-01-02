import numpy as np
from math import gamma,pi
rng=np.random.default_rng(3)
def stab(a,n):
    U=rng.uniform(-np.pi/2,np.pi/2,n);W=rng.exponential(size=n)
    return np.sin(a*U)/np.cos(U)**(1/a)*(np.cos((1-a)*U)/W)**((1-a)/a)
for a in [2,1.9,1.7,1.6,1.5,1.4,4/3,1.2,1.1,1.05]:
    r=[]
    for _ in range(4):
        n=2_000_000;q,p=abs(stab(a,n)),abs(stab(a,n)); ex=2/pi*gamma(1-1/a)
        mx,mn=np.maximum(q,p),np.minimum(q,p)
        f=((q+p)**a+abs(q-p)**a)**(1/a)
        r.append(((f-2**(1/a)*mx).mean()+2**(1/a)*(2*ex-mn.mean()))/ex)
    print('alpha',round(a,3),'S',np.mean(r),'+-',np.std(r)/2)
# Dvoretzky for the simplex, plane: inner/outer of hull of N gaussian points
from math import log,sqrt
for N in [10,100,10**4,10**6]:
    g=rng.normal(size=(N,2)); th=np.linspace(0,2*pi,720,endpoint=False); h=np.array([ (g @ np.array([np.cos(t),np.sin(t)])).max() for t in th[::4 if N>1e5 else 1]])
    print('simplex N',N,'outer/inner support',h.max()/h.min(),'share of states beyond 0.9 h',np.mean(np.linalg.norm(g,axis=1)>.9*h.min()))
for N in [3,10,100,10**4]:
    g=rng.normal(size=(N,2)); h=np.array([abs(g @ np.array([np.cos(t),np.sin(t)])).mean() for t in np.linspace(0,pi,360)])
    print('cube N',N,h.max()/h.min())
# lossy contacts
for name,m in [('any body m=3',3),('m=6',6)]:
    M=np.eye(m)
    for t in range(1,61):
        A=np.eye(m)*.9+rng.normal(size=(m,m))*.15; A/=max(1,np.linalg.norm(A,2)); M=A@M; M/=np.linalg.norm(M,2)
        if t in(5,20,60): print(name,t,'second/first width',np.linalg.svd(M)[1][1])
