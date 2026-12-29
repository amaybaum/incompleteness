"""Independent rational certificates for A plus my boundary control.

No imports from the packet. Reported decimals are truncated by integer division.
"""
from fractions import Fraction as F
from math import comb, factorial, prod
from itertools import product
from time import process_time

started = process_time()
def trunc(x, digits=10):
    assert x >= 0
    u = x * 10**digits
    v = u.numerator // u.denominator
    return str(v // 10**digits) + '.' + str(v % 10**digits).zfill(digits)

def positive_exp(x, n=24):
    # Positive Taylor partial sum and first omitted term times geometric majorant.
    x = F(x)
    assert 0 < x < n+2
    term = total = F(1)
    for k in range(1, n+1):
        term *= x/k
        total += term
    return total, total + term*x/(n+1)/(1-x/(n+2))

def exp_minus(x):
    lo, hi = positive_exp(x)
    return 1/hi, 1/lo

def scalar():
    # Bernstein coefficients of a lower polynomial for
    # (ln 2) [(7/8) Phi(r) - exp(-2)(exp(2r)-1)] / r.
    a = F(94, 1000)
    assert positive_exp(F(694,1000))[0] > 2
    assert a*positive_exp(2)[0] > F(694,1000)
    n = 63
    coeffs = [F(7, 8*(2*k+1)*(2*k+2)) for k in range(n+1)]
    for k in range(12):
        coeffs[k] -= a*F(2**(k+1), factorial(k+1))
    coeffs[12] -= a*F(2**13, factorial(13))*F(14,12)
    beta = [sum(coeffs[i]*F(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]
    assert min(beta)>F(1,400)
    print('Bernstein degree', n, 'minimum at', beta.index(min(beta)), 'lower', trunc(min(beta)))

def cosine_bounds():
    blo,bhi=exp_minus(2)
    lnhi=F(694,1000)
    assert positive_exp(lnhi)[0]>2
    d=2**64
    k=2**32
    # sqrt(ln(2*d)) < 7, log2(K) < 34.
    assert lnhi*65 < 49 and 2*2**32+2 < 2**34
    u = F(1001,1000*2**16)
    assert u*u > F(1,k)+F(1,4*d)
    qlo = (3-F(16,3*d))*blo
    loss = 4*(2*u+F(4,2**32))*7
    g = qlo-bhi-F(1,5)-loss
    a = (g-2*(1-blo)*u)/(2*lnhi*(1-blo))-F(34*k,d)
    b = F(8,7)*(g-8*u*u)-F(34*k,d)
    assert a > F(55,1000) and b > F(79,1000)
    print('d=2^64 TV=.1 first and second I/d lower',trunc(a),trunc(b))
    assert F(8,7)*(2*blo-F(1,5)) > F(8076,100000)
    assert F(8,7)*2*blo > F(309,1000)
    print('second asymptotic TV=.1 and 0 lower',trunc(F(8,7)*(2*blo-F(1,5))),trunc(F(8,7)*2*blo))
    assert (3-F(16,3*1024))*blo > F(404,1000) and bhi < F(136,1000)
    # Independent m=10 threshold check by convolution.
    def tail(p,m,h):
        pmf=[F(1)]
        for _ in range(m):
            pmf=[(1-p)*a + p*b for a,b in zip(pmf+[0],[0]+pmf)]
        return sum(pmf[h:])
    gap=tail(F(702,1000),10,7)-tail(F(568,1000),10,7)
    assert gap > F(1,3)
    print('m=10 threshold=7 certified gap lower',trunc(gap))

def antiderivative(J):
    # Chebyshev conversion by eliminating each highest degree in turn.
    n=2*J+1
    scale=2**(n-1)*prod(range(1,n+1,2))
    p=[0]*(n+1)
    for j in range(J+1):
        p[2*j+1]=(-1)**j * comb(J,j) * (scale//(2*j+1))
    value=sum(p)
    assert value>0
    Cheb=[[1],[0,1]]
    while len(Cheb)<=n:
        nxt=[0]+[2*a for a in Cheb[-1]]
        for k,c in enumerate(Cheb[-2]):
            nxt[k]-=c
        Cheb.append(nxt)
    A=[]
    for h in range(n,0,-2):
        q,r=divmod(p[h],Cheb[h][-1])
        assert r==0
        A.append(F(q,value))
        for i,c in enumerate(Cheb[h]):
            p[i] -= q*c
    assert not any(p)
    A.reverse()
    assert sum(A)==1
    for j in range(J+1):
        assert A[j]/A[0] == F((-1)**j*comb(n,J-j),(2*j+1)*comb(n,J))
    return A

def harmonic():
    assert antiderivative(1)==[F(9,8),F(-1,8)]
    A=antiderivative(96)
    H=sum(map(abs,A))
    assert 1<H<3
    print('J=96 A1 and H',trunc(A[0]),trunc(H))
    d=2**24
    assert d>=4*386**2
    # A single decreasing upper envelope for all the higher harmonics.
    # e^17 > 24e6 and (1-2/d)*(3t)^2/2 >= 17.
    assert positive_exp(17,60)[0]>24000000
    for t,P,P0,m,h,delta in [
        (F(2),757805,585936,1,1,F(171,1000)),
        (F(39,20),765829,594855,5,4,F(1,3))
    ]:
        assert (1-F(2,d))*(3*t)**2/2 >= 17
        # q_d(y)>=0 for y>=3t through 386.
        # (y²-1) exp(-(1-2/d)y²/2) decreases for y>=3t.
        assert (3*t)**2 > 1+F(2,1)/(1-F(2,d))
        blo,bhi = exp_minus(t*t/2)
        qlo=A[0]*(t*t-1-t**4/(3*d))*blo - (H-1)/2*((3*t)**2-1)/24000000
        bup=A[0]*bhi+(H-A[0])/24000000
        p,p0=F(P,10**6),F(P0,10**6)
        assert (1+qlo)/2>p and (1+bup)/2<p0
        print('t',t,'p lower',trunc((1+qlo)/2),'p0 upper',trunc((1+bup)/2+F(1,10**10)))
        gap=p-p0 if m==1 else p**4*(5-4*p)-p0**4*(5-4*p0)
        if m==5:
            assert gap > F(33804,10**5)
        assert gap > delta
        print('  rounded input gap, m',m,'threshold',h,'exact',gap)
        # A separate finite non-vacuity check for (1) at block size 2^256.
        # sqrt(ln(2 d^m))<36, u<=3/2^64, K<2^131 for m<=5.
        ell=256
        D=2**ell
        k=2**128
        u=F(3,2**64)
        Ts=386
        C=F(3,2) if m==1 else F(729)
        assert (m*ell+1)<36**2 and u**2 >= F(m,k)+F(1,4*D)
        assert 2*3*k+2<2**131
        L=4*(Ts*u+F(Ts*Ts*3,k))*36
        partial=(gap-delta)/C - L - F(16*Ts**4*m,3*D)
        assert partial > 0
        z=(partial/F(Ts**2*m,2)-2*u)/F(14,10)-F(k*131,m*D)
        assert z > (F(5,10**9) if m==1 else F(1,10**11))
        print('  ell=256 lower I/(md)',trunc(z,15))
        # At d=2^24 the fourth-power error by itself exceeds the possible gap/C.
        assert F(16,3)*(193*t)**4*m/d>2

def boundary():
    # Independent of A. Finite upper control for one block under a larger error.
    x=F(3,2)
    p=sum(x**(2*k)/factorial(2*k) for k in range(10))
    upper=p+(x**20/factorial(20))/(1-x**2/(21*22))
    assert upper<F(2353,1000)
    assert F(2353,1000)-2+F(1,2**32) < (F(6,10)-F(1,2**12))**2
    assert F(30,100)+F(1,32) < F(1,3)
    print('cosh(1.5) upper',trunc(upper+F(1,10**10)),'n>=32 TV < .30')
    # Exhaustive algebra check at d=4, arbitrary rational correlations.
    d=4
    signs=list(product((-1,1),repeat=d))
    chars=[tuple((-1)**((i&z).bit_count()) for i in range(d)) for z in range(d)]
    def times(a,b): return tuple(x*y for x,y in zip(a,b))
    def h(a,r): return (prod(1+a*i for i in r)+prod(1-a*i for i in r))/2
    w,rho=F(2,5),F(3,5)
    u=w*rho
    weights=[[h(w,times(r,z)) for z in chars] for r in signs]
    for j in range(d):
        assert sum(row[j] for row in weights)==2**d
        for k in range(d):
            moment=sum(row[j]*row[k] for row in weights)/2**d
            expected=((1+w*w)**d+(1-w*w)**d)/2 if j==k else (1-w**4)**(d//2)
            assert moment==expected
    V2={r:F(sum(r)**2,d) for r in signs}
    assert sum(V2[r]**2 for r in signs)/2**d==3-F(2,d)
    assert sum(V2[r]*h(u,r) for r in signs)/2**d==1+(d-1)*u*u
    for r in signs:
        q=sum(h(w,times(z,r))*prod(1+rho*s for s in z) for z in signs)/2**d
        assert q==h(u,r)
    print('d=4 boundary identities checked on entire cube at w=2/5 rho=3/5')

scalar()
cosine_bounds()
harmonic()
boundary()
print('local Python CPU after imports',process_time()-started)
