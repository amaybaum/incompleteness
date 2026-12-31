import numpy as np
pi=np.pi
# photon shift from one naive Dirac fermion species /16 ; Z_{1nu}=4g^2/16 int c1^2 1/2[(dB)^2-(s1^2-sperp^2)(dA)^2], A=1/s2,B=s_nu/s2
def f(Ns,Nt,xi):
    ks=2*pi*(np.arange(Ns)+.5)/Ns; k1=ks[:,None,None];k2=ks[None,:,None];k3=ks[None,None,:]
    s=[np.sin(k) for k in(k1,k2,k3)];c=[np.cos(k) for k in(k1,k2,k3)]
    S2=sum(x*x for x in s);r=0
    for t in 2*pi*(np.arange(Nt)+.5)/Nt:
        st=xi*np.sin(t);ct=np.cos(t);D=S2+st*st
        def Z(sn,cn,perp): # derivative along nu
            dA=-2*sn*cn/D**2; dB=cn/D-2*sn*sn*cn/D**2
            return (c[0]**2*.5*(dB**2-(s[0]**2-perp)*dA**2)).mean()
        r+=Z(s[1],c[1],s[2]**2+st*st)-Z(st,ct,s[1]**2+s[2]**2)
    return 4*pi*.5*4/16*r*xi/Nt      # half * g^2=4pi alpha
print("xi=1",f(32,32,1.0))
for a in((28,48),(44,76),(60,104)): print(a,f(*a,a[1]/a[0]))
# sign scan of scalar kappa for 1<xi^2<3
import importlib.util,sys
def T(xi,N=24):
    Nt=int(round(N*xi));Nt+=Nt%2
    k=2*pi*(np.arange(N//2)+.5)/N;w=2*(1-np.cos(k));A=(w[:,None,None]+w[None,:,None]+w[None,None,:]).ravel()
    I=1/np.sqrt(A*(A+4*xi*xi));dI=-(A+2*xi*xi)*I**3
    Xs=(-A*dI/3).mean()*xi;Xt=(I+A*dI).mean()*xi
    # note zone avg over theta with W=A+2xi^2(1-cos): exact I(A)
    return -pi*(Xs*(1-3/xi**2)+Xt*(1+1/xi**2))
for x2 in(1,1.02,1.1,1.5,2,2.5,3,4,9,100): print(x2,T(x2**.5,120))
