#!/usr/bin/env python3
"""Independent finite checks of SEED. Uses exact rationals and integer moments."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import factorial
from time import process_time
start=process_time()

def exp_partial(q,r=12):
    return sum(q**k/factorial(k) for k in range(r+1))

def certify():
    d=2**20
    s=1024
    P=2**20
    zeta=Q(d-1,2**s)
    lam=695
    value=Q(49,50)*lam
    l2=Q(69314,10**5)
    u2=Q(69315,10**5)
    # Positive Taylor expansion and geometric remainder after order 12.
    assert exp_partial(l2)+l2**13/factorial(13)/(1-l2/14)<2<exp_partial(u2)
    # c is increasing. exp c(.96)=5 exp(-.48). The other exponential
    # is < exp(695-1004 ln 2). Rational upper bounds using reciprocals.
    assert Q(2*lam**2,d-1)<Q(24,25)**2
    assert zeta<Q(1,2**1004)
    assert 1004*l2>lam
    cap=5/exp_partial(Q(12,25))+1/exp_partial(1004*l2-lam)
    penalty=Q(126,100)
    assert cap<exp_partial(penalty)
    info=(value-penalty)/u2
    finite=(value-value**2/(2*P)-penalty)/u2
    assert info>finite>980
    # log2(3+zeta*d^2)<1.59. h2(.01)<.081.
    assert 3+zeta*d*d<3+Q(1,1024)
    assert (3+Q(1,1024))**100<2**159
    assert (100**100)**10 < 2**81*(99**99)**10
    remainder=info-Q(159,100)-Q(81,1000)-Q(2048,100)
    assert remainder>957
    low=Q(13810,10**7)
    high=Q(13811,10**7)
    assert low**2<Q(2,d)<(high-zeta*d)**2 and high>zeta*d
    for label,q in (("information",info),("finite bridge",finite),("conditional remainder",remainder)):
        print("strict bits lower bound floored to millionths",label,int(q*10**6))
    print("early score upper expression strictly inside",low,high)

def tiny():
    # Different field presentation. alpha satisfies alpha^4=alpha^3+1.
    powers=[1]
    for _ in range(15):
        nxt=powers[-1]*2
        powers.append(nxt^(25 if nxt&16 else 0))
    assert powers[-1]==1 and len(set(powers[:-1]))==15 and 0 not in powers
    logs={x:j for j,x in enumerate(powers[:-1])}
    def times(a,b):
        return powers[(logs[a]+logs[b])%15] if a and b else 0
    # Independently check field laws used in this small presentation.
    for a,b,c in product(range(16),repeat=3):
        assert times(a,b^c)==times(a,b)^times(a,c)
        assert times(times(a,b),c)==times(a,times(b,c))
        assert times(a,b)==times(b,a) and times(a,1)==a
    xs=[]
    for a,b in product(range(16),repeat=2):
        x=0
        for j in range(8):
            # Functional is the most significant bit.
            x |= (b>>3)<<j
            b=times(b,a)
        xs.append(x)
    ys=list(range(256))
    def character(z,v): return (-1)**((z&v).bit_count())
    diffs={v:sum(character(z,v) for z in xs)-sum(character(z,v) for z in ys)
           for v in range(256) if v.bit_count()%2==0}
    delta=max(abs(w) for w in diffs.values())
    assert delta<=7*16 and diffs[0]==0 and len(diffs)==128
    print("d=8 field size 16, distinct table count",len(set(xs)),"maximum even bias",Q(delta,256))
    # Direct integer instantiation. m=3, lambda=1, P=4, weights 50(12+sum).
    choices=[[(1<<i | 1<<j,t) for i,j in combinations(range(8),2) if i^j==k
              for t in (1,-1)] for k in (1,2,4)]
    atom_count=50*(12+3)
    largest_diff=largest_reference=0
    arrays=[]
    for strategy in product(*choices):
        w=[50*(12+sum(t*character(z,v) for v,t in strategy)) for z in ys]
        arrays.append(w)
        ref=sum(t**4 for t in w)
        actual=sum(w[z]**4 for z in xs)
        assert abs(actual-ref)<=atom_count**4*delta
        largest_diff=max(largest_diff,abs(actual-ref))
        largest_reference=max(largest_reference,ref)
    # Choose a nontrivial two-message protocol. Sender plays the better
    # strategy per input, so the selection varies across labels.
    a,b=arrays[0],arrays[-1]
    assert any(a[z]>b[z] for z in xs) and any(a[z]<b[z] for z in xs)
    achieved=[max(a[z],b[z]) for z in xs]
    u=sum(achieved)//len(xs)
    assert u>600
    lhs=len(xs)*u**4
    rhs=len(arrays[:2])*(largest_reference+atom_count**4*delta)
    assert lhs<=sum(t**4 for t in achieved)<=rhs
    print("moments checked",len(arrays),"largest difference",largest_diff,"transfer ceiling",atom_count**4*delta)
    print("two-message bridge for u",u,"left",lhs,"right",rhs)

if __name__=="__main__":
    assert __debug__
    certify()
    tiny()
    print("CPU seconds after imports",process_time()-start)
