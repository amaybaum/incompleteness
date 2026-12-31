"""Direct filter and finite slope checks for SELECT.md."""
from fractions import Fraction as F
from itertools import product
from math import sqrt

def apply(a,b,v):
    m,z,w2 = v
    assert m>=0 and z*z+w2<=m*m
    r,s,t = a*m+b*z, b*m+a*z, (a*a-b*b)*w2
    assert r>=0 and s*s+t<=r*r
    return (r,s,t)

def filters():
    trials=0
    for i,j,k in product(range(1,10),range(10),range(-6,7)):
        a=F(1,2)
        b=a*F(i,9)
        c=a*F(j,9)
        d=max(F(0), c-(a-b))
        z=F(k,6)
        v=(F(1),z,1-z*z)
        first=apply(a,b,v)
        wanted=apply(c,d,v)
        if a==b:
            out=apply(c/a,F(0),first)
        else:
            den=a*a-b*b
            alpha=(c*a-d*b)/den
            beta=(a*d-b*c)/den
            assert abs(beta)<=alpha and alpha+abs(beta)<=1
            out=apply(alpha,beta,first)
        assert out==wanted and out[0]<=first[0]
        if c<=a-b:
            assert out==apply(c,F(0),v)
        trials+=1
    print("Actual post-filter inverses and thinnings",trials)

def slopes():
    pairs=[(F(3,5),F(4,5)),(F(20,101),F(99,101))]
    for (x,y),p0,sl in zip(pairs,[F(3,4),F(5,9)],[F(30),F(160,3)]):
        assert x*x+y*y==1
        assert p0==x/(2*(x+y-1)) and sl==2*(2+4*x+2*y)/(x+y-1)
    for i in range(21):
        g=F(i,20)
        for j in range(1,21):
            p=F(j,20)
            d=max(0,p+g-1)
            for x,y in pairs:
                assert (p-x*d)**2>=y*y*(p*p-d*d)
    print("Finite leakage caps and support lines",2*21*20)

def threshold(a,l,p):
    # Rational allocation. Inputs are in arbitrary common units.
    c=list(map(F,l))
    if p<=sum(c): return [u*p/sum(c) if sum(c) else F(0) for u in c]
    remaining=p
    active={i for i,u in enumerate(l) if u}
    while active:
        t=F(remaining,sum(l[i] for i in active))
        saturated={i for i in active if t*l[i]>=a[i]}
        if not saturated:
            for i in active: c[i]=t*l[i]
            remaining=0
            break
        for i in saturated:
            c[i]=F(a[i])
            remaining-=c[i]
        active-=saturated
    for i,u in enumerate(l):
        if not u:
            c[i]=min(remaining,a[i])
            remaining-=c[i]
    assert not remaining and sum(c)==p
    return c

def val(c,l):
    return sum(sqrt(u*u-max(0,u-v)**2) for u,v in zip(c,l))

def optimize():
    count=0
    for a in ((3,2,3),(2,5,1),(4,4,4)):
        cases=list(product(*(range(x+1) for x in a)))
        for l in cases:
            opt={p:val(threshold(a,l,p),l) for p in range(sum(a)+1)}
            for c in cases:
                assert val(c,l)<=opt[sum(c)]+1e-12
                count+=1
    print("Integer competitors against continuous allocation", count)
    for p in (F(1,2),F(3,4),F(1)):
        k=max(0,1-F(1,2)/p)
        print("g=1/2, p",p,"return",format((1+sqrt(1-k*k))/2,".9f"))

if __name__=="__main__":
    filters()
    slopes()
    optimize()
