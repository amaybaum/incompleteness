# "Forgotten handedness" world. True cell = quantum bit + hidden flag o=+-1; readings see (x, o*y, z). Exact.
from sympy import *
from itertools import product
X=Matrix([[0,1],[1,0]]);Y=Matrix([[0,-I],[I,0]]);Z=diag(1,-1);E=eye(2);k=kronecker_product;h=Rational(1,2)
R=Rational
def rho(v,o): return (E+v[0]*X+o*v[1]*Y+v[2]*Z)/2
fl=list(product([1,-1],repeat=2))
def prod(u,v): return {o:k(rho(u,o[0]),rho(v,o[1])) for o in fl}
CZ=diag(1,1,1,-1)
# unit quaternion rotations; a turn acts as Q for o=+ and conj(Q) for o=-
def loc(q1,q2,S): 
    f=lambda q,o: q if o==1 else q.conjugate()
    return {o:(k(f(q1,o[0]),f(q2,o[1]))*S[o]*k(f(q1,o[0]),f(q2,o[1])).H).applyfunc(expand) for o in fl}
def g0(S): # flags drawn anew at random, true state kept (= forget the third direction), then the flip contact
    m=sum((S[o] for o in fl),zeros(4))/4
    return {o:(CZ*m*CZ) for o in fl}
def g(q1,q2,S): return loc(q1.H,q2.H,g0(loc(q1,q2,S)))
P=[E,X,Y,Z]
def seen(S): # table of joint local numbers T[i,j], and the hidden number eta=<YY> without flags
    T=Matrix(4,4,lambda i,j: simplify(sum((S[o]*k(P[i],P[j])).trace()*(o[0] if i==2 else 1)*(o[1] if j==2 else 1) for o in fl)/4))
    return T
vec=lambda T:(list(T[1:,0]),list(T[0,1:]))
q=(E*1+I*(2*X+2*Y+4*Z))/5   # unit: 1+4+4+16=25, exact
assert (q*q.H).applyfunc(expand)==E
def rot(qq,v): # observed action on o=+
    M=(qq.H*(v[0]*X+v[1]*Y+v[2]*Z)*qq).applyfunc(expand); return tuple(simplify((M*s).trace()/2) for s in(X,Y,Z))
neg=lambda v:tuple(-t for t in v)
for name,qq in (('axis question',E),('tilted question',q)):
    a,r,t=[rot(qq,v) for v in((0,0,1),(1,0,0),(0,1,0))]
    # b, c, d and loss, both sides
    for S,want in ((prod(a,r),(a,r)),(prod(neg(a),r),(neg(a),neg(r))),(prod(a,a),(a,a)),(prod(neg(a),a),(neg(a),a)),
                   (prod(a,t),(a,(0,0,0))),(prod(r,a),(r,a)),(prod(r,neg(a)),(neg(r),neg(a))),(prod(t,a),((0,0,0),a))):
        L,Rr=vec(seen(g(qq,qq,S))); assert (tuple(L),tuple(Rr))==want,(name,L,Rr,want)
    u=(R(2,3),R(1,3),R(2,3)); v=(R(6,7),R(-3,7),R(2,7)); S=prod(u,v); G=g(qq,qq,S)
    d=lambda p,s:simplify(sum(x*y for x,y in zip(p,s)))
    L,Rr=vec(seen(G)); assert d(L,a)==d(u,a) and d(Rr,a)==d(v,a)      # keeps a question on each side
    s=lambda T:T.T; assert seen(g(qq,qq,prod(v,u)))==seen(G).T         # looks the same from both sides
    print(name,'ok: b both sides, c both sides, blank sharp start, third direction lost')
G=seen(g(E,E,prod((1,0,0),(1,0,0)))); print('g(r x r): <XZ>,<ZX>,<YY seen>',G[1,3],G[3,1],G[2,2],' true <YY>',(g0(prod((1,0,0),(1,0,0)))[(1,1)]*k(Y,Y)).trace())
S2=g(E,E,g(E,E,prod((1,0,0),(1,0,0)))); print('g twice gives r x r back:',S2[(1,1)]==k(rho((1,0,0),1),rho((1,0,0),1)))
