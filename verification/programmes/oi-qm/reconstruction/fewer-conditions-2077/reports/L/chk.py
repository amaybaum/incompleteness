# exact integer / Gaussian-integer arithmetic (sympy-free): matrices as pairs (Re,Im) of int64 arrays
import numpy as np, itertools
class M:
    def __init__(s,r,i=None): s.r=np.array(r,dtype=np.int64); s.i=np.zeros_like(s.r) if i is None else np.array(i,dtype=np.int64)
    def __matmul__(a,b): return M(a.r@b.r-a.i@b.i,a.r@b.i+a.i@b.r)
    def __add__(a,b): return M(a.r+b.r,a.i+b.i)
    def __sub__(a,b): return M(a.r-b.r,a.i-b.i)
    def __neg__(a): return M(-a.r,-a.i)
    def __eq__(a,b): return (a.r==b.r).all() and (a.i==b.i).all()
    def j(a): return M(-a.i,a.r)            # times i
    def c(a): return M(a.r,-a.i)            # complex conjugate
    def t(a): return M(a.r.T,a.i.T)
    def tr(a): return (int(np.trace(a.r)),int(np.trace(a.i)))
def k(a,b): return M(np.kron(a.r,b.r)-np.kron(a.i,b.i),np.kron(a.r,b.i)+np.kron(a.i,b.r))
I=M([[1,0],[0,1]]);X=M([[0,1],[1,0]]);Z=M([[1,0],[0,-1]]);Y=M([[0,0],[0,0]],[[0,-1],[1,0]]);J=M([[0,-1],[1,0]])
zero=lambda n:M(np.zeros((n,n)))
# --- 1. real pair: a one-cell reflection lies in every connected pair group that contains the turns and a non-local law
XJ=k(X,J); assert XJ@XJ==-k(I,I)                 # so exp(pi/2 X(x)J)=X(x)J : reached continuously
R=XJ@k(I,-J); assert R==k(X,I)                   # after a quarter turn of cell 2 generator: exactly X(x)1
conj=lambda S:R@S@R.t()
for a,sa in ((I,1),(X,1),(Z,-1)):
    for b in (I,X,Z): assert conj(k(a,b))==(k(a,b) if sa==1 else -k(a,b))   # on M: reflection of cell 1, nothing on cell 2
assert conj(k(Y,Y))==-k(Y,Y)                     # the hidden number changes sign
assert k(J,I)@k(Y,Y)==k(Y,Y)@k(J,I) and k(I,J)@k(Y,Y)==k(Y,Y)@k(I,J)   # but all turns leave it fixed (C* holds)
# two turn types: [J1,XJ]=2ZJ, [J1,ZJ]=-2XJ up to sign, both commute with 1J ; so (2,0) and (0,2) are different types
c=lambda a,b:a@b-b@a
assert c(k(J,I),XJ) in (k(Z,J)+k(Z,J),-(k(Z,J)+k(Z,J))) and c(k(I,J),XJ)==zero(4)
assert c(k(I,J),k(J,X))!=zero(4) and c(k(J,I),k(J,X))==zero(4)
# no reflection of one cell in the complex pair hides anything: E empty there.
# --- 2. d=5: pair of quaternionic bits inside real 16-dim quantum theory
one=k(I,I); g=[k(X,I),k(Z,I),k(Y,X),k(Y,Y),k(Y,Z)]
for a in range(5):
    for b in range(5): assert g[a]@g[b]+g[b]@g[a]==(one+one if a==b else zero(4))
U=k(I,Y); UU=k(U,U); assert U@U.c()==-one and UU@UU.c()==k(one,one)
fix=lambda A:UU@A.c()@UU.c().t()==A; anti=lambda A:UU@A.c()@UU.c().t()==-A
S=[(g[a]@g[b]).j() for a,b in itertools.combinations(range(5),2)]
Mb=[k(p,q) for p in [one]+g for q in [one]+g]; E=[k(p,q) for p in S for q in S]
assert all(fix(A) for A in Mb+E) and len(Mb)==36 and len(E)==100 and 136==16*17//2
B=Mb+E
for a in range(136):
    for b in range(a,136): assert (B[a]@B[b]).tr()==((16,0) if a==b else (0,0))      # a basis of all states' numbers
G=[k(p,q) for p in [one]+g for q in S]+[k(q,p) for p in [one]+g for q in S]
assert all(anti(A) for A in G) and len(G)==120==16*15//2                              # i*G = so(16), connected group
# reduced cell has only the ball numbers: no element S(x)1 is allowed
assert not any(fix(k(s,one)) for s in S)
T=k(S[0],one)                                                                          # turn 1-2 of cell 1
assert sum(c(T,e)!=zero(16) for e in E)==60                                            # C* fails
H=k(g[0],(g[1]@g[2]).j()); e=k((g[0]@g[1]).j(),(g[3]@g[4]).j())
z=c(H.j(),e); assert any((z@m).tr()!=(0,0) for m in Mb)                               # E influences M
z=c(H.j(),k(g[1],one)); assert any((z@m).tr()!=(0,0) for m in E)                       # products feed E
print("all exact checks passed")
