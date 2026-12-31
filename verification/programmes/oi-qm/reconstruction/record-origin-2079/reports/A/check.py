# exact checks (sympy); coordinates about the centre c, homogeneous vectors (1,x,y)
from sympy import *
# --- 1. measure-and-note world for the body x^4+y^4<=1 (strictly convex, centrally symmetric, not round)
s,t=symbols('s t',real=True)           # question of a=(s,t) with s^4+t^4=1: l_a=(s^3,t^3)
a=Matrix([1,s,t]); ap=Matrix([1,-s,-t]); r=Matrix([1,1,0]); rp=Matrix([1,-1,0]); w=Matrix([1,0,1]); wp=Matrix([1,0,-1]); c=Matrix([1,0,0])
ep=Matrix([[1,s**3,t**3]])/2; em=Matrix([[1,-s**3,-t**3]])/2; lr=Matrix([[0,1,0]]); one=Matrix([[1,0,0]])
Up=c*one+(r-c)*lr; Um=c*one-(r-c)*lr           # recorder maps for yes / no
g=kronecker_product(a*ep,Up)+kronecker_product(ap*em,Um)
red=lambda M: M.applyfunc(lambda e: simplify(rem(expand(e),s**4+t**4-1,s)))
k=kronecker_product; I3=eye(3)
Z=zeros
assert red(k(ep,one)*g-k(ep,one))==Z(1,9)                       # b
assert red(g*k(a,r)-k(a,r))==Z(9,1) and red(g*k(ap,r)-k(ap,rp))==Z(9,1)   # c
assert red(g*k(a,w)-k(a,c))==Z(9,1) and red(g*k(ap,w)-k(ap,c))==Z(9,1)    # d: recorder at c for both, w sharp
P=red(g*g); assert red(P*g-g)==Z(9,9) and red(P*P-P)==Z(9,9)     # g^2 idempotent = limit projection
g1=g.subs({s:1,t:0}); print('rank of g, of limit P (pair space 9):',g1.rank(),P.subs({s:1,t:0}).rank())
corners=[k(x,y) for x in(a,ap) for y in(r,rp)]
assert all(red(P*v-v)==Z(9,1) for v in corners)
print('survivors: span of 4 products a+- x r+-; g permutes them:',[[red(g*v-u)==Z(9,1) for u in corners].index(True) for v in corners])
q=symbols('q'); y=q*r+(1-q)*rp
print('blank survivor starts q:',solve(((Up-Um)*y)[1],q))
# --- 2. trits (x,y)->(x,x): survivors contain no product start but the copies
f=lambda p:(p[0],p[0]); S={(x,y) for x in range(3) for y in range(3)}; S=set(map(f,S)); assert set(map(f,S))==S; print('copy survivors',sorted(S))
# --- 3. sharpness of the square root in the copy bound: cell x M, controlled turn of M, |<m0|m1>|=C, sin=Sn
C,Sn=Rational(4,5),Rational(3,5)
for (C,Sn) in [(Rational(4,5),Rational(3,5)),(Rational(9999,10001),Rational(200,10001))]:
    eps=(1-C)/2                      # failure of the sharp state (|0>+|1>)/sqrt2; |0>,|1> come back exactly
    assert (Sn**2-4*eps*(1-eps))==0 and Sn**2<=64*eps
    print('eps',eps,'difference seen in M',Sn,'= 2 sqrt(eps(1-eps))')
# --- 4. hidden pair number: E2 = 16 local numbers + h; g = CNOT on local part, h->0
X=Matrix([[0,1],[1,0]]);Y=Matrix([[0,-I],[I,0]]);Zz=diag(1,-1);Pa=[eye(2),X,Y,Zz]
CN=Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
B=[k(p,qq) for p in Pa for qq in Pa]
G=Matrix(16,16,lambda i,j:(B[i]*CN*B[j]*CN).trace()/4); G=diag(G,Matrix([[0]]))
assert G*G==diag(eye(16),Matrix([[0]])); print('hidden pair number: g*g fixes all products, rank',G.rank(),'of 17')
