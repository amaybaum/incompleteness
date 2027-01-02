"""Rational two-sided certificates. Every square root used is rounded upwards."""
from fractions import Fraction as Q
from math import isqrt
from itertools import product

V=Q(7,10)
D=10**22


def upper(z):
    k=isqrt((z.numerator*D*D)//z.denominator)+1
    assert (k-1)**2*z.denominator<=z.numerator*D*D<k*k*z.denominator
    return Q(k,D)


def mixture(G):
    S=3*(1-G)
    K,J=max(0,S-1),max(0,2*S-3)
    B,F,E=S-2*K,K-J,J
    A,C=1-B-F-E,1-2*F-E
    assert min(A,C,B,F,E)>=0 and 2*A+C+B+2*F+E==3*G
    return A,C,B,F,E


def qubit(G,g):
    A,C,B,F,E=mixture(G)
    def contact(x):
        u,v,w=upper(2+0*x),upper(1+x*x),upper(2+x*x)
        # Achievable. Every active block uses a vector of length at most 1.
        a=A+B/u+F/v+E/w
        c=C+2*F*x/v+E*x/w
        # Upper bound on the support.
        score=2*A+x*C+B*u+2*F*v+E*w
        return a,c,score
    lo,hi=Q(1),Q(10**6)
    for _ in range(96):
        k=(lo+hi)/2
        a,c,_=contact(k)
        if c-(1-V)-g*a<0:
            lo=k
        else:
            hi=k
    x=lo
    a,c,H=contact(x)
    lower=max(0,(2*V/g+x-H)/(4/g+2*x))
    m=(2*a+c)/3
    if a<c:
        lam=max(0,min(1,((1-V)-(1-g)*m)/(c-m+g*(m-a))))
        a,c=m+lam*(a-m),m+lam*(c-m)
    possible=max(0,(V-g*a)/2,(1-c)/2)
    assert 0<=possible-lower<Q(1,10**14)
    return lower,possible


def bit(G,g):
    S=3*(1-G)
    E=S/2
    dual=max(0,(2*V/g+2-(4-S))/(4/g+4))
    p=min(1,2*((1-V)-(1-g)*(1-E/2))/(E*(1+g))) if E else 0
    assert 0<=p<=1
    a=1-E+E*(1-p)/2
    c=1-E+E*(1+p)/2
    possible=max(0,(V-g*a)/2,(1-c)/2)
    assert possible==dual
    return dual,possible


def interval(pair):
    a,b=pair
    k=10**10
    return str(int(a*k//1))+'..'+str(int(-((-b*k)//1)))


if __name__=='__main__':
    assert __debug__
    # Independent finite witness of the classical sign-vector support.
    for x in (1,Q(3,2),2,3):
        vectors=[]
        for f in product((-1,1),repeat=4):
            points=list(product((-1,1),repeat=2))
            weights=[(i,j,i*j) for i,j in points]
            vectors.append([abs(sum(s*w[k] for s,w in zip(f,weights)))/Q(4)
                            for k in range(3)])
        assert max(u+v+x*r for u,v,r in vectors)==max(x,(2+x)/2)
    print('G   gain   qubit interval in 1e-10   bit interval in 1e-10')
    for G in (Q(1,3),Q(2,5),Q(1,2),Q(3,5),Q(2,3),Q(4,5),Q(1)):
        for g in (Q(1),V):
            q,b=qubit(G,g),bit(G,g)
            print(G,g,interval(q),interval(b))
            if G==Q(1,3):
                for e,is_upper in zip(q,(False,True)):
                    r=2*((V-2*e)/g)**2+(1-2*e)**2
                    assert r<=1 if is_upper else r>=1
