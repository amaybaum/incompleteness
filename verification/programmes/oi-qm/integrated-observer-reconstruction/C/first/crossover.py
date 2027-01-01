"""Exact controls for the zero-side-TV crossover, using pairs a+b sqrt(2)."""
from fractions import Fraction as F
from itertools import product
from check import classify, pairs

def q(a,b=0):
    return F(a),F(b)

def add(*terms):
    return tuple(map(sum, zip(*terms)))

def mul(*terms):
    a,b = q(1)
    for c,d in terms:
        a,b = a*c+2*b*d, a*d+b*c
    return a,b

def neg(z):
    return mul(q(-1),z)

def inv(z):
    a,b = z
    return a/(a*a-2*b*b),-b/(a*a-2*b*b)

def div(x,y):
    return mul(x,inv(y))

def nonneg(z):
    a,b=z
    if b==0:
        return a>=0
    if b>0:
        return a>=0 or 2*b*b>=a*a
    return a>=0 and a*a>=2*b*b

zero,one,half = q(0),q(1),q(F(1,2))
rho = q(-1,1)
star = q(F(1,2),F(-1,4))
A = add(one,mul(rho,rho))
assert add(mul(q(2),rho),mul(rho,rho))==one
assert div(mul(rho,rho),A)==star

def check(e,low):
    t = div(e,add(one,neg(e))) if low else mul(div(e,add(half,neg(e))),div(e,add(half,neg(e))))
    r = rho if low else div(e,add(half,neg(e)))
    z1 = add(t,r,r,mul(r,r))
    z3 = add(one,mul(t,r),mul(t,r),mul(t,r,r))
    assert nonneg(add(z1,neg(z3)))
    if low:
        assert z1==z3==add(one,t)
        part = div(add(one,t,neg(mul(A,t))),mul(A,add(one,neg(t))))
    else:
        part = one
    assert nonneg(part) and nonneg(add(one,neg(part)))
    if low and e!=star:
        assert part!=one
    if e==star:
        assert part==one
    # For each setting, assign each actual pair of local tables a Q(sqrt 2) mass.
    for x,y in pairs:
        rows = []
        for a,b in product(pairs,repeat=2):
            single,u,v = classify(a,b)
            loss = a[x]^b[y]^(x*y)
            raw = mul(t if loss else one,r if x^u else one,r if y^v else one)
            prob = mul(part if single else add(one,neg(part)),half,div(raw,z1 if single else z3))
            assert nonneg(prob)
            rows.append((a,b,loss,prob))
        assert add(*(p for a,b,l,p in rows))==one
        assert add(*(p for a,b,l,p in rows if l))==e
        for j in (0,1):
            for ab in pairs:
                assert add(*(row[3] for row in rows if row[j]==ab))==q(F(1,4))
        for r0,r1 in pairs:
            hit = r0^r1==x*y
            assert add(*(p for a,b,l,p in rows if a[x]==r0 and b[y]==r1)) == mul(half,add(one,neg(e)) if hit else e)
    return part

if __name__=='__main__':
    small = [q(F(i,100)) for i in range(15)] + [star]
    big = [star]+[q(F(i,100)) for i in range(15,26)]
    for e in small:
        check(e,True)
    for e in big:
        check(e,False)
    print('zero-side-TV crossover: exact Q(sqrt(2)),',len(small),'low and',len(big),'high cases including both formulas at equality')
