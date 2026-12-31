# exact checks, integers / Fractions / mod prime
from fractions import Fraction as F
from itertools import product
import random
P=1000003
def rank_add(basis,v):   # basis: dict pivot->vector mod P
    v=[x%P for x in v]
    for p,b in basis.items():
        if v[p]:
            c=v[p]; v=[(x-c*y)%P for x,y in zip(v,b)]
    for i,x in enumerate(v):
        if x:
            inv=pow(x,P-2,P); basis[i]=[y*inv%P for y in v]
            return True
    return False
def mul(A,B):
    Bt=list(zip(*B)); return [[sum(x*y for x,y in zip(r,c) if x and y) for c in Bt] for r in A]
def lie(gens):
    basis={};L=[]
    for g in gens:
        if rank_add(basis,[x for r in g for x in r]): L.append(g)
    i=0
    while i<len(L):
        for j in range(i):
            A,B=L[i],L[j]; X=mul(A,B);Y=mul(B,A)
            C=[[(x-y)%P for x,y in zip(r,s)] for r,s in zip(X,Y)]
            if rank_add(basis,[x for r in C for x in r]): L.append(C)
        i+=1
    return len(L)
# Pauli algebra: strings (a,b), product with phase i^k
pm={(0,0):(0,0)}
for a in range(4): pm[(0,a)]=(a,0);pm[(a,0)]=(a,0);pm[(a,a)]=(0,0)
for a,b,c in((1,2,3),(2,3,1),(3,1,2)): pm[(a,b)]=(c,1);pm[(b,a)]=(c,3)
S=[(a,b) for a in range(4) for b in range(4)]
def comm(s,basis): # generator r -> -i/2[s,r]
    n=len(basis);M=[[0]*n for _ in range(n)]
    for j,r in enumerate(basis):
        x,p=pm[(s[0],r[0])];y,q=pm[(s[1],r[1])];k=(p+q)%4
        if k%2: M[basis.index((x,y))][j]= 1 if k==1 else -1   # -i/2*2*i^k
    return M
def conj(g,X,gi): return mul(mul(g,X),gi)
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
# CZ gate on Paulis: X1->XZ, 1X->ZX, Z's fixed, XX->YY, XY->-YX
def cz(basis):
    n=len(basis);M=[[0]*n for _ in range(n)]
    img={}
    for a,b in S:
        # X^x Z^z; CZ: z1+=x2, z2+=x1; sign - iff XY or YX
        x1,z1=(a in(1,2)),(a in(2,3));x2,z2=(b in(1,2)),(b in(2,3))
        f=lambda x,z:{(0,0):0,(1,0):1,(1,1):2,(0,1):3}[(int(x),int(z))]
        t=(f(x1,z1^x2),f(x2,z2^x1)); s=-1 if (a,b) in((1,2),(2,1)) else 1
        img[(a,b)]=(t,s)
    for j,r in enumerate(basis): t,s=img[r];M[basis.index(t)][j]=s
    return M
C=S; g=cz(C); assert mul(g,g)==eye(16)
T=[comm((a,0),C) for a in(1,2,3)]+[comm((0,a),C) for a in(1,2,3)]
# derivation control: g is an automorphism: g ad(s) g = +-ad(g s)
h=conj(g,comm((1,0),C),g); assert h==comm((1,3),C)
print("d=3: turns alone",lie(T),"| turns + one gate twice (g T g):",lie(T+[conj(g,t,g) for t in T]))
Rb=[(a,b) for a,b in S if ((a==2)+(b==2))%2==0]   # real pair numbers: 10
gr=cz(Rb);Tr=[comm((2,0),Rb),comm((0,2),Rb)]
print("d=2: numbers",len(Rb),"turns alone",lie(Tr),"| with g T g:",lie(Tr+[conj(gr,t,gr) for t in Tr]))
# one-sided real gate y(x)z quarter turn: only one kind of coupling
print("d=2 one kind only: algebra",lie(Tr+[comm((2,3),Rb),comm((2,1),Rb)]))
# exchange as control: must add nothing
ex=[[int(C[i]==(C[j][1],C[j][0])) for j in range(16)] for i in range(16)]
print("control exchange:",lie(T+[conj(ex,t,ex) for t in T]))
# pages: 1 + 2*15 numbers
def page(M,k):
    N=[[0]*31 for _ in range(31)]
    for i in range(15):
        for j in range(15): N[1+15*k+i][1+15*k+j]=M[i+1][j+1]
    return N
sw=[[0]*31 for _ in range(31)]; sw[0][0]=1
for i in range(15): sw[1+i][16+i]=sw[16+i][1+i]=1
TP=[page(t,0) for t in T]
print("register, local kind: algebra",lie(TP+[conj(sw,t,sw) for t in TP]),
 "turn moved to the hidden page touches visible numbers:",any(conj(sw,t,sw)[i][j] for t in TP for i in range(16) for j in range(31)))
Q=TP+[page(comm((1,3),C),0)]
print("register, quantum kind: algebra",lie(Q),"-> with exchange of pages",lie(Q+[conj(sw,t,sw) for t in Q]))
# sign flip of correlations: negative reading
print("reading e_-a e_-b on (a,b,-ab):",F(1-1-1-1,4))
# half-page control (R2): dichotomy for disc weights
Lam=[(1,0),(0,1),(1,1),(1,-1)]
ok=lambda v:v==(0,0) or v in Lam or (-v[0],-v[1]) in Lam
nrm=lambda v:max(v,(-v[0],-v[1]))
sol=[]
for p in product((-1,0,1),repeat=2):
  for q in product((-1,0,1),repeat=2):
    im=[p,q,(p[0]+q[0],p[1]+q[1]),(p[0]-q[0],p[1]-q[1])]
    if all(map(ok,im)):
        nz=[nrm(v) for v in im if v!=(0,0)]
        if len(set(nz))==len(nz): sol.append((p,q,len(nz)))
print("disc weight maps allowed:",len(sol),"sizes",sorted({s[2] for s in sol}),"local to local:",all(s[2]==0 or {nrm(s[0]),nrm(s[1])}=={(1,0),(0,1)} for s in sol))
# d+2 lemma: x/(d+2) as explicit mixture of products, random rational T diagonal in axes (T=O1 S O2 general by turns)
for d in(2,3,4,5):
    for _ in range(5):
        al=[F(random.randint(-5,5),12) for _ in range(d)];be=[F(random.randint(-5,5),12) for _ in range(d)];s=[F(random.randint(-9,9),9) for _ in range(d)]
        w=[F(d,d+2)*abs(x)/d for x in s]; rest=F(d,d+2)-sum(w)
        assert rest>=0 and sum(w)+rest+F(2,d+2)==1
        assert all(F(1)*w[i]*(1 if s[i]>=0 else -1)==s[i]/(d+2) for i in range(d))
print("d+2 mixture ok")
# axis averages of w^2
d=3;p=[2,-1,3];q=[1,5,-2];Qm=[[1,2,0],[-1,3,4],[2,2,-5]]
av=F(0)
for i in range(d):
  for j in range(d):
    for a in(1,-1):
      for b in(1,-1): av+=F((a*p[i]+b*q[j]+a*b*Qm[i][j])**2,4*d*d)
print("axis average identity:",av==F(sum(x*x for x in p)+sum(x*x for x in q),d)+F(sum(x*x for r in Qm for x in r),d*d))
