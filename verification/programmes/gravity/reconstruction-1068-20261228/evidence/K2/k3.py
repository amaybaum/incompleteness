# Theorem 3b by another route: 3-d grid, implicit-surface curvature, y in any direction; + identity for rigidity proof
import numpy as np, sympy as sp
X=sp.symbols('x y z',real=True);x,y,z=X;r=sp.sqrt(x*x+y*y+z*z)
def setup(l,eps):
    F=r-1-eps*sp.legendre(l,z/r); g=[sp.diff(F,a) for a in X]; n=sp.sqrt(sum(a*a for a in g))
    H=sum(sp.diff(g[i]/n,X[i]) for i in range(3))
    return sp.lambdify(X,H,'numpy'),sp.lambdify(X,[a/n for a in g],'numpy')
cu,wu=np.polynomial.legendre.leggauss(60);ph=np.arange(120)*2*np.pi/120
U,P=np.meshgrid(cu,ph,indexing='ij');W=np.outer(wu,np.full(120,2*np.pi/120));S=np.sqrt(1-U*U)
d=np.array([S*np.cos(P),S*np.sin(P),U])
def I(l,eps,Y,pw=1):
    Hf,nf=setup(l,eps); rr=1+eps*np.polynomial.legendre.Legendre.basis(l)(U); q=rr*d
    n=np.array(nf(*q)); dS=rr**2/(n*d).sum(0); D=np.sqrt(((q-np.array(Y)[:,None,None])**2).sum(0))
    return (W*dS*Hf(*q)/D**pw).sum()/(8*np.pi)
for l in(1,2,3):
    for Y in((0,0,.5),(.3,0,.4)):
        e=1e-3;t=np.linalg.norm(Y);num=(I(l,e,Y)-I(l,-e,Y))/2/e
        print(l,Y,"num %.5f formula*P_l(dir) %.5f"%(num,l*(l-1)*t**l/(2*(2*l+1))*np.polynomial.legendre.Legendre.basis(l)(Y[2]/t)))
print("control 1/r^2 on the sphere, y=0 and .5:",I(2,0,(0,0,0),2),I(2,0,(0,0,.5),2))
# identity: div(u^2 D P)/u^2 = 2|T|^2/u^6, P=|Du|^2/u^4, T=u D2u-3Du Du+|Du|^2 delta, for harmonic u
u=2+x/3+sp.Rational(1,5)*(x*y-2*y*z)+sp.Rational(1,7)*(x*x-z*z)+(x**3-3*x*y*y)/11+(z**3-3*z*x*x)/13
assert sp.expand(sum(sp.diff(u,a,2) for a in X))==0
gu=[sp.diff(u,a) for a in X];n2=sum(a*a for a in gu);PP=n2/u**4
lhs=sum(sp.diff(u**2*sp.diff(PP,a),a) for a in X)/u**2
T2=sum((u*sp.diff(u,X[i],X[j])-3*gu[i]*gu[j]+(n2 if i==j else 0))**2 for i in range(3) for j in range(3))
for pt in((0,0,0),(sp.Rational(1,2),sp.Rational(1,3),sp.Rational(-1,4))):
    s=dict(zip(X,pt));print("identity residue",sp.nsimplify(sp.simplify((lhs-2*T2/u**6).subs(s))),"T2",sp.N(T2.subs(s),5))
