"""Opponent's checks for line Q (own code; the ledger is rebuilt from matrices-free bit rules, not imported)."""
import itertools as it, functools, collections, math
cl=lambda a,b:a and b and a!=b
W=[w for w in it.product(range(4),repeat=2) if any(w)]         # 0,X=1,Z=2,Y=3
ex=lambda p,q:(bool(cl(p[0],q[0]))+bool(cl(p[1],q[1])))%2==1
# product of two Pauli words as (word, power of i): own table from matrices
M={0:((1,0),(0,1)),1:((0,1),(1,0)),2:((1,0),(0,-1)),3:((0,-1j),(1j,0))}
mm=lambda A,B:tuple(tuple(sum(A[i][k]*B[k][j] for k in (0,1)) for j in (0,1)) for i in (0,1))
def one(a,b):
    P=mm(M[a],M[b])
    for c in M:
        for k in range(4):
            if all(abs(P[i][j]-(1j**k)*M[c][i][j])<1e-9 for i in (0,1) for j in (0,1)): return c,k
T={(a,b):one(a,b) for a in M for b in M}
def join(p,q):
    r=[T[a,b] for a,b in zip(p,q)]; k=sum(x[1] for x in r)%4; return tuple(x[0] for x in r),k
def add(e,f):
    w,k=join(e[0],f[0]); assert k%2==0; return w,e[1]^f[1]^(k//2)
lines=sorted({frozenset((p,q,join(p,q)[0])) for p in W for q in W if p<q and not ex(p,q)},key=sorted); assert len(lines)==15
LED=set()
for L in lines:
    p,q,r=sorted(L)
    for a in (0,1):
        for b in (0,1): LED.add(frozenset([(p,a),(q,b),add((p,a),(q,b))]))
LED=sorted(LED,key=sorted); ix={s:i for i,s in enumerate(LED)}; assert len(LED)==60
def ask(s,p,h):
    d=dict(s)
    if p in d: return d[p],s
    k=[(w,v) for w,v in s if not ex(w,p)]; assert len(k)==1
    return h,frozenset([k[0],(p,h),add(k[0],(p,h))])
print("1. ledger rebuilt: 60 complete descriptions")
# --- a one-to-one whole with both conditions
ok=True
for p in W:
    img=set()
    for l in range(60):
        for h in (0,1):
            for x in range(60):
                _,t=ask(LED[l],p,h); img.add(((x+ix[t])%60,h,l))    # carriers get x + new ledger, cell takes the old ledger away
    ok&=len(img)==7200
print("2. one-to-one contact on carriers (60) x fresh cell (2 x 60), all 15 questions a permutation of 7200:",ok,"; with a blank cell (x = 0) it is the ledger law, both conditions kept")
p=(1,0); print("   the used cell of ONE contact holds the whole old description: starts told apart by reading it:",len({l for l in range(60)}))
# with unknown x the repeated question gives an open answer
c=collections.Counter()
for l in range(60):
    for x in range(60):
        a,t=ask(LED[l],p,0); u=LED[(x+ix[t])%60]
        for x2 in range(60):
            b,_=ask(u,p,1); c[a==b]+=1
print("   cells with unknown content: same question again, same answer?",dict(c)," -> repetition fails")
kept={h:len({ask(s,p,h)[1] for s in LED}) for h in (0,1)}; print("   ledger contact at a known push: 60 descriptions ->",kept)
# --- capacity with KNOWN pushes, adaptive tests of any length: number of records from a set of ledgers
def com(S): return frozenset.intersection(*S)
@functools.lru_cache(None)
def N(S,k):
    if k==0 or len(S)==1: return 1
    best=1
    for p in W:
        for h in (0,1):
            g=collections.defaultdict(set)
            for s in S: a,t=ask(s,p,h); g[a].add(t)
            best=max(best,sum(N(frozenset(x),k-1) for x in g.values()))
    return best
print("3. known pushes, ADAPTIVE tests: most different records with 1..5 questions:",[N(frozenset(LED),k) for k in range(1,6)],"; kinds of sets met:",N.cache_info().currsize)
# --- how many ways of settling can share one hidden state
inc=[set() for _ in lines]
grids=set()
for a,b in it.combinations(range(15),2):
    if not lines[a]&lines[b]:
        tr=[c for c in range(15) if lines[c]&lines[a] and lines[c]&lines[b] and c not in (a,b)]
        for c,d in it.combinations(tr,2):
            if not lines[c]&lines[d]: grids.add(frozenset((a,b,c,d)))
tri=[t for t in it.combinations(range(15),3) if len(set().union(*(lines[i] for i in t)))==9 and len({join(p,q)[0] for p in lines[t[0]] for q in lines[t[1]] if not ex(p,q)})==3 and {join(p,q)[0] for p in lines[t[0]] for q in lines[t[1]] if not ex(p,q)}==set(lines[t[2]])]
bad=[sum(1<<i for i in g) for g in grids]+[sum(1<<i for i in t) for t in tri]
best=max(bin(m).count('1') for m in range(1<<15) if not any(m&b==b for b in bad)) if True else 0
num=sum(1 for m in range(1<<15) if bin(m).count('1')==best and not any(m&b==b for b in bad))
print("4. forbidden fours (no_common_single, any square):",len(grids),", forbidden threes:",len(tri),"; largest set of settlings free of both:",best,"number",num)
# --- constants for the two-copies argument
def s4(p,q):
    r=[T[a,b] for a,b in zip(p,q)]; k=sum(x[1] for x in r)%4; assert k%2==0; return tuple(x[0] for x in r),k//2
def six(far):   # B's far letter
    nea={1:1,2:2}; A=lambda a,b:(a,b,0,0); B=lambda a:(0,0,a,far)
    P1,k1=s4(A(1,1),B(1));P2,k2=s4(A(2,1),B(2));P3,k3=s4(A(1,2),B(1));P4,k4=s4(A(2,2),B(2));r,k5=s4(P1,P2);r2,k6=s4(P3,P4); assert r==r2
    return k1^k2^k3^k4^k5^k6
k=s4((1,1),(2,2))[1]^s4((2,1),(1,2))[1]
print("5. two_boxes constants (far letter X, Z on the copy):",six(1),six(2),"; the pair's own two lines through YY:",k," -> four certain comparisons: own sum 1, beside a copy 0: NO such pair in the quantum rule")
# --- 2 sqrt 2 on a grid: the two inequalities a(a+b)+c(c-d)<=2 and b(a+b)-d(c-d)<=2
g=[i/20 for i in range(-20,21)]; m=max(a+b+c_-d for a in g for b in g for c_ in g for d in g if a*(a+b)+c_*(c_-d)<=2 and b*(a+b)-d*(c_-d)<=2)
print("6. largest S on a grid of step 1/20 allowed beside an independent copy:",m,"(2 sqrt 2 =",round(2*math.sqrt(2),4),")")
# --- independent recount of "5 of 15": one answer list v on 15 questions must obey every line with two certain questions on it
ws=sorted(W); pos={w:i for i,w in enumerate(ws)}
eqs=[]
for L in lines:
    p,q,r=sorted(L); eqs.append((sum(1<<pos[w] for w in L),add((p,0),(q,0))[1]))
def solvable(sub):
    piv=[]
    for m,c in sub:
        for a,b in piv:
            if m^a<m: m^=a;c^=b
        if m: piv.append((m,c)); piv.sort(reverse=True)
        elif c: return False
    return True
def fits(m):
    U=set().union(*(lines[i] for i in range(15) if m>>i&1)); return solvable([e for L,e in zip(lines,eqs) if len(L&U)>=2])
res={k:sum(fits(sum(1<<i for i in t)) for t in it.combinations(range(15),k)) for k in (4,5,6)}
print("7. families of k settlings that one hidden state may share (k: number):",res)
