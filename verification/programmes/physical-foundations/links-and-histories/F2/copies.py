# Exact checks (integers and fractions only). Histories h=(a0,a1,b0,b1), answers +1/-1.
# D is given by its moments G[S][T] = D(chi_S, chi_T), chi_S = product of the answers in S.
import itertools, random
from fractions import Fraction as F
H=list(itertools.product((1,-1),repeat=4)); SUB=[S for r in range(5) for S in itertools.combinations(range(4),r)]
ix={S:i for i,S in enumerate(SUB)}
def chi(S,h):
    p=1
    for i in S:p*=h[i]
    return p
CH=[[chi(S,h) for h in H] for S in SUB]
CTX=[(x,2+y) for x in(0,1) for y in(0,1)]
def joint(S,T): return any(set(S)|set(T)<=set(c) for c in CTX)
def moments(E,free,imag=None):
    """E[x][y]; free(S,T): value of every moment no context fixes; no local averages"""
    n=len(SUB);G=[[None]*n for _ in SUB]
    for S in SUB:
        for T in SUB:
            i,j=ix[S],ix[T]
            if joint(S,T):
                U=tuple(sorted(set(S)^set(T)))
                G[i][j]=(F(1),F(0)) if U==() else ((E[U[0]][U[1]-2],F(0)) if len(U)==2 else (F(0),F(0)))
            elif j>=i: 
                r=free(S,T);m=F(0) if i==j or imag is None else imag(S,T)
                G[i][j]=(r,m);G[j][i]=(r,-m)
    return G
def matrix(G):
    n=16;L=[[tuple(sum(CH[i][a]*G[i][j][k] for i in range(n)) for k in(0,1)) for j in range(n)] for a in range(n)]
    return [[tuple(sum(L[a][j][k]*CH[j][b] for j in range(n))/256 for k in(0,1)) for b in range(n)] for a in range(n)]
def contexts_ok(D,E):
    for c in CTX:
        for u in itertools.product((1,-1),repeat=2):
            for v in itertools.product((1,-1),repeat=2):
                s=[sum(D[a][b][k] for a in range(16) for b in range(16) if all(H[a][c[i]]==u[i] and H[b][c[i]]==v[i] for i in(0,1))) for k in(0,1)]
                want=(1+u[0]*u[1]*E[c[0]][c[1]-2])/4 if u==v else 0
                if s!=[want,0]: return False
    return True
def C(a,b,s1=1): return a[0]*b[2]+a[1]*b[2]+s1*(a[0]*b[3]-a[1]*b[3])
def weight2(D,w,s1):
    """weight of the event E (sign s1) in [dark pair w(1,-1;-1,1)] x D x D"""
    M=[[0]*16 for _ in range(16)]
    for a in range(16):
        for b in range(16):
            T=C(H[a],H[b],s1)-C(H[b],H[a],s1); assert T in(0,4,-4)
            M[a][b]=T//4      # +1: joined with way 1 of the dark pair; -1: with way 2
    t=F(0)
    for a in range(16):
        for a2 in range(16):
            r,i=D[a][a2]
            if r==0 and i==0: continue
            for b in range(16):
                if not M[a][b]:continue
                t+=M[a][b]*sum(M[a2][b2]*(r*D[b][b2][0]-i*D[b][b2][1]) for b2 in range(16) if M[a2][b2])
    return w*t
if __name__=="__main__":
    random.seed(1)
    R=lambda:F(random.randint(-9,9),random.randint(1,7))
    for k in range(6):
        E=[[F(random.randint(-10,10),10) for _ in(0,1)] for _ in(0,1)] if k else [[F(1),F(1)],[F(1),F(-1)]]
        G=moments(E,lambda S,T:R(),lambda S,T:R()); D=matrix(G); assert contexts_ok(D,E)
        p,q=E[0][0]+E[1][0],E[0][1]-E[1][1]; r,r2=E[0][1]+E[1][1],E[0][0]-E[1][0]; w=F(1,3)
        m1,m2=weight2(D,w,1),weight2(D,w,-1)
        z=4*G[ix[(0,)]][ix[(1,)]][1]*G[ix[(2,)]][ix[(3,)]][1]   # both imaginary parts; cancels in the sum
        assert m1==w*(4+z-p*p-q*q-2*r*r2)/8 and m2==w*(4-z-p*p-q*q+2*r*r2)/8 and m1+m2==w*(4-p*p-q*q)/4<=w*(8-(p+q)**2)/8
        print("random joint functional",k,": S =",p+q," weights of the two events / w:",m1/w,m2/w)
    print("formula weight(E)+weight(E') = w(4 - p^2 - p'^2)/4 <= w(8 - S^2)/8: exact in all six cases, complex free entries included")
    phi=lambda M:min((F(P,q)+F(2*q,P),P,q) for P in range(1,M) for q in range(1,M-P+1))
    for m in range(2,8):
        lo,hi=phi(2**(m+1)),phi(2**(m-1)); assert lo[0]**2>8
        print(f"one copy, {m} dark pairs: {lo[0]} = {float(lo[0]):.9f} <= largest S <= {hi[0]} = {float(hi[0]):.9f}")
