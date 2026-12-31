# general record contact g(z,w,Q): 1,z1,w2,z1w2 fixed; x1<->x1w2; y2<->z1y2; xy->Q(xy). index 0 = axis. exact.
from fractions import Fraction as F
import random
random.seed(4)
def mk(eps):   # cells of 1+2m numbers, Q = sum eps[a][b] J_a x J_b
    m=len(eps); d=1+2*m
    j=lambda i:(i+1,1) if i%2 else (i-1,-1)     # J e_i = sign e_k on 1..2m
    Q={}
    for i in range(1,d):
        for k in range(1,d):
            (a,s),(b,t)=j(i),j(k); Q[(i,k)]=(a,b,s*t*eps[(i-1)//2][(k-1)//2])
    return d,Q
def gate(st,G):
    d,Q=G; al,be,X=st
    A=[al[0]]+[X[i][0] for i in range(1,d)]; B=[be[0]]+[X[0][i] for i in range(1,d)]
    Y=[[F(0)]*d for _ in range(d)]; Y[0][0]=X[0][0]
    for i in range(1,d): Y[i][0]=al[i]; Y[0][i]=be[i]
    for (i,k),(a,b,s) in Q.items(): Y[a][b]+=s*X[i][k]
    return A,B,Y
def prob(st,u,v):
    al,be,X=st;n=len(u); return (1+sum(map(lambda x,y:x*y,u,al))+sum(map(lambda x,y:x*y,v,be))+sum(u[i]*X[i][k]*v[k] for i in range(n) if u[i] for k in range(n)))/4
def unit(d):
    v=[F(random.randint(-3,3)) for _ in range(d-1)]; n=sum(x*x for x in v)
    w=[(1-n)/(1+n)]+[2*x/(1+n) for x in v]; random.shuffle(w); return w
pro=lambda a,b:(a,b,[[x*y for y in b] for x in a])
def turn(d,c,s,X,inv):   # turn of cell 1 in plane (0,1)
    s=-s if inv else s; al,be,Xm=X
    r0=[c*x-s*y for x,y in zip(Xm[0],Xm[1])]; r1=[s*x+c*y for x,y in zip(Xm[0],Xm[1])]
    return [c*al[0]-s*al[1],s*al[0]+c*al[1]]+al[2:],be,[r0,r1]+Xm[2:]
def search(st,d,k=6):    # exact evaluation at rational points close to the best answer of the partner
    m=F(1)
    for _ in range(k):
        u=unit(d)
        for _ in range(3):
            w=[st[1][k]+sum(u[i]*st[2][i][k] for i in range(d)) for k in range(d)]
            v=near([-x for x in w]); m=min(m,prob(st,u,v))
            w=[st[0][i]+sum(st[2][i][k]*v[k] for k in range(d)) for i in range(d)]
            u=near([-x for x in w]); m=min(m,prob(st,u,v))
    return m
def near(w):             # rational unit vector near w/|w| (stereographic, denominators <=60)
    n=float(sum(x*x for x in w))**.5
    if n==0: return unit(len(w))
    f=[float(x)/n for x in w]; k=max(range(len(w)),key=lambda i:abs(f[i])); sg=1 if f[k]>0 else -1
    q=[F(round(60*x/(1+abs(f[k]))),60) if i!=k else F(0) for i,x in enumerate(f)]; N=sum(x*x for x in q)
    return [2*x/(1+N) if i!=k else sg*(1-N)/(1+N) for i,x in enumerate(q)]
for name,eps in(("d=3 CZ",[[1]]),("d=5 T_m",[[1,1],[1,1]]),("d=5 NEW signs ++/+-",[[1,1],[1,-1]])):
    G=mk(eps);d=G[0]
    a,b=unit(d),unit(d); s=pro(a,b); assert gate(gate(s,G),G)==s
    m1=min(search(gate(pro(unit(d),unit(d)),G),d) for _ in range(60))
    m2=min(search(gate(turn(d,F(0),F(1),gate(turn(d,F(0),F(1),pro(unit(d),unit(d)),1),G),0),G),d) for _ in range(25))
    print(name,"| one use, lowest:",float(m1),"| second axis added, lowest:",round(float(m2),4))
# the correlation part of the image of x(y with equal weight in both planes is not a product: rank 2
G=mk([[1,1],[1,-1]]); x=[F(0),F(3,5),F(0),F(4,5),F(0)]
_,_,Y=gate(pro(x,x),G); print("minor of Q-part:",Y[2][2]*Y[4][4]-Y[2][4]*Y[4][2])
