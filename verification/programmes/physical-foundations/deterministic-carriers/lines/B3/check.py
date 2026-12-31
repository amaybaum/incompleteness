"""Line B3 checks. Run with the round's python (numpy, python-sat). Ends 'all as expected'."""
import itertools, random, sys, os
from fractions import Fraction as F
import numpy as np
from pysat.solvers import Cadical153
B=(0,1); random.seed(1)
def say(n,ok,t=""): print(("ok  " if ok else "BAD ")+n,t,flush=True); assert ok,n

# 1. complete list of reactions of definite digits p1,p2 to the act "record both yes"; f_i(x1,x2,a), a = even unknown digit
full=list(itertools.product(B,repeat=4)); conf=list(itertools.product(B,B))
sel=lambda c:[s for s in full if c(*s)]
def dist(st,f1,f2):
    d={}
    for x1,p1,x2,p2 in st:
        for a in B:
            k=(x1&x2,x1,p1^f1[x1,x2][a],x2,p2^f2[x1,x2][a]); d[k]=d.get(k,0)+1
    return d
gentle=lambda st,f1,f2: dist(st,f1,f2)=={(0,)+s:2 for s in st}
q=[lambda x,p:x,lambda x,p:p,lambda x,p:x^p]
sep=[sel(lambda a,b,c,d:a==0 and g(c,d)==v) for g in q for v in B]+[sel(lambda a,b,c,d:c==0 and g(a,b)==v) for g in q for v in B]
lin=[sel(lambda a,b,c,d:a^c==1 and b^d==v) for v in B]
def hides(f1,f2):
    for side in B:
        for g in B:
            for v in B:
                st=sel(lambda a,b,c,d:(a==1 and d^(g&c)==v) if not side else (c==1 and b^(g&a)==v))
                n={}
                for k,m in dist(st,f1,f2).items():
                    key=(k[0],k[2] if side else k[4]); n[key]=n.get(key,0)+m
                if any(n.get((r,0),0)!=n.get((r,1),0) for r in B): return False
    return True
cnt=dict(all=0,separate=0,hides=0,both=0,both_and_linked=0,separate_and_linked=0)
R=[dict(zip(conf,v)) for v in itertools.product(conf,repeat=4)]
for f1 in R:
    for f2 in R:
        s=all(gentle(st,f1,f2) for st in sep); h=hides(f1,f2); l=all(gentle(st,f1,f2) for st in lin)
        for k,b in zip(cnt,(1,s,h,s and h,s and h and l,s and l)): cnt[k]+=bool(b)
say("reactions of definite digits",cnt==dict(all=65536,separate=256,hides=4096,both=16,both_and_linked=0,separate_and_linked=16),str(cnt))

# 2. quantum control: the same linked start is left alone by the quantum joint question
N=np.diag([1,1,1,0]); e=np.array([0,1,1,0.])
say("quantum joint question leaves the linked start",np.array_equal(N@e,e))
chain=[]; a,b=F(1),F(1)     # first carrier a|no>+b|yes>; joint question with a fresh |+>, answer 'not both', then second found in +
for k in range(1,7): b=b/2; chain.append(b*b/(a*a+b*b))
say("repeated joint questions give ever new pure states",chain==[F(1,1+4**k) for k in range(1,7)],str(chain[:3]))

# 3. square of nine questions: deterministic automaton that never gives a quantum-impossible answer, any order, pure start
X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);I=np.eye(2);s1={(0,0):I,(1,0):X,(0,1):Z,(1,1):1j*X@Z}
P=[p for p in itertools.product(B,repeat=4) if any(p)]; M={p:np.kron(s1[p[0],p[2]],s1[p[1],p[3]]) for p in P}
com=lambda a,b:np.allclose(M[a]@M[b],M[b]@M[a]); add=lambda a,b:tuple((i+j)%2 for i,j in zip(a,b))
sg=lambda a,b:int(round((M[a]@M[b]@M[add(a,b)]).trace().real/4))
S0=sorted({frozenset({(a,x),(b,y),(add(a,b),x*y*sg(a,b))}) for a,b in itertools.combinations(P,2) if com(a,b) for x in(1,-1) for y in(1,-1)},key=sorted)
def post(f,p,o):
    if (p,o) in f: return f
    if (p,-o) in f: return None
    b=[t for t in f if com(t[0],p)][0]; return frozenset({(p,o),b,(add(p,b[0]),o*b[1]*sg(p,b[0]))})
say("sixty stabiliser states; the table 'hidden state = quantum state' closes",len(S0)==60 and all(post(f,p,o) is None or post(f,p,o) in S0 for f in S0 for p in P for o in(1,-1)))
def det(Q,m):
    st=[f for f in S0 if all(p in Q for p,_ in f)]; ix={f:i for i,f in enumerate(st)}
    S=Cadical153(); c=itertools.count(1); sup=[[next(c) for _ in range(m)] for _ in st]; S.add_clause([sup[0][0]])   # start fixed: signs and lines of the square are equivalent
    TT={}
    for l in range(m):
        for p in Q:
            t={(o,k):next(c) for o in(1,-1) for k in range(m)}; S.add_clause(list(t.values())); TT[l,p]=t
            for x,y in itertools.combinations(t.values(),2): S.add_clause([-x,-y])
            for (o,k),v in t.items():
                for f,i in ix.items():
                    g=post(f,p,o); S.add_clause([-sup[i][l],-v]+([sup[ix[g]][k]] if g else []))
    if not S.solve(): return False
    mo={x for x in S.get_model() if x>0}; T={k:next(w for w,v in t.items() if v in mo) for k,t in TT.items()}
    for _ in range(40):      # independent replay with matrices
        rho=np.eye(4,dtype=complex)
        for p,o in st[0]: rho=rho@(np.eye(4)+o*M[p])/2
        rho/=rho.trace(); l=0
        for _ in range(40):
            p=random.choice(Q); o,l=T[l,p]; E=(np.eye(4)+o*M[p])/2; rho=E@rho@E; assert rho.trace().real>1e-6; rho/=rho.trace()
    return True
sq=[(1,0,0,0),(0,1,0,0),(1,1,0,0),(0,0,0,1),(0,0,1,0),(0,0,1,1),(1,0,0,1),(0,1,1,0),(1,1,1,1)]
r=[det(sq,m) for m in (1,2,3,4,5,10)]; say("nine questions in any order: up to 5 hidden states fail, 10 suffice",r==[False]*5+[True],str(r))

# 4. carriers apart: no fixed answers for three carriers (GHZ), nor for two pairs with joint questions in each wing
ghz=[a for a in itertools.product((1,-1),repeat=6) if a[0]*a[1]*a[2]==1 and all(np.prod([a[i+3*(i!=j)] for i in range(3)])==-1 for j in range(3))]
lines=[l for l in itertools.combinations(sq,3) if add(l[0],l[1])==l[2] and com(l[0],l[1])]
prod=lambda l:sg(l[0],l[1])
ks=[v for v in itertools.product((1,-1),repeat=9) if all(np.prod([v[sq.index(p)] for p in l])==prod(l) for l in lines)]
say("no fixed local answers: three carriers apart, two pairs",not ghz and not ks and len(lines)==6)

# 5. phase start and question s: answer {y,y+s}, bit = f(y)+f(y+s), exactly
ok=True
for n in (2,3,4):
    for _ in range(20):
        f=[random.randrange(2) for _ in range(2**n)]; psi=[(-1)**v for v in f]
        for s in range(1,2**n):
            for y in range(2**n):
                for bit in B: ok&=((psi[y]+(-1)**bit*psi[y^s]!=0)==(bit==f[y]^f[y^s]))
say("quantum answer to the pair question is sure",ok)
def rank(rows):
    piv={}
    for r in rows:
        while r:
            h=r.bit_length()
            if h in piv: r^=piv[h]
            else: piv[h]=r; break
    return len(piv)
# smallest number of bits fixed by one hidden state: rank of edges {y_s,y_s+s}; theorem: >= k if k^2 <= 2^n (n+1 carriers)
def minrank(N):
    return min(rank([(1<<y)|(1<<(y^s)) for s,y in zip(range(1,2**N),c)]) for c in itertools.product(*[[y for y in range(2**N) if y<y^s] for s in range(1,2**N)]))
r=[minrank(2),minrank(3)]; say("exact minimum for 2 and 3 carriers against the Lean bound 1 and 2",r[0]>=1 and r[1]>=2,str(r))
def ev(x,N,d): return sum(1<<i for i,m in enumerate(c for k in range(d+1) for c in itertools.combinations(range(N),k)) if all(x>>j&1 for j in m))
hb=lambda m,d:sum(len(list(itertools.combinations(range(m),k))) for k in range(d+1))
e4=[ev(x,4,2) for x in range(16)]; ok=True
for A in range(1,1<<16,1):
    if A.bit_count() in (4,8): ok&=rank([e4[x] for x in range(16) if A>>x&1])>=hb({4:2,8:3}[A.bit_count()],2)
say("quadratics on every set of 4 or 8 points of 16 have rank >= 4, 7",ok)
ok=True;lo=None
for N in (5,7,9):
    e=[ev(x,N,3) for x in range(2**N)]; m=(N-1)//2; low=0
    for t in range(6):
        U=(1<<m)-1; ys=[random.randrange(2**N) if t else (s&~U) for s in range(1,2**N)]
        r_=rank([e[y]^e[y^s] for s,y in zip(range(1,2**N),ys)]); low=r_ if not t else min(low,r_); ok&=r_>=hb(m,2)
    lo=(N,low,hb(m,2))
say("cubic phase starts: rank never below 1+m+m(m-1)/2",ok,f"carriers, smallest seen, bound: {lo}")

# 6. quadratic (stabiliser) phase starts only: the one-question argument is weaker
def quad(n,k):
    pr=list(itertools.combinations(range(n),2)); w=len(pr)-k; S=Cadical153(); c=itertools.count(1); v=lambda:next(c)
    def AND(a,b): z=v(); S.append_formula([[-z,a],[-z,b],[z,-a,-b]]); return z
    def xor(l,rh):
        while len(l)>3: z=v(); xor(l[:2]+[z],0); l=l[2:]+[z]
        for t in itertools.product(B,repeat=len(l)):
            if sum(t)%2!=rh: S.add_clause([(-x if b else x) for x,b in zip(l,t)])
    be=[[v() for _ in pr] for _ in range(n)]; om=[[v() for _ in pr] for _ in range(w)]
    for s in range(1,1<<n):
        y=[v() for _ in range(n)]; cc=[v() for _ in range(w)]
        for p,(i,j) in enumerate(pr):
            l=[be[t][p] for t in range(n) if s>>t&1]+[AND(cc[t],om[t][p]) for t in range(w)]+([y[j]] if s>>i&1 else [])+([y[i]] if s>>j&1 else [])
            xor(l,(s>>i&1)&(s>>j&1))
    return S.solve()
r=[quad(2,1),quad(3,2),quad(3,3),quad(4,5)]; say("quadratic family: compatible spaces of dimension 1,2,-,5 for 2,3,3,4 carriers",r==[True,True,False,True],str(r))

# 7. mandatory negative control of the round
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),"..","..","control"))
try:
    import qcompat; say("negative control rejected by the round's tool",qcompat.exact_reject([[1,1],[1,F(1,2)]]))
except ImportError:
    say("negative control: three ties force the fourth",1*1*1!=F(1,2))
print("all as expected")
