"""IC: three small checks of the draft (real two-body quantum states in the X-Z plane, exact numbers a+b*sqrt3)."""
from fractions import Fraction as F
class N:
    __slots__=('a','b')
    def __init__(s,a,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): return N(s.a+o.a,s.b+o.b)
    def __mul__(s,o): return N(s.a*o.a+3*s.b*o.b,s.a*o.b+s.b*o.a)
    def __eq__(s,o): return s.a==o.a and s.b==o.b
    def __hash__(s): return hash((s.a,s.b))
Z0,I1=N(0),N(1); h=F(1,2)
mul=lambda A,B:tuple(tuple(sum((A[i][k]*B[k][j] for k in range(len(B))),Z0) for j in range(len(B[0]))) for i in range(len(A)))
kron=lambda A,B:tuple(tuple(A[i][j]*B[k][l] for j in range(2) for l in range(2)) for i in range(2) for k in range(2))
E=((I1,Z0),(Z0,I1)); R=((N(0,h),N(-h)),(N(h),N(0,h)))  # turn of the arrow by 60 degrees
M=lambda *r:tuple(tuple(N(x) for x in q) for q in r)
CN=M((1,0,0,0),(0,1,0,0),(0,0,0,1),(0,0,1,0))
act=lambda G,v:tuple(x[0] for x in mul(G,tuple((y,) for y in v)))
def orbit(gens,lim):
    s=tuple(N(x) for x in(1,0,0,0)); seen={s}; f=[s]; sizes=[1]
    while f and len(seen)<lim:
        g=[]
        for v in f:
            for G in gens:
                w=act(G,v); nz=next(x for x in w if x!=Z0)
                if nz.a<0 or (nz.a==0 and nz.b<0) : w=tuple(N(-1)*x for x in w)
                if w not in seen: seen.add(w); g.append(w)
        f=g; sizes.append(len(seen))
    return not f,sizes
# 1. contacts along 0,60,120 with a device that is only ever a device: finite; with a turnable device: ?
Ri=R
for _ in range(10): Ri=mul(Ri,R)          # R^11 = inverse up to sign
con=[CN]; T=R; Tinv=Ri
for k in(1,2):
    A=E; B=E
    for _ in range(k): A=mul(A,R)
    for _ in range(12-k): B=mul(B,R)
    con.append(mul(mul(kron(A,E),CN),kron(B,E)))
print('device never turned, body turned by 60: closed, sizes',orbit(con+[kron(R,E)],3000))
print('both partners turned by 60, one contact: closed, sizes',orbit([CN,kron(R,E),kron(E,R)],6000))
# exact reason: the two turns J1 and CN-conjugated J2 lie in one quaternion algebra, perpendicular axes, order 12
J=M((0,-1),(1,0)); a=kron(J,E); b=mul(mul(CN,kron(E,J)),CN)
print('axes anticommute:',all(x+y==Z0 for r,s in zip(mul(a,b),mul(b,a)) for x,y in zip(r,s)))
# 2. plain contact (XX etc.; X of one shows Z of the other) on a start that isn't two blanks: XX=ZZ=-1 both sure
CZ=M((1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,-1)); X=M((0,1),(1,0)); Zm=M((1,0),(0,-1))
sing=tuple(N(x) for x in(0,1,-1,0)); start=act(CZ,sing); end=act(CZ,start)
ev=lambda G,v:sum((x*y for x,y in zip(v,act(G,v))),Z0)
print('plain contact on a linked start: XX, ZZ =',[(ev(kron(P,P),end).a/2) for P in(X,Zm)])
