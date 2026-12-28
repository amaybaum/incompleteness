# Constant of E3, exact fractions, every root rounded upward. Worst case M=D+1=17 and largest delta:
# all normalised terms have the form coeff*M^i*delta^j with i<=5j, coefficients rising with rho/M, n/M,
# and rho/M, n/M fall with M; so the value at M=17, delta=1/(C^2 M^5) bounds all D>=16 and smaller delta.
from fractions import Fraction as F
from math import isqrt
S=10**40
def up(x): return F(-(-x.numerator*S//x.denominator),S)      # round up
def rt(x):                                                    # square root, rounded up
    x=up(x); return F(isqrt(x.numerator*S*S//x.denominator)+1,S)
def theta(e,n):
    assert n*e<1; return up(n*e/(1-n*e))                      # (1-e)^-n - 1 <= ne/(1-ne)
def hidden(e,d,q):                                            # bound for N-length of hidden part of h(a x b)
    n,rho2,rho,ka,phi,z,sT3,sH3=q
    e1=e/(1-e); th=theta(e,n); r12=up(rho2/(1-ka)); r1=rt(r12); et=r1
    for _ in range(6):                                        # first et = r1 (always true), then improved
        E1=th*rho2+2*ka*r1*et+phi*(r12+rho2)+4*z
        E2=rho2*(e1+th)+(phi+ka)*rho*r1+2*z
        W=(1+rho*sH3)*et                                      # length of the hidden part of the turned state
        E3=phi*(1+phi)*r12+2*z+ka*r1*W+ka*et*r1*(1+phi)*(1+rho*sT3)+rho*sT3*r12+rho*sH3*et*et
        et=min(et,rt((E1+3*(E2+E3))/2))
    return et,r1
def leak(M,d,pr=False):
    e=d*d/16                                                  # eps <= delta(4 eps)^2/16 for a round cell
    n=F(M+1); rho2=F(M*(M+1),2); rho=rt(rho2)
    h0=up(d+e); h1=up(h0/(1-h0)); eS=up(h0+h1); sH=up(2*d+h1); sT=up(4*(2*d+24*e+3*h1))
    sT3=up((1+sT)**3-1); sT4=up((1+sT)**4-1); sH3=up((1+sH)**3-1)
    ka=up((theta(3*eS,n)+rho*sT3+rho*sH3+rho2*sT3*sH3)/2); t4=theta(4*eS,n)
    phi=up(t4+2*(1+t4)*rho*sT4+rho2*sT4**2)
    z=up(rho2*(2*phi+theta(e,n)+2*(2*d)))
    q=(n,rho2,rho,ka,phi,z,sT3,sH3); e1=up(e/(1-e))
    et,r1=hidden(e1,d,q)
    if pr: print("  sigma_T/delta",float(sT/d),"sigma_H/delta",float(sH/d),"kappa/(M delta)",float(ka/(M*d)),"phi/(M delta)",float(phi/(M*d)))
    return up((2*rho*et+4*ka*rho*r1+2*phi*rho*r1+4*z+2*rho2*(e1+theta(e,n)))/4)
def ok(C,M):                                                  # is leak <= C M^(5/2) sqrt(delta) at delta=1/(C^2M^5)?
    return leak(M,F(1,C*C*M**5))<=1
C=next(c for c in range(1,200) if ok(c,17))
print("smallest whole C at D=16:",C); leak(17,F(1,C*C*17**5),True)
print("control, C-1 fails:",not ok(C-1,17))
print("same C for larger D:",[ok(C,M) for M in(18,20,30,50,100,400,2000)])
def ratio(M,d): return float(leak(M,d))/(M**2.5*float(d)**.5)
print("ratio falls with smaller delta:",[round(ratio(17,F(1,C*C*17**5*k)),3) for k in(1,10,1000,10**6)])
print("delta below which the bound says something:",float(F(1,C*C*17**5)))
# m=2 threshold: 10 delta(eps)+12 eps<2, delta(eps)=2 sqrt(eps)+eps, s=sqrt(eps): 22 s^2+20 s=2 at s=1/11
s=F(1,11); print("m=2:",22*s*s+20*s==2,"eps <",s*s,float(s*s))
