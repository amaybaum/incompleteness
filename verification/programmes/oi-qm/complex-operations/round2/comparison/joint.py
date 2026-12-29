"""Three-cell resource control. Python 3.10+ standard library, exact arithmetic."""
from fractions import Fraction as F
from itertools import product
from math import gcd


def require(test):
    if not test:
        raise AssertionError("joint resource check failed")


def dot(r, s):
    return sum(x*y for x,y in zip(r,s,strict=True))


def act(g,s):
    return tuple(dot(row,s) for row in g)


def mul(g,h):
    return tuple(act(tuple(zip(*h)),row) for row in g)


def run():
    a,b=F(3,5),F(4,5)
    A=((0,1,0),(-1,0,0),(0,0,1))
    B=((b*b,-a,-a*b),(a,0,b),(-a*b,-b,a*a))
    C=mul(B,B)
    for M in (B,C,mul(C,B)):
        require(all((25*x).denominator==1 for row in M for x in row))
    H=mul(C,mul(A,A))
    s=(0,0,1)
    r,t=1,0
    for n in range(33):
        D=8*25**n
        require(s==(F(-2*r*t,25**n),0,F(r*r-t*t,25**n)))
        # Encode north in the first cell, use H, then two controlled bit flips.
        # Unnormalised amplitudes r and -t have common denominator 5**n.
        vec=[r,0,0,0,-t,0,0,0]
        for mask in (2,1):
            vec=[vec[i^mask] if (i&4) else vec[i] for i in range(8)]
        require(vec==[r,0,0,0,0,0,0,-t])
        counts=[]
        for signs in product((-1,1),repeat=3):
            amp=sum(v*product_sign(i,signs) for i,v in enumerate(vec))
            counts.append(amp**2)
            parity=signs[0]*signs[1]*signs[2]
            require(F(amp**2,D)==(1+parity*s[0])/8)
            require(gcd(amp**2,D)==1)
        require(sum(counts)==D)
        for q in (2,3,4,5,6,10,20,50):
            minimum=next((m for m in range(2*n+5) if pow(q,m,D)==0),None)
            if q==10:
                require(minimum==max(3,2*n))
            if q==4:
                require(minimum==(2 if n==0 else None))
        if n in (0,1,2,3,8):
            print("N =",n,"denominator =",D,"counts per outcome =",sorted(set(counts)))
        s=act(H,s)
        r,t=3*r-4*t,4*r+3*t
    print("All 264 joint probabilities checked through N = 32.")


def product_sign(i,signs):
    value=1
    for bit,x in zip((4,2,1),signs,strict=True):
        if i&bit:
            value*=x
    return value


if __name__=="__main__":
    run()


def trace_checks():
    # Compare plane rotations with the trace recurrence.
    examples=0
    for h in range(2, 101):
        for u in range(1, h):
            for v in range(1, h):
                if u*u+v*v != h*h or gcd(u,v)!=1:
                    continue
                examples+=1
                c=F(2*u*u,h*h)-1
                s=F(2*u*v,h*h)
                x,y=1,0
                previous,current=2,2*c
                for n in range(1,17):
                    x,y=c*x-s*y,s*x+c*y
                    require(2*x==current and current.denominator==h**(2*n))
                    previous,current=current,2*c*current-previous
    print("Primitive ordered positive tilts with h <= 100:",examples,"powers each: 16")


if __name__=="__main__":
    trace_checks()
