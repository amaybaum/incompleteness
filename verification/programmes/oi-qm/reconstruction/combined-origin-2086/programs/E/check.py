# Exact checks (fractions) for strand E; float only for the constant bookkeeping, marked.
from fractions import Fraction as F
from itertools import combinations
import math
def rank(M):
    M=[r[:] for r in M]; r=0
    for c in range(len(M[0])):
        p=next((i for i in range(r,len(M)) if M[i][c]!=0),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]
        for i in range(r+1,len(M)):
            if M[i][c]!=0:
                f=M[i][c]/M[r][c]; M[i]=[x-f*y for x,y in zip(M[i],M[r])]
        r+=1
    return r
# 1. arc cell: chance matrix e_a(theta)=1-|theta-a|/pi on 2n equally spaced points: rank n+1, unbounded
for n in (2,3,4,6,10):
    N=2*n; M=[[1-F(min((i-j)%N,(j-i)%N),n) for j in range(N)] for i in range(N)]
    print("arc cell",N,"points: rank",rank(M),"expected",n+1)
# control: disc needs rank 3: chances (1+cos)/2 at rational points
P=[(F(1),F(0)),(F(3,5),F(4,5)),(F(0),F(1)),(F(-3,5),F(4,5)),(F(5,13),F(-12,13)),(F(-1),F(0))]
print("disc control rank",rank([[ (1+a[0]*b[0]+a[1]*b[1])/2 for b in P] for a in P]))
# 2. alike alone, alike in company. Multipliers on Pauli letters of cell 1. Record-and-forget D_i keeps 1 and i.
D=lambda i:{p:F(1 if p in('1',i) else 0) for p in '1XYZ'}
C={p:F(p=='1') for p in '1XYZ'}
def mix(l): return {p:sum(w*m[p] for w,m in l) for p in '1XYZ'}
I={p:F(1) for p in '1XYZ'}
G=mix([(F(1,3),D(i)) for i in 'XYZ']); H=mix([(F(1,3),I),(F(2,3),C)])
print("quantum bit: same on all letters:",G==H)
G=mix([(F(1,2),D(i)) for i in 'XZ']); H=mix([(F(1,2),I),(F(1,2),C)])
print("real bit: free letters 1,X,Z same:",all(G[p]==H[p] for p in '1XZ')," hidden letter Y:",G['Y'],"vs",H['Y'])
# 3. two numbers + everything visible: table [[s,t],[0,1]] must give a negative chance
pts=[]
for a in range(-12,13):
    for b in range(1,13):
        d=a*a+b*b; pts+= [(F(b*b-a*a,d),F(2*a*b,d)),(-F(b*b-a*a,d),-F(2*a*b,d))]
def lo(M):
    return min((1+sum(n[i]*M[i][j]*m[j] for i in(0,1) for j in(0,1)))/4 for n in pts for m in pts)
for s in(1,-1):
    for t in(1,-1): print("m=2 table",s,t,"least chance",lo([[s,t],[0,1]]),"float",float(lo([[s,t],[0,1]])))
print("control, table without the XZ entry (real bits, YY hidden):",lo([[1,0],[0,1]]))
# 4. three half-turn pairs: signs sum to -1 on p, q and the diagonal of the table
R={i:[1 if k==i else -1 for k in range(3)] for i in range(3)}
pr=[(0,1),(1,2),(2,0)]
print("sums p,q,M:",[sum(R[i][k] for i,j in pr) for k in range(3)],[sum(R[j][k] for i,j in pr) for k in range(3)],[sum(R[i][k]*R[j][k] for i,j in pr) for k in range(3)])
print("R_i = R_j R_k:",all([R[(i+1)%3][k]*R[(i+2)%3][k] for k in range(3)]==R[i] for i in range(3)))
# 5. bookkeeping of the leak constant (float), worst case over D, in the regime where the bound is below 1
def leak(Dm,eps,dl):
    rho=math.sqrt((Dm+1)*(Dm+2)/2); n=Dm+2
    th=lambda x:(1-x)**(-n)-1
    e=2.01*eps; sg=8*dl+108*eps; rg=3*dl; k=1.001
    th4=th(4*e)+8.2*rho*sg; ka=(th(3*e)+6.1*rho*sg)/2; z=rho**2*(2*th4+th(e)+2*rg)
    E1=rho**2*(th(e)+2*ka+3*th4)+4*z
    E2=rho**2*(th(e)+k*e+1.5*th4+1.5*ka)+2*z
    E3=rho**2*(2*th4+3*ka)+2*z+(7.3+6.1)*rho**3*sg
    eta=math.sqrt((E1+3*E2+3*E3)/2)
    lin=rho**2*(2.83*th4+5.66*ka+2.02*e+2*th(e))+4*z
    return (2*rho*eta+lin)/4
w=0
for Dm in (16,17,20,25,40,100,1000):
    b=(Dm+1)**2.5
    for f in (1,1e-1,1e-3,1e-6):
        dl=f/(100*b*b)      # bound 10 b sqrt(dl) = sqrt(f)
        eps=dl*dl/16        # largest eps a round cell allows
        w=max(w,leak(Dm,eps,dl)/(b*math.sqrt(dl)))
print("float: leak/( (D+1)^2.5 sqrt(delta) ) at most",round(w,3))
