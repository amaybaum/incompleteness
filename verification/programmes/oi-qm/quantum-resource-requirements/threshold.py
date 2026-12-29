"""Numerical controls for the asymptotic one-block Walsh information problem.
Standard library only. Decimal outputs are checks, not interval certificates."""
from math import cosh, erf, exp, log, log2, pi, sqrt, tanh

def bisect(f, l, h):
    fl=f(l)
    assert fl*f(h) <= 0
    for _ in range(90):
        m=(l+h)/2
        if f(m)*fl>0:
            l=m
        else:
            h=m
    return (l+h)/2

def phi(z):
    return exp(-z*z/2)/sqrt(2*pi)

def cdf(z):
    return 0.5+0.5*erf(z/sqrt(2))

def gap(a):
    def f(z):
        return 2*log(z)+a*a/2-log(cosh(a*z))
    piv=bisect(lambda z: 2/z-a*tanh(a*z),.001,100)
    l=bisect(f,1e-8,piv)
    h=bisect(f,piv,100)
    slope=phi(l-a)-phi(l+a)-phi(h-a)+phi(h+a)
    mass=cdf(h-a)-cdf(l-a)+cdf(h+a)-cdf(l+a)
    goal=2*(cdf(h)-cdf(l)-h*phi(h)+l*phi(l))
    return slope,l,h,mass,goal,goal-mass

a=bisect(lambda a:gap(a)[0],1,2)
g,l,h,p,q,delta=gap(a)
print('stationary a, slope, lower, upper, maximum shifted mass, ideal, TV')
print(*(round(i,11) for i in (a,g,l,h,p,q,delta)))
assert abs(g)<1e-10 and .13<delta<.30
for i in range(10001):
    u=i/1000
    assert cdf(h-u)-cdf(l-u)+cdf(h+u)-cdf(l+u)<=p+1e-12
print('mean TV budget, lower bits per sign (asymptotic)')
for e in (0.,.05,.1,.15,.2):
    print(e, max(0.,delta-e)/(2*log(2)))
