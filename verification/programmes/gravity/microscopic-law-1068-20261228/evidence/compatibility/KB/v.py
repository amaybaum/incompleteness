# vertex from the law itself: multilinear (nilpotent) algebra, eps_a^2=0
import numpy as np, itertools as it
from fractions import Fraction as Fr
def mul(p,q):
    r=np.zeros(8,complex)
    for i in range(8):
        for j in range(8):
            if i&j==0: r[i|j]+=p[i]*q[j]
    return r
def nexp(p):  # p[0]=0
    r=np.zeros(8,complex); r[0]=1; t=r.copy()
    for k in (1,2,3): t=mul(t,p)/k; r=r+t
    return r
def nlog(p):
    u=p/p[0]; u[0]=0; a=mul(u,u); return u-a/2+mul(a,u)/3
def nb(d): return [s*np.eye(d)[i] for i in range(d) for s in (1,-1)]
def angle(qs):  # coefficient e1e2e3 of x'+y at the origin
    d=len(qs[0]); z=np.zeros(8,complex); zb=z.copy()
    for m in nb(d):
        x=np.zeros(8,complex)
        for a in range(3): x[1<<a]=np.exp(1j*qs[a] @ m)
        z=z+nexp(1j*x); zb=zb+nexp(-1j*x)
    return ((nlog(z)-nlog(zb))/1j)[7]
def quartic(qs): # force of sum over links (x_m-x_n)^4/4
    d=len(qs[0]); s=0
    for m in nb(d): s+=6*np.prod([np.exp(1j*q @ m)-1 for q in qs])
    return s
C=lambda q:np.cos(q).mean()
def defect(law,Q,w,beta):
    V=np.array([law([Q[j] for j in range(4) if j!=i]) for i in range(4)])
    mo=sum(beta(Q[i])*V[i] for i in range(4)); en=sum(np.sin(w[i])*V[i] for i in range(4))
    return abs(mo)/sum(abs(beta(Q[i])*V[i]) for i in range(4)),abs(en)/max(1e-300,sum(abs(np.sin(w[i])*V[i]) for i in range(4))),mo,V
r=np.random.default_rng(5)
if __name__=='__main__':
  for d in (2,3):
    for sc in (3,.5,.05):
        o=[];f=[]
        for _ in range(40):
            a,c=r.uniform(-1,1,(2,d))*sc; b=a[-1]; c[-1]=-b; 
            q3=-a.copy();q3[-1]=b; q4=-c.copy(); q4[-1]=-b
            Q=[a,c,q3,q4]; w=[np.arccos(C(a)),np.arccos(C(c))]; w=w+[-w[0],-w[1]]
            g=lambda q:np.sin(q[-1])
            x=defect(angle,Q,w,g); y=defect(quartic,Q,w,g); o.append((x[0],x[1],y[0],y[1]))
            A,B=C(a),C(c); s=C(a+c);u=C(a+q3);v=C(a+q4)
            pr=-2*2*np.sin(b)*(A-B)*(1+s+v-u-2*A*B); f.append(abs(x[2]-pr)/max(abs(pr),1e-12))
        o=np.array(o); print('d',d,'scale',sc,'angle: momentum median %.2f, energy max %.0e | quartic control: momentum max %.0e energy max %.0e | closed form rel.err median %.0e'%(np.median(o[:,0]),o[:,1].max(),o[:,2].max(),o[:,3].max(),np.median(f)))
  # generic (non-mirror) exact example of B, with exact fractions, isotropic long-wave part
  k=[(Fr(1),Fr(1),Fr(0)),(Fr(1),Fr(0),Fr(1)),(Fr(-5,3),Fr(-1),Fr(-4,3)),(Fr(-1,3),Fr(0),Fr(1,3))]
  dot=lambda p,q:p[1]*q[1]+p[2]*q[2]
  def run(U): return [sum(k[a][c]*U(*[k[j] for j in range(4) if j!=a]) for a in range(4)) for c in range(3)]
  iso=lambda p,q,s:dot(p,q)*dot(s,s)+dot(p,s)*dot(q,q)+dot(q,s)*dot(p,p)
  sym=lambda p,q,s:sum(p[i]*q[i]*s[i]*(p[i]+q[i]+s[i]) for i in (1,2))
  print('B example, exact (energy, px, py): |grad|^2 lap:',*run(iso),' div(d_i phi^3):',*run(sym))
  # three-point identity, d=2..5, other components 0; al=cos a
  def V1(al,ga,b,d):
    r0=d-2; A=(al+b+r0)/d; B=(ga+b+r0)/d; u=(d-1+2*b*b-1)/Fr(d); sv=(2*(d-1)+2*al*ga)/Fr(d)
    return A-B*sv-A*u+2*A*B*B
  for d in (2,3,4,5):
    x,y,z,b=Fr(1,2),Fr(1,3),Fr(-1,5),Fr(2,7); f=lambda p,q:V1(p,q,b,d)
    print('d',d,'three-point difference',f(x,y)*f(y,z)*f(z,x)-f(y,x)*f(z,y)*f(x,z))
  # d=1: law is linear
  print('d=1 vertex',abs(angle([np.array([.3]),np.array([.7]),np.array([-1.1])])))
