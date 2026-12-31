from fractions import Fraction as F
from itertools import product
import sympy as sp
# A: linear symmetries of vertex sets = permutations preserving G=v^T Q^-1 v'
def autcount(G):
    n=len(G); cnt=0; perm=[]; used=[0]*n
    def rec(i):
        nonlocal cnt
        if i==n: cnt+=1; return
        for c in range(n):
            if not used[c] and G[c][c]==G[i][i] and all(G[c][perm[j]]==G[i][j] for j in range(i)):
                used[c]=1; perm.append(c); rec(i+1); perm.pop(); used[c]=0
    rec(0); return cnt
def gram(V):
    M=sp.Matrix(V); Q=(M.T*M).inv(); G=M*Q*M.T
    return [[F(int(x.p),int(x.q)) for x in G.row(i)] for i in range(len(V))]
def kron(A,B): return [[a*b for a in ra for b in rb] for ra in A for rb in B]
sq=[(1,s,t) for s,t in((1,1),(1,-1),(-1,-1),(-1,1))]
tri=[(1,0,0),(0,1,0),(0,0,1)]; seg=[(1,1),(1,-1)]
octa=[(1,)+tuple(s if i==k else 0 for i in range(3)) for k in range(3) for s in(1,-1)]
gs,gt,gg,go=map(gram,(sq,tri,seg,octa))
print("square",autcount(gs),"square*square",autcount(kron(gs,gs)),"expected",2*8*8)
print("octahedron",autcount(go),"octahedron*square",autcount(kron(go,gs)),"local",48*8)
print("control bit*square",autcount(kron(gg,gs)),"local only",2*8,"with controlled",2*8*8)
# B: H then T on Bloch ball
c=1/sp.sqrt(2)
T=sp.Matrix([[c,-c,0],[c,c,0],[0,0,1]]);H=sp.Matrix([[0,0,1],[0,-1,0],[1,0,0]])
x=sp.symbols('x'); t=sp.simplify((T*H).trace()-1)
print("det",sp.simplify((T*H).det()),"2cos(theta)=",t,"minpoly",sp.Poly(sp.minimal_polynomial(t,x),x))
# C: one-way ring saturates omega/gamma=cot(pi/n)
for n in(3,4,5,6,8,12):
    a=2*sp.pi/n; r=sp.simplify(sp.sin(a)/(1-sp.cos(a))-sp.cot(sp.pi/n)); print("ring",n,r, r.equals(0))
# D: random exact search for a violation of omega<=gamma cot(pi/3), 3-state generators: char poly s(s^2+p s+q), 
import random; random.seed(1); worst=F(0)
for _ in range(20000):
    a,b,d,e,f,g=[F(random.randint(0,9)) for _ in range(6)]
    p=a+b+d+e+f+g; L=[[-a-b,a,b],[d,-d-e,e],[f,g,-f-g]]
    q=sum(L[i][i]*L[j][j]-L[i][j]*L[j][i] for i,j in((0,1),(0,2),(1,2)))
    if p and 4*q>p*p: worst=max(worst,(4*q-p*p)/(p*p))  # (omega/gamma)^2
print("max (omega/gamma)^2, n=3:",worst,"bound",F(1,3))
# E: congruence toy: law 0->0,1->0,2->2, reading 'is 0?'
law=[0,0,2]; rd=lambda s:s==0
print("1,2 equal now",rd(1)==rd(2),"equal after law",rd(law[1])==rd(law[2]))
