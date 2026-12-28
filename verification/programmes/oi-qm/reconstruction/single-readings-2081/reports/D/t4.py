# world T with 4 numbers, turns = left multiplication by unit quaternions; exact fractions
from fractions import Fraction as F
import random, itertools
random.seed(4)
def q(a,b):
    a0,a1,a2,a3=a;b0,b1,b2,b3=b
    return (a0*b0-a1*b1-a2*b2-a3*b3,a0*b1+a1*b0+a2*b3-a3*b2,a0*b2-a1*b3+a2*b0+a3*b1,a0*b3+a1*b2-a2*b1+a3*b0)
co=lambda a:(a[0],-a[1],-a[2],-a[3]); dot=lambda a,b:sum(x*y for x,y in zip(a,b)); neg=lambda a:tuple(-x for x in a)
def ru():
    t=[F(random.randint(-3,3)) for _ in range(3)]; s=1+sum(x*x for x in t)
    r=((1-sum(x*x for x in t))/s,)+tuple(2*x/s for x in t); assert dot(r,r)==1; return r
Z=(F(1),F(0),F(0),F(0)); N=3; L=range(1,8)
def g(n,i,j,a):      # contact i->j, question a: R=left mult by a
    m=dict(n); ei,ej=1<<i,1<<j
    for v in L:
        if v&ei: m[v]=n[v^ej]
    m[ei]=q(a,m[ei]); m[ei^ej]=q(co(a),m[ei^ej]); return m
def E(n,I,u):        # mean of product of answers of cells in I
    p=F(1)
    for v in L:
        if bin(v&I).count('1')%2: 
            k=[i for i in range(N) if v==1<<i]
            p*=dot(n[v],u[k[0]] if k else Z)
    return p
def prob(n,u,s):
    t=F(0)
    for I in range(8):
        t+=(E(n,I,u) if I else 1)*(-1)**sum(1 for i in range(N) if I>>i&1 and s[i]<0)
    return t/8
def allr(n,u): return [E(n,I,u) for I in range(1,8)]
def prod(x): 
    d={v:Z for v in L}
    for i in range(N): d[1<<i]=x[i]
    return d
for _ in range(60):
    n={v:ru() for v in L}; a=ru(); u=[ru() for _ in range(3)]
    i,j=random.sample(range(3),2); m=g(n,i,j,a)
    assert g(m,i,j,a)==n                                     # undone, third cell present
    ua=list(u); ua[i]=a
    k=3-i-j
    for I in (1<<i,(1<<i)|(1<<k)): assert E(m,I,ua)==E(n,I,ua)   # b, also with third cell
    for I in (1<<k,): assert E(m,I,u)==E(n,I,u)
    assert all(prob(x,u,s)>=0 for x in(n,m) for s in itertools.product((1,-1),repeat=3))
    x=[ru() for _ in range(3)]; x[i]=a
    assert allr(g(prod(x),i,j,a),u)==allr(prod(x),u)
    y=list(x); y[i]=neg(a); y2=list(y); y2[j]=neg(x[j])
    assert allr(g(prod(y),i,j,a),u)==allr(prod(y2),u)        # record for every start
# hidden difference: (1,x,i) and (1,x,j) look alike, contact with question 1 shows it
I4=[Z,(F(0),F(1),F(0),F(0)),(F(0),F(0),F(1),F(0))]
def pair(h): d=prod([Z,I4[1],Z]); d[3]=h; return d
A,B=pair(I4[1]),pair(I4[2])
for _ in range(20):
    u=[ru() for _ in range(3)]; assert allr(A,u)==allr(B,u)
uu=[I4[1]]*3; print("after contact, question i on cell 1:",(1+E(g(A,0,1,Z),1,uu))/2,(1+E(g(B,0,1,Z),1,uu))/2)
# words with trivial exchange: tracked as left multipliers; NC test: hz=+-z only for h=+-1 (free)
def track(word):
    M={v:(v,Z) for v in L}
    for i,j,a in word:
        n=dict(M); ei,ej=1<<i,1<<j
        for v in L:
            if v&ei: n[v]=M[v^ej]
        n[ei]=(n[ei][0],q(a,n[ei][1])); n[ei^ej]=(n[ei^ej][0],q(co(a),n[ei^ej][1])); M=n
    return M
c=0; al=[Z,I4[1],I4[2],neg(I4[1])]; tr=0
for _ in range(20000):
    w=[(*random.sample(range(2),2),random.choice(al)) for _ in range(random.randint(2,8))]
    M=track(w)
    if all(M[v][0]==v for v in L):
        tr+=1; s={v:M[v][1] for v in L}
        if all(s[v] in(Z,neg(Z)) for v in L):
            sg={v:s[v][0] for v in L}; c+=1
print("words with trivial exchange",tr,"of these only signs",c)
print("ok")
