import numpy as np, sympy as sp
def shells(ms,rs,k,g,s0=0.):
    # integrate y=(u,r^2 u',sig,p=r^2 sig') outward in x=1/r between shells; returns E, sigma at infinity, u at infinity
    def f(x,y): # d/dx, r=1/x
        u,q,s,p=y; r=1/x if x>0 else np.inf
        # d/dr: u'=q/r^2; q'=-k*r^2*(s'^2/2+u'^2/2k) ; s'=p/r^2 ; p'=-u' p ;  d/dx=-r^2 d/dr
        return np.array([-q, k*p*p/2+q*q/2, -p, q*p])
    y=np.array([0.,0.,s0,0.])
    for i,(m,r) in enumerate(zip(ms,rs)):
        e=m*np.exp(g*y[2])/(4*np.pi); y=y+np.array([0,-k*e,0,g*e])
        x0=1/r; x1=1/rs[i+1] if i+1<len(rs) else 0.; n=400; h=(x1-x0)/n; x=x0
        for _ in range(n):
            a=f(x,y);b=f(x,y+h/2*a);c=f(x,y+h/2*b);d=f(x,y+h*c);y=y+h/6*(a+2*b+2*c+d);x+=h
    return -4*np.pi*y[1]/k, y[2], y[0]
def E(ms,rs,k,g):
    lo=0.
    for _ in range(60): lo-=shells(ms,rs,k,g,lo)[1]
    e,s,u=shells(ms,rs,k,g,lo); assert abs(s)<1e-10; return e,np.exp(-u)
for k,g2 in((.2,0.),(.2,.1),(.2,.2),(.2,.6)):
    g=g2**.5; a,b=1.,3.
    for m in(.4,.1,.02):
        e12,N=E([m,m],[a,b],k,g);e1,_=E([m],[a],k,g);e2,_=E([m],[b],k,g)
        print('kappa',k,'g2',g2,'m',m,'int/(m^2/4pi b) %.5f'%((e12-e1-e2)/(m*m/(4*np.pi*b))),'self/(m^2/8pi a) %.5f'%((e1-m)/(m*m/(8*np.pi*a))),'predicted',k-g2,'inner rate %.4f'%N)
x=sp.symbols('x0:3'); R=lambda c:1/sp.sqrt(sum((x[i]-c[i])**2 for i in range(3)))
u=R((0,0,0))+2*R((3,0,1))+sp.Rational(1,3)*R((0,-4,1))+x[0]*x[1]/50+1
gu=[sp.diff(u,v) for v in x]; q=sum(a*a for a in gu); P=q/u**4
lhs=sum(sp.diff(u**2*sp.diff(P,v),v) for v in x)/u**2
T2=sum((u*sp.diff(u,x[i],x[j])-3*gu[i]*gu[j]+(q if i==j else 0))**2 for i in range(3) for j in range(3))
for pt in((1,2,2),(-1,sp.Rational(1,2),1)):
    s=dict(zip(x,pt)); print('identity residue',sp.N(lhs.subs(s)-2*T2.subs(s)/u.subs(s)**6,30),'size',sp.N(lhs.subs(s),8))
