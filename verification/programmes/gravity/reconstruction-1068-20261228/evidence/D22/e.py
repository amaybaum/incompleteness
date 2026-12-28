import numpy as np, itertools
from math import gcd
r=np.random.default_rng(5);q=65536
def seq(a,s,rand=False):
    K=300;f=[0]*(2*K+1);top=max(max(a),s);w=2*top
    f=list(map(int,r.integers(0,q,2*K+1)))
    if rand:return np.array(f),K
    for k in range(w,2*K+1): # centre c=k-top
        c=k-top
        if s==top:f[k]=(sum(f[c+x]+f[c-x] for x in a)-f[c-s])%q
        else:
            o=list(a);o.remove(top);f[k]=(f[c+s]+f[c-s]-f[c-top]-sum(f[c+x]+f[c-x] for x in o))%q
    return np.array(f),K
def field(js,t,n):
    x=0
    for (a,s,(f,K)) in js:x=x+f[a[0]*n[0]+a[1]*n[1]+a[2]*n[2]-s*t+K]
    return x%q
n=np.indices((9,)*3)-4
def ok(X,q,n):
    e=np.eye(len(n),dtype=int).reshape((len(n),len(n))+(1,)*(len(n)))
    return not((sum(X(0,n+e[i])+X(0,n-e[i]) for i in range(len(n)))-X(1,n)-X(-1,n))%q).any()
A=[(3,4,0),(0,3,4),(4,0,3),(5,0,0)]
for rand in(0,1):
    J=[(a,3,seq(a,3,rand)) for a in A];print('planes speed 3/5, random f' if rand else 'planes speed 3/5',ok(lambda t,n:field(J,t,n),q,n))
J=[((3,4,0),20,seq((3,4,0),20))];print('speed 4',ok(lambda t,n:field(J,t,n),q,n))
f=r.integers(0,q,400);print('(b,b,s)',ok(lambda t,n:np.where(n[1]%2,-1,1)*f[2*n[0]+2*n[1]+3*n[2]-3*t+200],q,n))
m=np.indices((9,9));p2=np.array([pow(2,k,7) for k in range(12)]);print('d=2 q=7',ok(lambda t,n:p2[n[0]+1]*[5,1,3][t+1]*f[n[0]+n[1]+t+50],7,m))
q=3
for R in(1,2):
    N=R+4;g=np.indices((q,)*(2*N)).reshape(2*N,-1) if N<7 else None
    if R==2: g=r.integers(0,q,(2*N,1)) if 0 else g
    p,y=g[:N],g[N:];S=lambda x:np.array([x[i-1]+x[i+1] for i in range(1,len(x)-1)])
    # rho at tick of p with next y, before b=Sp-y ; next tick
    b=S(p)-y[1:-1];c=S(y)-p[1:-1];i=slice(2,2+R);j=slice(1,1+R)
    E0=(p[i]**2-y[i]*b[j]).sum(0);E1=(y[i]**2-c[j]*p[i]).sum(0)
    print('overlap',R,abs(np.exp(2j*np.pi*(E1-E0)/q).mean()),q**(-2*R))
