"""Exact finite controls for issue 2116. Python 3.10+, no packages."""
from fractions import Fraction as F
from itertools import product
from math import comb

X, Y, Z = I = ((1,0,0),(0,1,0),(0,0,1))
A = (Y,(-1,0,0),Z)
a, b = F(3,5), F(4,5)
# U=aX+bZ, W=-bX+aZ. Y'=U, U'=-Y, W'=W
B = ((b*b,-a,-a*b),(a,0,b),(-a*b,-b,a*a))
C = (X,Z,(0,-1,0))  # orthogonal-axis control
def dot(x,y):
    return sum(u*v for u,v in zip(x,y,strict=True))
def act(g,x):
    return tuple(dot(row,x) for row in g)
def mul(g,h):
    return tuple(act(tuple(zip(*h)),row) for row in g)
def sq(g):
    return mul(g,g)
def neg(x):
    return tuple(-v for v in x)
def pz(v):
    return F(1+v[2],2)
def need(x):
    if not x:
        raise AssertionError("control failed")

def rotations():
    for g in (A,B,C):
        need(sq(sq(g))==I and sq(g)!=I and mul(g,tuple(zip(*g)))==I)
    need(a*a+b*b==1)
    need(act(tuple(zip(*B)),(a,0,b))==neg(Y))
    need(act(tuple(zip(*B)),(-b,0,a))==(-b,0,a))
    # Solve commutant equations by exact row reduction
    def dim(gs, n):
        rows=[]
        for g in gs:
            for i,j in product(range(n), repeat=2):
                rows.append([F((i==k)*g[l][j]-(j==l)*g[i][k])
                             for k,l in product(range(n),repeat=2)])
        r=0
        for c in range(n*n):
            piv=next((i for i in range(r,len(rows)) if rows[i][c]),None)
            if piv is None:
                continue
            rows[piv], rows[r]=rows[r],rows[piv]
            rows[r]=[v/rows[r][c] for v in rows[r]]
            for i in range(r+1,len(rows)):
                rows[i]=[v-rows[i][c]*w for v,w in zip(rows[i],rows[r],strict=True)]
            r+=1
        return n*n-r
    d=dim([tuple(row[:2] for row in A[:2])],2)
    t=dim([A,B],3)
    need((d,t)==(2,1))
    print("Real dimensions of commutants: phase plane",d,"both controls on triples",t)
    orth={X,Y,Z,neg(X),neg(Y),neg(Z)}
    need(all({act(g,v) for v in orth}==orth for g in (A,C)))
    need(act(B,X) not in orth)
    # Exact pointer on a real classical octahedron: axis, sign, random coin, blank bit.
    for v,coin in product(orth,range(2)):
        def contact(t):
            return t ^ (int(v[2]>0) if v[2] else coin)
        need(contact(contact(0))==0)
        if not coin:
            probability=F(sum(int(v[2]>0) if v[2] else k for k in range(2)),2)
            need(probability==pz(v))
    print("Six classical vertices closed for perpendicular controls; pointer and reversal OK")
    H=mul(sq(B),sq(A))
    need(H[2][2]==F(-7,25))
    v=Z
    seen=set()
    for n in range(65):
        need(v not in seen and dot(v,v)==1 and v[1]==0)
        seen.add(v)
        v=act(H,v)
    print("Distinct repeated-block states through 64:",len(seen))

def words():
    R,S=sq(A),sq(B)
    for n in range(1,7):
        for bits in product((0,1),repeat=n):
            for j in range(n):
                v=Z
                for i,x in enumerate(bits):
                    r=R if x else I
                    s=S if i==j else I
                    for g in (r,s,r,s):
                        v=act(g,v)
                need(pz(v)==(F(49,625) if bits[j] else 1))
        print("slots",n,"input/query pairs",n*2**n,"probabilities 1 or 49/625")
    # The orthogonal controls give a separate, classical, perfect version.
    for x in (0,1):
        v=X
        for g in (A if x else I,sq(C),mul(A,sq(A)) if x else I,sq(C)):
            v=act(g,v)
        need(v==(neg(X) if x else X))
    # All linear input maps from 5 bits to two quaternary residues, up to ordering.
    from itertools import combinations_with_replacement
    count=0
    for cols in combinations_with_replacement(list(product(range(4),repeat=2)),5):
        images={(0,0)}
        for u,v in cols:
            images|={((h+u)%4,(k+v)%4) for h,k in images}
        need(len(images)<32)
        count+=1
    need(count==comb(20,5))
    print("Five-slot linear encoders into two Z/4 coordinates modulo slot order:",count)
    print("Necessary worst-case absolute probability error for that capacity:",F(288,625))

def lattice():
    # Compute complete 3D updates, not the reduced travelling-wave recurrence.
    L=13
    sites=list(product(range(L),range(3),range(3)))
    def neighbors(u):
        for i,m in enumerate((L,3,3)):
            for s in (-1,1):
                yield u[:i]+((u[i]+s)%m,)+u[i+1:]
    nbr={u:list(neighbors(u)) for u in sites}
    for s,h in product(range(4),repeat=2):
        f={(-k)%L:(s+k-1)%4 for k in range(1,5)}
        g={k:h for k in range(1,5)}
        def wave(t):
            return {u:(f.get((u[0]-t)%L,0)+g.get((u[0]+t)%L,0))%4 for u in sites}
        old,now=wave(-1),wave(0)
        o=(0,0,0)
        need(old[o]==now[o]==0)
        for t in range(1,5):
            new={u:(sum(now[w] for w in nbr[u])-old[u])%4 for u in sites}
            need(new==wave(t) and new[o]==(s+h+t-1)%4)
            old,now=now,new
    print("Cubic rule: 16 phase/command pairs x 4 ticks x 117 sites agree")

if __name__=="__main__":
    lattice()
    rotations()
    words()
