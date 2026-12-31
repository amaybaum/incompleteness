# run with OB/N38/venv/bin/python (needs pysat for one item); own code, nothing taken from CO.
import itertools,sys,time,os
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'work'))
T0=time.time(); bad=0
def rec(name,ok,info=''):
    global bad; bad+=not ok; print(('ok   ' if ok else 'BAD  ')+name,info,f'[{time.time()-T0:.0f}s]',flush=True)
class Sp:
    def __init__(s): s.p={}
    def red(s,v):
        while v:
            h=v.bit_length()-1
            if h not in s.p: return v
            v^=s.p[h]
        return 0
    def add(s,v):
        v=s.red(v)
        if v: s.p[v.bit_length()-1]=v
        return bool(v)
pc=lambda x:bin(x).count('1')
def om(p,q,n): m=(1<<n)-1; return (pc((p&m)&(q>>n))+pc((p>>n)&(q&m)))&1
def beta(p,q,n):
    m=(1<<n)-1; y=lambda r:pc((r&m)&(r>>n)); return (y(p)+y(q)+2*pc((p>>n)&(q&m))-y(p^q))%4//2
# 1 --- cocycles minus renamings, n = 2,3,4
for n,want in ((2,(15,10,5)),(3,(57,56,1)),(4,(247,246,1))):
    N=4**n; com=[[q for q in range(1,N) if q!=p and not om(p,q,n)] for p in range(N)]; ix={}
    for p in range(1,N):
        for q in com[p]:
            if p<q<p^q: ix[p,q]=len(ix)
    def bit(p,q): a=sorted((p,q,p^q)); return 1<<ix[a[0],a[1]]
    C=Sp()
    if n>2:
        for (p,q) in ix:
            for r in com[p]:
                if r>q and r!=p^q and not om(q,r,n):
                    C.add(bit(p,q)^bit(p^q,r)^bit(q,r)^bit(p,q^r)); C.add(bit(q,r)^bit(q^r,p)^bit(r,p)^bit(q,r^p))
    R=Sp()
    for p in range(1,N): R.add(sum(bit(p,q) for q in com[p] if q<p^q))
    B=sum(1<<i for (p,q),i in ix.items() if beta(p,q,n))
    cz=len(ix)-len(C.p); cb=len(R.p)
    rec(f'n={n}: lines {len(ix)}, consistent rules 2^{cz}, renamings 2^{cb} = 2^(4^n-2n-2), kinds 2^{cz-cb}; Pauli sign is no renaming',(cz,cb,cz-cb)==want and cb==4**n-2*n-2 and R.red(B)!=0)
# 2 --- without "equal tests give no sign" and without symmetry: all normalised rules on ordered compatible pairs
def full(n):
    N=4**n; pr=[(p,q) for p in range(1,N) for q in range(1,N) if not om(p,q,n)]; ix={x:i for i,x in enumerate(pr)}
    b=lambda p,q:0 if p==0 or q==0 else 1<<ix[p,q]
    C=Sp()
    for p,q in pr:
        for r in range(1,N):
            if not om(p,r,n) and not om(q,r,n): C.add(b(p,q)^b(p^q,r)^b(q,r)^b(p,q^r))
    return len(pr)-len(C.p)-(4**n-2*n-2)
a=(full(2),full(3))
rec('associativity alone: 2^20 kinds (n=2), 2^28 = quadratic polynomials in 2n+1 variables (n=3); so "a repeated test adds no sign" is needed',a==(20,28),a)
# 3 --- (c) from context memory + "compatible tests keep certain answers"
def ctxs(n):
    N=4**n; out={frozenset([0])}
    for _ in range(n): out={S|{s^r for s in S} for S in out for r in range(1,N) if r not in S and all(not om(r,x,n) for x in S)}
    return out
for n,want in ((2,15),(3,57)):
    L=sorted(map(sorted,ctxs(n))); ix={}
    ln=lambda S:sorted({tuple(sorted((p,q,p^q))) for p in S for q in S if p and q and p!=q})
    for i,S in enumerate(L):
        for l in ln(S): ix[i,l]=len(ix)
    ci={frozenset(S):i for i,S in enumerate(L)}; C=Sp()
    for i,S in enumerate(L):
        f=ln(S)                       # b_L is a renaming on L: four lines of a plane that miss a point add to 0
        for x in S:
            if x and n==3: C.add(sum(1<<ix[i,l] for l in f if x not in l))
        for r in range(1,4**n):
            if r in S: continue
            M=[s for s in S if not om(s,r,n)]; j=ci[frozenset(M)|{m^r for m in M}]
            for l in ln(M): C.add(1<<ix[i,l]^1<<ix[j,l])
    rec(f'n={n}: signs that may depend on the context, but certain answers survive compatible tests: 2^{len(ix)-len(C.p)} rules = those of (c)',len(ix)-len(C.p)==want)
# 4 --- numbers used in the short proof
E=(1,2,3); sense=lambda s:sum(s[a]>s[b] for a in range(3) for b in range(a+1,3))%2
def P(*t): # labels 1=X 2=Z 3=Y -> number
    n=len(t); return sum(((x&1)<<i)|((x>>1&1)<<(i+n)) for i,x in enumerate(t))
B={s:beta(P(1,s[0]),P(2,s[1]),2) for s in itertools.permutations(E)}
rec('Pauli sign on the six pairings: 1 exactly for pairings that keep the sense',all(B[s]==1-sense(s) for s in B))
ok=0
for a,c,d in itertools.product(E,repeat=3):
    a1,a2=[x for x in E if x!=a]; c1,c2=[x for x in E if x!=c]; d1,d2=[x for x in E if x!=d]
    pl=[(a,c,0),(a,0,d),(0,c,d),(a1,c1,d1),(a2,c2,d1),(a2,c1,d2),(a1,c2,d2)]; S={0}|{P(*t) for t in pl}
    ok+=len(S)==8 and all(x^y in S and not om(x,y,3) for x in S for y in S)
rec('the planes of the proof are contexts (27 choices)',ok==27)
# 5 --- a gate on ONE carrier: exchange of two tests (third kept), answers turned by s
def gatesum(n,x):     # all s that the rule "e" allows
    M=lambda p:(p&~(1|1<<n))|((p&1)<<n)|(p>>n&1); res=set()
    for s in itertools.product((0,1),repeat=3):
        f=lambda p:(0,s[0],s[1],s[2])[(p&1)|(p>>n&1)<<1]
        if all((x*beta(M(p),M(q),n)^x*beta(p,q,n)^f(p)^f(q)^f(p^q))==0 for p in range(1,4**n) for q in range(1,4**n) if p!=q and not om(p,q,n)): res.add(s)
    return res
g0,g1=gatesum(2,0),gatesum(2,1)
rec('exchange of X,Z on one carrier: no sign -> even number of turned answers, Pauli -> odd; half kick (1,0,0),(0,1,0) only for Pauli',g0=={s for s in itertools.product((0,1),repeat=3) if sum(s)%2==0} and g1=={s for s in itertools.product((0,1),repeat=3) if sum(s)%2==1})
# two carriers: half kicks about two axes leave 1 of the 32 kinds; mirrors leave 1 (the other)
six=list(itertools.permutations(E)); n1=n0=0
for v in itertools.product((0,1),repeat=6):
    if v[0]: continue                       # renaming turns all six
    t=dict(zip(six,v)); sw=lambda s,i,j:tuple(s[j] if k==i else s[i] if k==j else s[k] for k in range(3))
    n1+=all(t[s]^t[sw(s,i,j)]==1 for s in six for i,j in ((0,1),(0,2))); n0+=all(t[s]==t[sw(s,i,j)] for s in six for i,j in ((0,1),(0,2)))
rec('two carriers, 32 kinds: half kicks about two axes leave one kind, silent mirrors one',(n1,n0)==(1,1))
# 6 --- one pointer, carrier after carrier
from hist import solve
from quarter import read
all2=[p for p in itertools.product(range(4),repeat=2) if any(p)]; w2=[p for p in all2 if all(p)]
r3=solve(2,3,all2)[0]; r4=solve(2,4,w2)[0]
rec('record bit only, any memory of its own history in each carrier: 3 tests possible, 4 joint tests impossible',r3 is None and r4 is not None)
q=lambda u,a,b,c:read(((a,u[0]),(b,u[1])),c)
rec('quarter digit: a fresh triple of joint tests gets the Pauli sign from the two carriers alone (all 15 contexts, all orders)',all(
  ((sum(read(((p[i],0),(r[i],0)),p[i]^r[i]) if p[i] and r[i] and p[i]!=r[i] else 0 for i in (0,1)))%4==2*beta(P(*p),P(*r),2)) for p in all2 for r in all2 if p!=r and not om(P(*p),P(*r),2)))
try:
    from sat import build,Cadical153
    x=[Cadical153(bootstrap_with=build(T,w2 if T==5 else all2)[1]).solve() for T in (4,5)]
    rec('quarter digit, any memory of its own labels: 4 tests possible, 5 joint tests impossible (solver)',x==[True,False],x)
except ImportError: rec('pysat missing',False)
from oneway import closure
c=closure(); rec('pointer that carries on what it met, 1 -> 2: exact Pauli table of two carriers for sequences of any length (all reachable cases)',c==(True,960,3840),c)
best=max(sum((x[0]^x[1]^x[2])==0 if k==0 else (x[0]^y[1]^y[2],y[0]^x[1]^y[2],y[0]^y[1]^x[2])[k-1]==1 for k in range(4)) for x in itertools.product((0,1),repeat=3) for y in itertools.product((0,1),repeat=3))
rec('three carriers parted, read singly: at most 3 of the 4 settings XXX XYY YXY YYX right',best==3)
rec('rounding a quarter down/up on each carrier: every pair opposite is possible for 2 carriers, not for 3',[any(all(k[i]!=k[j] for i in range(m) for j in range(i)) for k in itertools.product((0,1),repeat=m)) for m in (2,3)]==[True,False])
print('all as expected' if not bad else f'{bad} BAD')
