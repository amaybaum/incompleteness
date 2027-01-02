import numpy as np
n=200001;s=np.linspace(0,2*np.pi,n);Lg=1e6
# u rises, v falls ; periodic parts keep the tilt varying
u=np.rint(Lg*(s+.4*np.sin(s))/(2*np.pi));v=np.rint(-Lg*(s-.3*np.cos(s))/(2*np.pi))
N=.01*Lg*(1.2+np.sin(s));M=.01*Lg*(1.2+np.cos(2*s))
H=200
def der(f):
    d=np.empty(n);p=np.concatenate([f[-1-H:-1]-(f[-1]-f[0]),f,f[1:H+1]+(f[-1]-f[0])]);return (p[2*H:]-p[:-2*H])/(2*H*(s[1]-s[0]))
def push(u,v,A,normal=True):
    a=der(u);b=-der(v)           # link counts; metric ds^2 = du(-dv), normal (sqrt(a/b),sqrt(b/a))
    if normal: du=A*np.sqrt(a/b);dv=A*np.sqrt(b/a)
    else:                         # same surface displacement, but rank u-v kept: du=dv
        m=2*A*np.sqrt(a*b)/(a+b);du=dv=m
    return np.rint(u+du),np.rint(v+dv)
for nm in(True,False):
    P=push(*push(u,v,N,nm),M,nm);Q=push(*push(u,v,M,nm),N,nm)
    # label displacement along the slice, in label units
    a=der(P[0]);b=-der(P[1]);d=((P[0]-Q[0])-(P[1]-Q[1]))/(a+b)   # tangential part
    off=(P[0]-Q[0])*b+(P[1]-Q[1])*a;off=off/(a+b)
    a0=der(u);b0=-der(v);q=a0*b0
    f=(M*np.gradient(N,s)-N*np.gradient(M,s))/q
    print("normal labels" if nm else "rank labels","max shift formula",abs(f).max()*Lg/6.28,"cells; measured",abs(d).max()*Lg/6.28,"; diff +",abs(d-f).max()/abs(f).max(),"diff -",abs(d+f).max()/abs(f).max(),"off-slice cells",abs(off).max())
