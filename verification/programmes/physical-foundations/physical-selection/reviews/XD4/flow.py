"""One-loop pull of speeds. Fermions psi_a (speed c_a) and one neutral scalar (speed b), coupling g phi psibar psi.
l = ln(high energy / low energy). Coefficients per unit l, each found in two ways: momentum shells and position space."""
import numpy as np
P=np.pi
u,wt=np.polynomial.legendre.leggauss(400); th=P/2*u; W=P/2*wt/np.cos(th)**2; X=np.tan(th)      # integral over the real line
I=lambda f:float((W*f(X)).sum())
def fermion_p(c,b):   # time and space part of the fermion's self-energy, momentum space
    d=lambda x:(x*x+c*c)*(x*x+b*b)**2
    return I(lambda x:2*x*x/d(x))/(4*P**3), I(lambda x:2*b*b/3/d(x))/(4*P**3)
def fermion_x(c,b):   # the same from products of propagators in position space
    d=lambda y:(c*c*y*y+1)**2*(b*b*y*y+1); n=4*P/(16*P**4*c*b)
    return n*I(lambda y:2*c*c*y*y/d(y)), n*I(lambda y:2/3/d(y))
def fermion(c,b): return 1/(4*P**2*b*(b+c)**2), (c+2*b)/(12*P**2*b*c*(b+c)**2)     # closed form
def boson_x(c):       # time and space part of the scalar's self-energy from one four-component fermion
    n=4*P*2*4/(16*P**4); d=lambda y:(c*c*y*y+1)**3
    return n*I(lambda y:y*y/d(y)), n*I(lambda y:1/3/d(y))
def rhs(v,frozen=False):
    """v = c_1..c_n, b, g_1^2..g_n^2"""
    n=(len(v)-1)//2; c,b,g=v[:n],v[n],v[n+1:]
    dc=g*(b-c)/(6*P**2*b*(b+c)**2); db=(g*(c*c-b*b)/(8*P**2*c**3*b)).sum()
    A=g/(4*P**2*b*(b+c)**2); V=g/(4*P**2*b*c*(b+c)); Z=(g/(8*P**2*c**3)).sum()
    return np.concatenate([dc,[db],0*g if frozen else -2*g*(A+V+Z)])
def flow(v,l,h=.05,frozen=False):
    v=np.array(v,float); n=max(1,int(np.ceil(l/h))); h=l/n
    for _ in range(n):
        a=rhs(v,frozen); q=rhs(v+h/2*a,frozen); r=rhs(v+h/2*q,frozen); s=rhs(v+h*r,frozen); v=v+h/6*(a+2*q+2*r+s)
    return v
def sunset(c1,c2):    # quartic scalars, two loops, field 1 with D1 D2^2: d(c1^2)/dl = h^2/2 * value
    n=.5*4*P/((4*P*P)**3*c1*c2**2); d=lambda y:(c1*c1*y*y+1)*(c2*c2*y*y+1)**2
    return n*(I(lambda y:1/3/d(y))-c1*c1*I(lambda y:y*y/d(y)))
if __name__=='__main__':
    for c,b in ((1,1),(.5,.8),(1.7,.6)): print('c,b',c,b,'momentum',fermion_p(c,b),'position',fermion_x(c,b),'closed',fermion(c,b))
    for c in (1,.6): print('boson',c,boson_x(c),'closed',(1/(4*P**2*c**3),1/(4*P**2*c)))
    e=1e-4; J=np.array([(rhs(np.array([1,1,1,1.,1])+e*d)-rhs(np.array([1,1,1,1.,1])-e*d))[:3]/(2*e) for d in np.eye(5)[:3]]).T
    print('rates at equal speeds x 24 pi^2/g^2:',np.sort(np.linalg.eigvals(J).real)*24*P**2)
    L10=np.log(10)
    for g in (1.,4*P):
        for D in (19,28): v=flow([1,.5,.8,g,g],D*L10); f=flow([1,.5,.8,g,g],D*L10,frozen=True); print('g2',round(g,2),'decades',D,'running: speeds',v[:3].round(4),'g2',v[3:].round(3),'| frozen: gap',(f[0]-f[1]).round(5))
    for g in (.1,1.,4*P,24*P**2): print('frozen g2',round(g,2),'exponent',round(g/24/P**2,5),'decades for 1e-20:',round(20*24*P**2/g,1))
    # quartic scalars N=2: V = lam/24 (f1^2+f2^2)^2, coupling h = lam/3
    lam=1.; d=1e-3; r=-(sunset(1+d,1-d)*(lam/3)**2/2/(2*(1+d))-sunset(1-d,1+d)*(lam/3)**2/2/(2*(1-d)))/(2*d)
    print('quartic rate',r,'expected 2/3 (lam/48pi^2)^2 =',2/3*(lam/48/P**2)**2)
