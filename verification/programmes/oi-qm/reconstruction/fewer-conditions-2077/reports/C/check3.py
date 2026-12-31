# two uses of the gate with one extra turn h of cell 1 between: s = g h g h^-1 (a x y). Exact.
from fractions import Fraction as F
import random
random.seed(3)
def J(d):   # on indices 1..d-1, pairs (1,2),(3,4),..
    M=[[F(0)]*d for _ in range(d)]
    for i in range(1,d,2): M[i+1][i]=F(1); M[i][i+1]=F(-1)
    return M
def mv(M,v): return [sum(m*x for m,x in zip(r,v)) for r in M]
def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def T(A): return [list(r) for r in zip(*A)]
def gate(st,d):   # st=(al,be,X): 1,z1,z2,z1z2 fixed; x1<->x1z2; x2<->z1x2; x1x2->Jx1 Jx2
    al,be,X=st; j=J(d)
    al2=[al[0]]+[X[i][0] for i in range(1,d)]
    be2=[be[0]]+[X[0][i] for i in range(1,d)]
    Y=[[F(0)]*d for _ in range(d)]; Y[0][0]=X[0][0]
    for i in range(1,d): Y[i][0]=al[i]; Y[0][i]=be[i]
    X0=[[X[i][k] if i and k else F(0) for k in range(d)] for i in range(d)]
    Q=mm(mm(j,X0),T(j))
    for i in range(1,d):
        for k in range(1,d): Y[i][k]=Q[i][k]
    return al2,be2,Y
def loc(h,st): al,be,X=st; return mv(h,al),be,mm(h,X)
def prob(st,u,v):
    al,be,X=st; return (1+sum(x*y for x,y in zip(u,al))+sum(x*y for x,y in zip(v,be))+sum(u[i]*X[i][k]*v[k] for i in range(len(u)) for k in range(len(v))))/4
def turn(d,c,s,p,q):
    h=[[F(int(i==j)) for j in range(d)] for i in range(d)]
    h[p][p]=h[q][q]=c;h[q][p]=s;h[p][q]=-s;return h
def unit(d):
    v=[F(random.randint(-3,3)) for _ in range(d-1)]; n=sum(x*x for x in v)   # stereographic
    w=[(1-n)/(1+n)]+[2*x/(1+n) for x in v]; random.shuffle(w); return w
def e(d,i): return [F(int(k==i)) for k in range(d)]
def two(d,h,a,b):
    X=[[x*y for y in b] for x in a]
    return gate(loc(h,gate(loc(T(h),(a,b,X)),d)),d)
for d in(5,7,9):
    for c,s,t in((F(0),F(1),F(2,5)),(F(3,5),F(4,5),F(1,3)),(F(40,41),F(9,41),F(1,10))):
        h=turn(d,c,s,0,1); a=e(d,3); y=e(d,1); st=two(d,h,a,y)
        assert st[0]==a
        best=1
        for sg in(1,-1):
            u=[F(0)]*d; u[3]=-(1-t*t)/(1+t*t); u[2]=sg*2*t/(1+t*t)
            best=min(best,prob(st,u,e(d,2)))
        assert best==(2*t*t-2*t*s)/(1+t*t)/4
        print("d",d,"sin of axis turn",s,"probability",best,"=%.4f"%best)
lo=1
for _ in range(1500):
    d=3; h=turn(3,F(3,5),F(4,5),0,1); lo=min(lo,prob(two(3,h,unit(3),unit(3)),unit(3),unit(3)))
print("control d=3, lowest of 1500:",lo>=0)
# h that keeps z: J-commuting fine, others not; z->-z fine only with J->-J
def low(d,h):
    m=F(1)
    for _ in range(250):
        a=unit(d);b=unit(d);st=two(d,h,a,b)
        m=min(m,prob(st,unit(d),unit(d)),prob(st,[-x for x in a],[-x for x in b]),prob(st,[-x for x in a],b),prob(st,a,[-x for x in b]))
    return m
d=5
u1=mm(turn(d,F(3,5),F(4,5),1,2),[[F(1) if i==j else F(0) for j in range(d)] for i in range(d)])
bad=turn(d,F(0),F(1),2,3)                      # keeps z, breaks J
flipz=[[F(0)]*d for _ in range(d)]
for i,x in enumerate((-1,1,-1,1,-1)): flipz[i][i]=F(x)   # z->-z, J->-J
conj=[r[:] for r in flipz]; conj[0][0]=F(1)            # z->z, J->-J
half=[[F(int(i==j)) for j in range(d)] for i in range(d)]; half[0][0]=F(-1)   # z->-z, J->J
for n,h in(("commutes with J",u1),("keeps z, breaks J",bad),("z->-z, J->-J",flipz),("z->z, J->-J",conj),("z->-z, J->J",half)):
    print("d=5",n,"nonnegative:",low(d,h)>=0)
