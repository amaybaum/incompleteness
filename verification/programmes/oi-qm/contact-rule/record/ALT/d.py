# diary law. tables T[o][v], o in {0:x,1:p,2:y}^n, v in {0,1}^n; exact fractions
import itertools, random
from fractions import Fraction as F
random.seed(2)
n=4; O=list(itertools.product(range(3),repeat=n)); V=list(itertools.product((0,1),repeat=n)); h=F(1,2)
def turn(T,i,rev=1):
    U={}
    for o in O:
        q=list(o); q[i]={0:1,1:0,2:2}[o[i]]; t=T[tuple(q)]
        U[o]={v:t[v[:i]+(v[i]^rev,)+v[i+1:]] for v in V} if (o[i]==2) else dict(t)
    return U
def put(v,i,a,j,b):
    v=list(v); v[i]=a; v[j]=b; return tuple(v)
def copy(T,i,j):
    U={}
    for o in O:
        X=put(o,i,0,j,0); t=T[X] ; R={}
        for v in V:
            a,b=v[i],v[j]
            if o[i]==0 and o[j]==0: R[v]=t[put(v,i,a,j,a^b)]
            elif o[i]==0: R[v]=h*sum(t[put(v,i,a,j,c)] for c in (0,1))
            elif o[j]==0: R[v]=h*sum(t[put(v,i,c,j,c^b)] for c in (0,1))
            else: R[v]=h*h*sum(t[put(v,i,c,j,d)] for c in (0,1) for d in (0,1))
        U[o]=R
    return U
def nosig(T):
    for i in range(n):
        for o in O:
            if o[i]: continue
            for v in V:
                if v[i]: continue
                m={sum(T[o[:i]+(k,)+o[i+1:]][v[:i]+(c,)+v[i+1:]] for c in (0,1)) for k in range(3)}
                if len(m)>1: return False
    return True
def pr(a,b,oa,ob):   # strongest link: differ iff both asked p; y a coin
    if oa==2 or ob==2: return F(1,4)
    return h if (a^b)==(oa&ob) else F(0)
# cells 0,1 = side A; 2,3 = side B; two strongest links 0-2 and 1-3
start={o:{v:pr(v[0],v[2],o[0],o[2])*pr(v[1],v[3],o[1],o[3]) for v in V} for o in O}
def app(T,g): return turn(T,g[1]) if g[0]=='T' else copy(T,g[1],g[2])
def supp(g): return set(g[1:])
def push(w,g):     # reduced word, right-angled: cancel if same letter reachable through commuting ones
    w=list(w)
    for k in range(len(w)-1,-1,-1):
        if w[k]==g: return w[:k]+w[k+1:]
        if supp(w[k])&supp(g): break
    return w+[g]
def table(w):
    T=start
    for g in w: T=app(T,g)
    return T
def E(T,i,j,a,b):
    o=[0]*n; o[i]=a;o[j]=b
    return sum(p*(-1)**(v[i]^v[j]) for v,p in T[tuple(o)].items())
def S(T,i,j): return E(T,i,j,0,0)+E(T,i,j,0,1)+E(T,i,j,1,0)-E(T,i,j,1,1)
def margB(T): return {(o[2:],v[2:]):sum(T[(0,0)+o[2:]][(a,b)+v[2:]] for a in (0,1) for b in (0,1)) for o in O if o[:2]==(0,0) for v in V}
print("start S of both links",S(start,0,2),S(start,1,3),"nosignal",nosig(start))
G=[('T',i) for i in range(4)]+[('C',0,1),('C',1,0),('C',2,3),('C',3,2)]
bad=0; cnt=0
for trial in range(6):
    w=[]; 
    for step in range(7):
        g=random.choice(G); T=table(w); w2=push(w,g); U=table(w2); cnt+=1
        ok=nosig(U) and min(min(t.values()) for t in U.values())>=0
        if g[0]=='C':                     # prescribed effect on the x digits, all others in any question
            i,j=g[1:]
            for o in O:
                if o[i]==o[j]==0:
                    ok&=all(U[o][v]==T[o][put(v,i,v[i],j,v[i]^v[j])] for v in V)
        else:
            ok&= U==turn(T,g[1])
        if g[-1]<2: ok&= margB(U)==margB(T)
        ok&= table(push(w2,g))==T          # reversible
        bad+=not ok; w=w2
print("acts checked",cnt,"failures",bad)
w=[('C',0,1)]; T=table(w); print("after a copy by A: S(0,2) =",S(T,0,2),"; copy undone:",S(table(push(w,('C',0,1))),0,2))
# control: clean copy (p untouched) must give a signal: note 1 made blank
print("CONTROL clean note on a strongest link: note shows far choice:", [ (F(1) if t==0 else F(-1)) for t in (0,1)],"= average of x1*p1 for far question x / p (signal)")
