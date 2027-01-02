"""CX, own recount of C2 (exact fractions). Likeness is found here from the other side than in C2's program:
D = differences of spreads that no plan sees = the largest space inside 'total 0' that every sorted act maps into itself."""
from fractions import Fraction as F
from itertools import product, combinations
H=F(1,2)
class Ech:
    def __init__(s,n): s.n=n; s.R=[]
    def red(s,r):
        r=list(r)
        for p,b in s.R:
            if r[p]: k=r[p]; r=[x-k*y for x,y in zip(r,b)]
        return r
    def add(s,r):
        r=s.red(r); p=next((i for i,x in enumerate(r) if x),None)
        if p is None: return False
        r=[x/r[p] for x in r]; s.R=[(q,[x-b[p]*y for x,y in zip(b,r)]) for q,b in s.R]+[(p,r)]; return True
    def null(s):
        piv=dict(s.R); out=[]
        for f in range(s.n):
            if f not in piv:
                v=[F(0)]*s.n; v[f]=F(1)
                for p,b in piv.items(): v[p]=-b[f]
                out.append(v)
        return out
def go(m,mu):
    o={}
    for c,w in mu.items():
        for p,d in m.get(c,[]): o[d]=o.get(d,0)+w*p
    return {c:w for c,w in o.items() if w}
def unseen(C,maps):
    "basis of D. Start with all d of total 0; keep those whose images stay in D; repeat until nothing changes"
    n=len(C); ix={c:i for i,c in enumerate(C)}; T=Ech(n); T.add([F(1)]*n); D=T.null()
    while True:
        # combinations x of the basis D with every image again inside D, i.e. killed by T's rows
        k=len(D); E=Ech(k)
        for m in maps:
            im=[]
            for d in D:
                v=[F(0)]*n
                for c,w in go(m,{c:w for c,w in zip(C,d) if w}).items(): v[ix[c]]=w
                im.append(v)
            for _,r in T.R: E.add([sum(a*b for a,b in zip(r,v)) for v in im])
        X=E.null(); D2=[[sum(x*d[i] for x,d in zip(xs,D)) for i in range(n)] for xs in X]
        if len(D2)==len(D): return D
        D=D2; N=Ech(n)
        for d in D: N.add(d)
        T=Ech(n)
        for r in N.null(): T.add(r)
def alike(D,C,m,k):
    N=Ech(len(C))
    for d in D: N.add(d)
    return not any(N.red([m.get(c,F(0))-k.get(c,F(0)) for c in C]))
def plus(a,b): return {c:a.get(c,0)+b.get(c,0) for c in {**a,**b}}
def even(l): l=list(l); return {c:F(1,len(l)) for c in l}
print("1. SQUARE WORLD, one body")
bits=list(product((0,1),repeat=2))
X={a:{c:[(H,(c[0],d)) for d in (0,1)] for c in bits if c[0]==a} for a in (0,1)}
Z={a:{c:[(H,(d,c[1])) for d in (0,1)] for c in bits if c[1]==a} for a in (0,1)}
Y={a:{c:[(H,(c[0]^d,c[1]^d)) for d in (0,1)] for c in bits if c[0]^c[1]==a} for a in (0,1)}
R=unseen(bits,[*X.values(),*Z.values()]); R3=unseen(bits,[*X.values(),*Z.values(),*Y.values()])
S,Dd=even([(0,0),(1,1)]),even([(0,1),(1,0)])
print("   independent counts",4-len(R),"; unseen difference",[[str(x) for x in v] for v in R],"on",bits,"; {x=z} ~ {x!=z}:",alike(R,bits,S,Dd),"; with the question x+z:",4-len(R3),alike(R3,bits,S,Dd))
print("   pairs of single contents that are alike:",[(a,b) for a,b in combinations(bits,2) if alike(R,bits,{a:F(1)},{b:F(1)})],"- no lumping, so the likeness is genuine")
u=plus(go(X[0],S),go(X[1],S)); s0={(0,0):F(1)}; us=plus(go(X[0],s0),go(X[1],s0))
print("   unused X: from the even {x=z} unseen:",alike(R,bits,S,u),"; from the sharp (0,0) unseen:",alike(R,bits,s0,us))
print("2. THE LINK")
C=[(a,b,l) for a in bits for b in bits for l in (0,1)]
def ask(side,q,ans):
    m={}
    for c in C:
        b=[list(c[0]),list(c[1])]
        if b[side][q]!=ans: continue
        if c[2] and q==1: b[1-side][1]^=1
        L=[]
        for d in (0,1):
            e=[list(b[0]),list(b[1])]; e[side][1-q]=d; L.append((H,(tuple(e[0]),tuple(e[1]),0)))
        m[c]=L
    return m
A={(s,q,a):ask(s,q,a) for s in (0,1) for q in (0,1) for a in (0,1)}
st=even([((c,c),(c,c),1) for c in (0,1)])
def E(x,y,first): 
    t=F(0)
    for a in (0,1):
        for b in (0,1):
            l=[(0,x,a),(1,y,b)]; l=l if first==0 else l[::-1]; t+=(-1)**(a+b)*sum(go(A[l[1]],go(A[l[0]],st)).values())
    return t
for f in (0,1): print("   S, side",f,"first:",E(0,0,f)+E(0,1,f)+E(1,0,f)-E(1,1,f))
seen={}; todo=[st]; key=lambda m:tuple(sorted(m.items()))
seen[key(st)]=st
while todo:
    m=todo.pop()
    for a in A.values():
        v=go(a,m); t=sum(v.values())
        if t:
            v={c:w/t for c,w in v.items()}
            if key(v) not in seen: seen[key(v)]=v; todo.append(v)
Ds={s:unseen(C,[A[s,q,a] for q in (0,1) for a in (0,1)]) for s in (0,1)}
bad=mv=n=0
for m in seen.values():
    for s in (0,1):
        for q in (0,1):
            v=plus(go(A[1-s,q,0],m),go(A[1-s,q,1],m)); n+=1; bad+=not alike(Ds[s],C,m,v)
            g=lambda m:{b:sum(w for c,w in m.items() if c[s]==b) for b in bits}; mv+=g(m)!=g(v)
print("   reachable preparations",len(seen),"; unused far acts, both directions",n,"; noticed",bad,"; near spread moved in",mv)
print("   independent near counts",32-len(Ds[1]),"(of 32)")
for e in (F(1,10),F(1,2)):
    s={((c,c),(c,c),1):(1+e if c==0 else 1-e)/2 for c in (0,1)}; v=plus(go(A[0,1,0],s),go(A[0,1,1],s)); z=lambda m:sum(go(A[1,1,0],m).values())
    print("   departure",e,": chance of near Z = 0 falls by",z(s)-z(v))
print("3. ONE couple is enough: near body compared with ONE independent helper sure in both, (0,0); C2's own comparison rule")
res={}
for c,far,d1 in product((0,1),repeat=3):
    x,z=c,c^far; hx,hz=0,0; p=x^hx; z^=d1; hz^=d1; q=z^hz; res.setdefault(far,set()).add(p==q)
print("   XX and ZZ agree, by far question (0 = X, 1 = Z):",res,"; so with this comparison {x=z} and {x!=z} are told apart")
print("4. WORLD Z: is a carrier sure in X and in Z preparable by its own contacts? contact(1,2) leaves both with (q1,p2) and shows q1; turn swaps q and p")
ok=True
for w in product((0,1),repeat=8):
    c=[list(w[2*i:2*i+2]) for i in range(4)]
    def con(i,j):
        v=[c[i][0],c[j][1]]; c[i]=v[:]; c[j]=v[:]; return v[0]
    r0=con(0,1); r1=con(2,3)        # two readings with blanks of unknown content
    c[1].reverse()                   # carrier 1 now has p = r0
    con(2,1)                         # carrier 2 now has (r1, r0)
    ok&=c[2]==[r1,r0]
print("   from all 256 unknown starts carrier 2 ends with q and p equal to two recorded answers:",ok,"- averages (±1,±1) in X and Z: outside the ball")
