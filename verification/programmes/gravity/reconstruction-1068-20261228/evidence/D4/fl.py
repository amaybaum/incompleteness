from sympy import *
m,q,e=symbols('m q e',positive=True); r=symbols('r',positive=True)
# G=1, N^2=1-2m/r+q^2/r^2 ; energy m, potential q/r from the electric field itself
rp=m+sqrt(m**2-q**2); kap=diff(1-2*m/r+q**2/r**2,r).subs(r,rp)/2; A=4*pi*rp**2; Phi=q/rp
print("dE/dm - K kappa dA/dm, K=1/8pi:",simplify(1-kap*diff(A,m)/(8*pi)))
print("dE/dq:0 = K kappa dA/dq + Phi:",simplify(kap*diff(A,q)/(8*pi)+Phi))
# boundary term of int N sqrt(g) R under radial+angular change: g = dl^2(1+2e u)+ r^2(1+2 e v)
l=symbols('l'); u,v,rr,N=[Function(k)(l) for k in ('u','v','rr','N')]
a2=(1+2*e*u); b2=rr**2*(1+2*e*v); a_=sqrt(a2); b_=sqrt(b2)
# R for a^2 dl^2 + b^2 dOmega: 2/b^2 - 2 b_s^2/b^2 - 4 b_ss/b, d_s = d_l/a
ds=lambda f: diff(f,l)/a_
RR=2/b_**2-2*ds(b_)**2/b_**2-4*ds(ds(b_))/b_
L=N*a_*b_**2*RR
dL=diff(L,e).subs(e,0).doit()
# boundary one-form theta: dL = E.(u,v) + d theta/dl
th=0
for f in (u,v):
    f1,f2=diff(f,l),diff(f,l,2); dL=expand(dL)
    c1,c2=dL.coeff(f1),dL.coeff(f2); th+=c1*f+c2*f1-diff(c2,l)*f
k=symbols('kappa')
print("theta at N=0 (outer minus inner; per 4pi):",simplify(th.doit().subs(diff(N,l),k).subs(N,0)),"; compare d(rr^2)=2 rr^2 v")
