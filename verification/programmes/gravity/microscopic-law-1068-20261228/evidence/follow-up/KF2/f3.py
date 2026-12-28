import numpy as np
from fractions import Fraction as Fr
from math import comb
def grid(lo,hi,n):
    x=np.linspace(np.log(lo),np.log(hi),n); w=np.full(n,x[1]-x[0]); w[0]/=2; w[-1]/=2
    e=np.exp(x); return e,w*e
def F(d,T,n,kind):
    kmax=0.6 if kind=='bend' else 1.
    k,wk=grid(1e-8*kmax,kmax,n); t,wt=grid(1e-7,np.pi,n)
    K1=k[:,None]; K2=k[None,:]; num=den=0
    for th,w in zip(t,wt):
        s=K1+K2; sh=4*K1*K2*np.sin(th/2)**2
        q=np.sqrt(np.maximum(s*s-sh,0)); Om=sh/(s+q)
        if kind=='bend':
            # q^3-k1^3-k2^3 = (q^3-s^3)+3k1k2 s ; q-s=-Om
            Om=Om+0.2*(3*K1*K2*s-Om*(q*q+q*s+s*s))
        if kind=='sum': Om=s+q
        m=wk[:,None]*wk[None,:]*(K1*K2)**(d-1)*np.sin(th)**(d-2)*w
        num+=(m/(1+(Om*T)**2)).sum(); den+=m.sum()
    return num/den
Ts=[1e2,1e3,1e4,1e5,1e6,1e7]
for d in (2,3):
  for kind in ('free','bend','sum'):
    for n in (90,140):
      f=np.array([F(d,T,n,kind) for T in Ts]); print(d,kind,n,np.round(np.diff(np.log10(f)),3),'F*T^((d-1)/2)=',f[-1]*Ts[-1]**((d-1)/2) if kind=='free' else '',flush=True)
def cums(w,N=8):
    Z=sum(w.values()); m=[Fr(sum(k**j*x for k,x in w.items()),Z) for j in range(N+1)]; c=[0]*(N+1)
    for r in range(1,N+1): c[r]=m[r]-sum(comb(r-1,j-1)*c[j]*m[r-j] for j in range(1,r))
    return [str(x) for x in c[1:]]
print(cums({-1:1,0:4,1:1})); print(cums(dict(zip(range(-3,4),(1,9,45,70,45,9,1)))))
