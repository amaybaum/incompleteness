"""X5: independent checks of B3. Ends 'all as expected'. Needs numpy, python-sat."""
import itertools, math, os, random, sys
import numpy as np
from fractions import Fraction as F
import sq, gauge
R=random.Random(7)
def say(n,ok,t=""): print(("ok  " if ok else "BAD ")+n,t,flush=True); assert ok,n

# 1 reactions: vectorised over all 65536 pairs; index of f = 8 bits, f(x1,x2,a)=bit 4x1+2x2+a
T=np.array([[f>>i&1 for i in range(8)] for f in range(256)],np.uint8)
f1=np.repeat(np.arange(256),256); f2=np.tile(np.arange(256),256)
def out(st):
    H=np.zeros((65536,32),np.int16)
    for x1,p1,x2,p2 in st:
        for a in (0,1):
            i=4*x1+2*x2+a; np.add.at(H,(np.arange(65536),16*(x1&x2)+8*x1+4*(p1^T[f1,i])+2*x2+(p2^T[f2,i])),1)
    return H
full=list(itertools.product((0,1),repeat=4)); S=lambda c:[s for s in full if c(*s)]
def gentle(st):
    t=np.zeros(32,np.int16)
    for s in st: t[8*s[0]+4*s[1]+2*s[2]+s[3]]=2
    return (out(st)==t).all(1)
ask=[lambda x,p:x,lambda x,p:p,lambda x,p:x^p]
sep=np.ones(65536,bool)
for g in ask:
    for v in (0,1): sep&=gentle(S(lambda x,p,y,r:x==0 and g(y,r)==v))&gentle(S(lambda x,p,y,r:y==0 and g(x,p)==v))
lin=np.ones(65536,bool)
for v in (0,1): lin&=gentle(S(lambda x,p,y,r:x^y==1 and p^r==v))
hid=np.ones(65536,bool)
for side in (0,1):
    for g in (0,1):
        for v in (0,1):
            H=out(S((lambda x,p,y,r:x==1 and r^(g&y)==v) if side==0 else (lambda x,p,y,r:y==1 and p^(g&x)==v)))
            sh=1 if side==0 else 4          # bit of the partner's p
            for rec in (0,1):
                c=[H[:,[k for k in range(32) if k>>4==rec and bool(k&sh)==b]].sum(1) for b in (False,True)]
                hid&=(c[0]==c[1])
n=[int(x.sum()) for x in (sep,hid,sep&hid,sep&hid&lin,sep&lin)]
say("reaction list 256, 4096, 16, 0, 16",n==[256,4096,16,0,16],str(n))

# 2 Theorem 1 without 'rich': label = the start itself; all other hypotheses hold, conclusion fails
Om=list(itertools.product(range(3),*[(0,1)]*5)); act=lambda h:h if h[0]<2 else (2,h[1],h[2],h[3],h[5],h[4])   # (label,x1,x2,p1,p2,e)
A=lambda u:[h for h in Om if h[0]==0 and h[2]==0 and h[3]==u]; Lk=lambda v:[h for h in Om if h[0]==1 and h[1]!=h[2] and h[3]^h[4]==v]
C=lambda w:[h for h in Om if h[0]==2 and h[1]==1 and h[4]==w]
ok=all(act(act(h))==h for h in Om) and all(act(h)[3]==u for u in (0,1) for h in A(u)) and all(act(h)[3]^act(h)[4]==v for v in (0,1) for h in Lk(v))
left=[act(h)[4] for h in C(0) if h[2]==0]
say("definite digits, true comparison, gentle, reversible: p2 open once starts carry a label",ok and left.count(0)==left.count(1)>0)

# 3 the pair question by neighbour contacts: controlled flips from carrier 0, then its x-question
ok=True
for N in (2,3,4):
    d=2**N; f=[R.randrange(2) for _ in range(d)]; psi=np.array([(-1.)**v for v in f])/d**.5
    for s in range(d//2,d):            # carrier 0 = top bit, s_0=1
        t=s^(d//2); phi=np.zeros(d)
        for y in range(d): phi[y^t if y>>(N-1)&1 else y]+=psi[y]
        lo,hi=phi[:d//2],phi[d//2:]
        for bit,amp in ((0,lo+hi),(1,lo-hi)):
            for y in range(d//2): ok&=(abs(amp[y])>1e-9)==(bit==f[y]^f[y^s])
say("pair question = one row of controlled flips + one single-carrier question",ok)

# 4 forest and rank bounds behind the version with errors
def rank(rows):
    piv={}
    for r in rows:
        while r:
            h=r.bit_length()
            if h in piv: r^=piv[h]
            else: piv[h]=r; break
    return len(piv)
ok=True
for N in (3,4,5,6):
    n=N-1
    for _ in range(150):
        Sg=R.sample(range(2**n,2**N),R.randint(1,2**n)); few=R.sample(range(2**n),R.randint(1,2**n))
        r=rank([(1<<y)|(1<<(y^s)) for s in Sg for y in [R.choice(few)]]); ok&=r*r>=len(Sg)
say("any set of questions with any answers: rank >= sqrt(number of questions)",ok)
def downs(n):
    if n==0: return [0,1]
    p=downs(n-1); h=1<<(n-1); return [a|(b<<h) for a in p for b in p if b&~a==0]
H=lambda m,d:sum(math.comb(m,k) for k in range(d+1))
D=downs(5); low=[sum(1<<x for x in range(32) if x.bit_count()<=d) for d in range(6)]; ok=True
for w in D:
    c=w.bit_count()
    if c: ok&=all((w&low[d]).bit_count()>=H(c.bit_length()-1,d) for d in (1,2,3))
say("all 7581 down-sets on five points: at least C(m,<=d) small members if size >= 2^m",ok and len(D)==7581)
def ev(x,N,d): return sum(1<<i for i,m in enumerate(c for k in range(d+1) for c in itertools.combinations(range(N),k)) if all(x>>j&1 for j in m))
ok=True; tight=99
for N in (5,7,8):
    n=N-1; e=[ev(x,N,3) for x in range(2**N)]
    for t in range(60):
        Sg=R.sample(range(2**n,2**N),2**(n-1)); h=n//2
        pts=[(s&((1<<n)-1)&~((1<<h)-1)) if t%2 else R.randrange(2**N) for s in Sg]
        r=rank([e[y]^e[y^s] for y,s in zip(pts,Sg)]); m=(N-2)//2; ok&=r>=H(m,2); tight=min(tight,r-H(m,2))
say("cubic starts, any half of the questions: rank >= 1+m+m(m-1)/2, m=floor((N-2)/2)",ok,f"smallest surplus {tight}")

# 5 tables
h2=lambda p:1. if p>=.5 else 0. if p<=0 else -p*math.log2(p)-(1-p)*math.log2(1-p)
ts=[1.05,1.1,1.2,4/3,1.5,1.75,2,2.5,3,4,6,8,12,16,24]
allf=lambda N,e:max(((1-1/t)*2.**(N-1))**.5*(1-h2(t*e)) for t in ts) if e else 2**((N-1)/2)
def low_(N,d,e): return max((1-h2(t*e))*H(int((math.log2(1-1/t)+N-1)/2+1e-9),d-1) for t in ts if math.log2(1-1/t)+N-1>=0)
first=lambda g:next(N for N in range(2,10**6) if g(N))
t0=[first(lambda N:math.isqrt(2**(N-1))>b*N) for b in (1,100,10**6)]
t1=[first(lambda N:allf(N,.01)>b*N) for b in (1,100,10**6)]; t10=[first(lambda N:allf(N,.1)>b*N) for b in (1,100,10**6)]
say("table b|N exact 7,24,53; at 1% and 10% error",t0==[7,24,53],f"{t0} {t1} {t10}")
def cheapest(b,e=.01):
    best=None
    for d in range(3,9):
        N=first(lambda N:low_(N,d,e)>b*N) ; c=sum(math.comb(N,k) for k in range(1,d+1))
        if best is None or c<best[2]: best=(d,N,c)
    return best
print("    b, (degree, carriers, contacts) with 1% error:",[(b,cheapest(b)) for b in (1,5,10,100)], "cubic only:",[(b,first(lambda N:low_(N,3,.01)>b*N)) for b in (1,10,100)])

print("    same with 10% error:",[(b,cheapest(b,.1)) for b in (1,5,10,100)])
# a memory that is enough for the pair question: f on two half-size sets
ok=True
for N in (4,5,6):
    lo=(1<<(N//2))-1; f=[R.randrange(2) for _ in range(2**N)]; store={y:f[y] for y in range(2**N) if y&lo==y or y&~lo==y}
    ok&=len(store)==2**(N//2)+2**(N-N//2)-1 and all(store[s&lo]^store[s&~lo]==f[s&lo]^f[(s&lo)^s] for s in range(1,2**N))
say("2^(N/2)+2^(N/2)-1 stored bits answer every pair question: bound sharp up to a factor 3",ok)
def kwb(n): return n+sum(math.log2(2**j+1) for j in range(1,n+1))-math.log2(5)-(n-2)*math.log2(3)
r=[first(lambda N:kwb(N)>b*N) for b in (1,10,100,1000)]
say("published stabiliser bound (exact chances): carriers where b bits each fail",r[2]<=202,str(r))

# 6 square: my own encoding
r=[bool(sq.solve(m,*sq.small(False))[0]) for m in (2,3)]+[bool(sq.solve(m,*sq.small(True))[0]) for m in (3,4)]+[bool(sq.solve(m,sq.full_start(),sq.full_known,sq.full_step)[0]) for m in (4,5)]
say("fewest hidden states: 3 (stretches), 4 (with repeats), more than 5 (every order)",r==[False,True,False,True,False,False])
T,m=sq.renumber(sq.TEN); fixed=lambda T:bool(sq.solve(m,sq.full_start(),sq.full_known,sq.full_step,fix=T)[0]); bad=dict(T); bad[3,(1,1)]=(1-T[3,(1,1)][0],T[3,(1,1)][1])
say("control: the encoding with its numbering rule accepts the ten-state memory and refuses an altered one",m==10 and fixed(T) and not fixed(bad))
say("a ten-state memory for every order, replayed",sq.replay(sq.TEN,sq.full_start(),sq.full_known,sq.full_step,2000))

# 7 the nine-cell rule, against matrices, exactly
import nine; nine.check(say)
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),"..","..","control")); import qcompat
say("the round's negative control is rejected by the round's tool",qcompat.exact_reject([[1,1],[1,F(1,2)]]))
print("all as expected")
