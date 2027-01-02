# one strong cell under the quantum rule; quantum cell with free y digit; real numbers; parity bound
import itertools
from fractions import Fraction as F
import sympy as sp
def par(a): return bin(a).count('1')&1
def mul(a,b): return ((a[0]+b[0]+2*par(a[2]&b[1]))%4,a[1]^b[1],a[2]^b[2])   # i^p X^x Z^z ; Z = question x, X = question p
def act(q,g):
    p,x,z=q
    if g[0]=='H':
        b=1<<g[1]; xa=x&b; za=z&b
        if xa and za: p=(p+2)%4
        x=x&~b|za; z=z&~b|xa
    elif g[0]=='S':
        b=1<<g[1]
        if x&b: p=(p+1)%4; z^=b
    else:
        c,t=g[1:]
        if x>>c&1: x^=1<<t
        if z>>t&1: z^=1<<c
    return (p,x,z)
def group(gs):
    G=[(0,0,0)]
    for g in gs: G+= [mul(h,g) for h in G]
    return frozenset(G)
def val(q,cells):       # value of string in product state; cells: dict bits->(x,p,y)
    p,x,z=q; v=F(1); ph=p
    for i,(a,b,c) in enumerate(cells):
        X=x>>i&1; Z=z>>i&1
        if X and Z: ph=(ph+3)%4; v*=c      # XZ = -i Y
        elif X: v*=b
        elif Z: v*=a
    if v==0: return F(0)
    assert ph%2==0; return v*(1-ph)
def states(n):
    G0=group([(0,0,1<<i) for i in range(n)]); seen={G0}; st=[G0]
    A=[('H',i) for i in range(n)]+[('S',i) for i in range(n)]+[('C',i,j) for i in range(n) for j in range(n) if i!=j]
    while st:
        s=st.pop()
        for g in A:
            t=frozenset(act(q,g) for q in s)
            if t not in seen: seen.add(t); st.append(t)
    return seen
B=(F(1),F(0),F(0)); W=(F(1),F(1),F(0)); R51=(F(51,100),F(51,100),F(0)); N1=(F(1),F(1),F(1))
for n in (2,3):
    ST=states(n)
    f=lambda cells:min(sum(val(q,cells) for q in s)/2**n for s in ST)
    print(n,"cells, simple outcomes",len(ST),"| least chance: strong+blank",f([W]+[B]*(n-1)),"; (1,1,1)+blank",f([N1]+[B]*(n-1)),
      "| two strong",f([W,W]+[B]*(n-2)),"| strong + (0.51,0.51,0)",f([W,R51]+[B]*(n-2)))
# link from strong cell and blank: best S over short plans of turns and copies
A=[('H',0),('H',1),('C',0,1),('C',1,0)]; Q={'x':lambda i:(0,0,1<<i),'p':lambda i:(0,1<<i,0)}
best={}
for name,cell in (('strong',W),('blank',B)):
    best[name]=(0,None)
    for l in range(5):
        for w in itertools.product(A,repeat=l):
            e=[]
            for a in 'xp':
                for b in 'xp':
                    q=mul(Q[a](0),Q[b](1))
                    for g in reversed(w): q=act(q,g)       # all acts are own inverses
                    e.append(val(q,[cell,B]))
            s=max(abs(sum(e)-2*e[k]) for k in range(4))
            if s>best[name][0]: best[name]=(s,w)
print("best S:",best)
# quantum x,p with a y digit of its own
I=sp.eye(2); Z=sp.diag(1,-1); X=sp.Matrix([[0,1],[1,0]]); K=sp.kronecker_product
q=lambda m:K(m,I); dy=K(I,Z)
C=sp.zeros(16)
for a,u,b,v in itertools.product((0,1),repeat=4): C[8*a+4*u+2*(a^b)+v,8*a+4*u+2*b+v]=1
E4=sp.eye(4); pb=lambda m:C.T*m*C
print("free-y cell: x1,x2,p2,p1,y1,y2 rules:",pb(K(q(Z),E4))==K(q(Z),E4),pb(K(E4,q(Z)))==K(q(Z),q(Z)),pb(K(E4,q(X)))==K(E4,q(X)),pb(K(q(X),E4))==K(q(X),q(X)),pb(K(dy,E4))==K(dy,E4),pb(K(E4,dy))==K(E4,dy))
s=sp.sqrt(2)/2; rho=K((I+s*Z+s*X)/2,(I+Z)/2)
print("   state x=p=0.707,y=1: averages",[sp.simplify((rho*m).trace()) for m in (q(Z),q(X),dy)],"eigenvalues",{sp.simplify(k):m for k,m in rho.eigenvals().items()})
# real numbers: strings with an even number of y stay so under turn and copy
ev=lambda q:par(q[1]&q[2])==0
print("real numbers: even-y strings closed under turn, copy:",all(ev(act((0,x,z),g))==ev((0,x,z)) for x in range(8) for z in range(8) for g in [('H',0),('C',0,1),('C',1,2),('H',2)]),"; control, phase act closed:",all(ev(act((0,x,z),('S',0)))==ev((0,x,z)) for x in range(8) for z in range(8)))
# bound from joint parities
print("|a0+a1|+|a0-a1| =",{abs(a+b)+abs(a-b) for a in (1,-1) for b in (1,-1)})
a,b,c,d=sp.symbols('a b c d')
print("identity:",sp.expand((a*a+c*c+b*b+d*d)/2+(a*b+c*d)-((a+b)**2+(c+d)**2)/2)==0)
# CONTROL for signal test: clean note on link of strength e, answers joined through the far answer
for e in (F(1),F(1,2)):
    ex={0:e*e,1:-e*e}; print("CONTROL clean note, naive joining, e",e,"note*answer average for far x / far p:",ex[0],ex[1],"signal" if ex[0]!=ex[1] else "")
