"""Rational controls. All asserted inequalities are exact; floats serve as display."""
from fractions import Fraction as F
import resource

def exp_bounds(x,n):
    x=F(x)
    assert 0 <= x < n+2
    term=value=F(1)
    for k in range(1,n+1):
        term*=x/k
        value+=term
    nextterm=term*x/(n+1)
    return value,value+nextterm/(1-x/(n+2))

def moment_checks():
    eps=F(3,50)
    upper=F(535,1000)
    lower=2*(1-2*eps)**2-1
    assert upper>eps and 4*eps*(1-eps)<(upper-eps)**2
    assert lower==F(343,625) and upper<lower and 10*F(3,500)==eps
    # 2(3+2sqrt2)/70 < 1/6
    assert 70-36>0 and (70-36)**2>24**2*2
    # Verify even the relaxed scalar implication u<=6t at t<=1/70
    cap=F(1,70)
    lower=2*(1-2*6*cap)**2-1
    assert lower==F(457,1225)
    assert lower>2*cap and (lower-2*cap)**2>8*cap
    assert F(7,18)>lower
    print('Relaxed propagation, minimum left at t<=1/70:',lower,
          'squared separation:',(lower-2*cap)**2-8*cap)
    # Pauli witness for nonpositive extension
    eps=F(1,20)
    assert 4*eps<(F(1,2)-eps)**2
    lam=F(9,10)
    assert (F(3,4)-lam**2)/(1+lam)**2==F(-6,361)
    assert (F(1,2)-2*lam+lam**2)/(1+lam)**2==F(-49,361)
    for p,n in [(F(69,70),321),(F(23,24),109)]:
        assert p**n < F(1,100) <= p**(n-1)
        print('Miss bound at N, p^N and p^(N-1):',n,float(p**n),float(p**(n-1)))
    assert F(3,2)*109==F(327,2) and 2*109==218

def delayed():
    d=1<<12
    shifts=d-1
    zeta=F(d-1,1<<64)
    Lsq=F(2*36**2,shifts)
    assert Lsq<F(4,5)**2
    assert 5<4*exp_bounds(F(4,5),3)[0]
    assert zeta<F(1,1<<52)
    assert exp_bounds(36,110)[1]<1<<52
    # exp(upper)>integer certifies upper bound on its log
    l2,l3=F(69315,100000),F(109862,100000)
    assert exp_bounds(l2,16)[0]>2 and exp_bounds(l3,18)[0]>3
    v=(32*l2+l3)/36
    classical=(1+v)/2
    rootupper=F(221,10000)
    assert F(2,d)<rootupper**2
    early=(1+rootupper+d*zeta)/2
    assert v<F(647,1000) and classical<F(824,1000) and early<F(512,1000)
    for score in (early,classical):
        assert score+F(2,100)<F(85,100)
    print('L squared, safe upper bounds on v, classical success, early success:',
          Lsq,float(v),float(classical),float(early))
    x=F(1,d)
    prob_one_label=x+x*x+x**3
    assert prob_one_label*shifts==1-x**3 and x**3==F(1,1<<36)
    print('Sampler exhaustion per slot:',x**3)
    # Strict conditional separation
    alpha=2*2500*(F(2250,2500)-F(85,100))**2
    assert alpha==F(25,2)==2*2500*(F(95,100)-F(2250,2500))**2
    error=1/exp_bounds(alpha,65)[0]
    assert error<F(373,10**8)
    print('Conditional-risk upper:',float(error))
    # An uncharged common fault of probability .01 would exceed that bound sharply.
    assert F(1,100)>error and F(1,100)+F(99,100)*F(1,2)<F(85,100)
    print('Bits for labels, setting words, and reserve coins:',128*2500,36*2500,2500)
assert __debug__
moment_checks()
delayed()
print('Passed')
print(resource.getrusage(resource.RUSAGE_SELF))
