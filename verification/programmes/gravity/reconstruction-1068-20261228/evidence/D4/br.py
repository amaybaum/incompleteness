# fields depend on x only; metric block g11,g12,g22,g33; check bracket coefficient
from sympy import *
import random
x=symbols('x'); lam,a,al=symbols('lam a al')
n=['g11','g12','g22','g33']; G=[Function(k)(x) for k in n]
g=Matrix([[G[0],G[1],0],[G[1],G[2],0],[0,0,G[3]]])
P=[Function('p'+k)(x) for k in ('11','12','22','33')]
p=Matrix([[P[0],P[1],0],[P[1],P[2],0],[0,0,P[3]]])
M,N=Function('M')(x),Function('N')(x)
gi=g.inv(); D=lambda f,i: diff(f,x) if i==0 else Integer(0)
Gam=[[[sum(gi[k,l]*(D(g[l,i],j)+D(g[l,j],i)-D(g[i,j],l)) for l in range(3))/2 for j in range(3)] for i in range(3)] for k in range(3)]
Ric=lambda i,j: sum(D(Gam[k][i][j],k)-D(Gam[k][i][k],j)+sum(Gam[k][k][l]*Gam[l][i][j]-Gam[k][j][l]*Gam[l][i][k] for l in range(3)) for k in range(3))
R=sum(gi[i,j]*Ric(i,j) for i in range(3) for j in range(3))
det=(G[0]*G[2]-G[1]**2)*G[3]; sg=sqrt(det)
def val(e,seed):   # substitute random polynomials of degree 6 and evaluate at x=0 with rationals
    rnd=random.Random(seed); sub={}
    for f,b in zip(G+P+[M,N],[2,Rational(1,3),1,3]+[0]*6):
        sub[f]=b+sum(Rational(rnd.randint(-5,5),7)*x**k for k in range(0 if b==0 else 1,7))
    return sub
def euler(L,f):  # order<=2
    f1,f2=diff(f,x),diff(f,x,2)
    return L.diff(f)-diff(L.diff(f1),x)+diff(L.diff(f2),x,2)
def test(lamv,alv,seed):
    s=val(None,seed)
    ff=R+alv*R**2
    def E(W):
        L=W*sg*ff; return [euler(L,f) for f in G]
    if alv!=0:
        # sum rule: higher derivatives appear only via R; use formula orders<=2 in g still valid
        pass
    trp=sum(g[i,j]*p[i,j] for i in range(3) for j in range(3))
    pl=g*p*g
    kin=2*(pl-lamv*trp*g)/sg    # dh/dpi (a=1)
    w=[kin[0,0],kin[0,1],kin[1,1],kin[2,2]]  # delta g for each function (g12 Euler already has factor 2)
    EM,EN=E(M),E(N)
    B=sum(w[i]*(N*EM[i]-M*EN[i]) for i in range(4))  # up to overall sign
    # claimed: B = c * zeta_x * Dpi^x + total derivative ; compare Euler derivative in N at fixed M
    Dp=sum(D(p[i,0],i) for i in range(3))+sum(Gam[0][i][j]*p[i,j] for i in range(3) for j in range(3))
    zeta=N*diff(M,x)-M*diff(N,x)
    C=zeta*Dp
    eB=euler(B,N); eC=euler(C,N)
    pt=lambda e: e.subs(s).doit().subs(x,0)
    return [N_(pt(e)) for e in (eB,eC)]
N_=lambda e: Float(re(e.evalf(30)),20)
for lamv,alv in ((Rational(1,2),0),(1,0),(Rational(1,2),1)):
    r=[test(lamv,alv,sd) for sd in (1,2,3)]
    print("lam",lamv,"alpha",alv,"ratio bracket/(zeta.Dpi):",[str((b/c).evalf(10)) for b,c in r],flush=True)
