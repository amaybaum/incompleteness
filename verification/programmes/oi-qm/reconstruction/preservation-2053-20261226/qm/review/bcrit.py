"""Independent exact finite stress tests of the three comparison notes.
From review use python3 ../meter.py other bcrit python3 bcrit.py
No solver, floats, external data, or author code.
"""
from itertools import product, permutations, combinations_with_replacement
from fractions import Fraction as Q

signs = (-1, 1)
answers = tuple(product(signs, repeat=2))
idx = range(8)

def H(i, j):
    return (-1) ** ((i & j).bit_count())

# Entries are h*sqrt(k)/2. Test 4I-k*B^T B on every ordered pair of rows/columns.
assert all(sum(H(i, j)*H(i, l) for i in idx) == 8*(j == l) for j in idx for l in idx)
witness = sum(H(i, j)**2 for i in idx for j in idx)//2
assert witness == 32 and witness**2 > 8**3
counts = []
for full, k in ((True,1), (False,2), (False,1)):
    n = sharp = 0
    for rows, cols in product(permutations(idx,2), repeat=2):
        a,b,c,d = [H(i,j) if full or max(i,j)<2 else 0 for i,j in product(rows,cols)]
        P, T, S = 4-k*(a*a+c*c), 4-k*(b*b+d*d), k*(a*b+c*d)
        assert min(P,T,P*T-S*S) >= 0
        sharp += P*T == S*S
        n += 1
    counts.append((n, sharp))
print('Walsh score', witness, 'quantum squared bound', 8**3, 'ordered blocks (all,tight)', counts)
# Verify the classical benchmark by enumerating all deterministic saturators.
strategies = [(a,b) for a,b in product(answers, repeat=2)
              if sum(H(i,j)*a[i]*b[j] for i,j in product(range(2),repeat=2)) == 2]
assert len(strategies)==8 and all(sum(a[i]*b[j] for a,b in strategies) == 4*H(i,j)
                                 for i,j in product(range(2),repeat=2))
for M,N,D in [(0,1,1),(3,4,5),(5,12,13)]:
    even = [0]*4
    odd = [0]*4
    for s,t in answers:
        row = [D**2+s*r*M**2+t*v*N**2 for r,v in answers]
        assert min(row)==0 and row[answers.index((-s,-t))]==0 and sum(row)==4*D**2
        u = even if s==t else odd
        for i,w in enumerate(row):
            u[i] += w
    assert even==odd

# Ordered ring Z[sqrt(2)] for exact crossed-order wiring probabilities.
zero = (0,0)
def sub(x,y):
    return (x[0]-y[0], x[1]-y[1])
def scale(c,x):
    return c*x[0], c*x[1]
def mul(x,y):
    a,b=x
    c,d=y
    return a*c+2*b*d,a*d+b*c
def sq(x):
    return mul(x,x)
def total(xs):
    a=b=0
    for c,d in xs:
        a+=c
        b+=d
    return a,b
def nn(x):
    a,b=x
    if a>=0:
        return b>=0 or a*a>=2*b*b
    return b>=0 and 2*b*b>=a*a

D=100
L=4*D
gains = [(5,0),(3,4),(4,3),(0,5),(0,0),(3,2)]  # units of 1/5 on ports 1,2

# 0,1 use independent Walsh sources, 2 uses the attaining block.
# Port 0 uses (1/sqrt(2),1/sqrt(2)) on both sides. All singles padded.
def step(side, setting, past, free, outcome):
    padding = bool(past) and past[0]==(-1,-1)
    h = setting+2*side+sum((i+1)*(r+2*t) for i,(r,t) in enumerate(past))
    if padding:
        h = 0
    if not past:
        port = ((0,1),(2,0))[side][setting]
    elif padding:
        port = min(free)
    else:
        port = sorted(free)[int(len(free)>1 and (past[-1][side]>0))]
    if port==0:
        i,j = (0,1+side) if not past else (h%8,(h+3)%8)
        g,l = 1,1
    else:
        i,j = ((h%8,(h+5)%8) if port==1 else (h%2,(h+1)%2))
        g,l = gains[h%len(gains)]
    r,s=outcome
    return port, ((i,g*r),(j,l*s))

def factor(p,a,b):
    c = sum(u*v*H(i,j) for i,u in a for j,v in b)
    w = ((D+c*25,0) if p==0 else (D+2*c,0) if p==1 else (D,2*c))
    assert nn(w)
    return w

raw = tuple(product(answers, repeat=3))
def paths(side,setting):
    table = {}
    for tr in raw:
        mem = {}
        nodes = [mem]
        for i,ans in enumerate(tr):
            j,w = step(side,setting,tr[:i],set(range(3))-mem.keys(),ans)
            assert j not in mem
            mem = {**mem, j:w}
            nodes.append(mem)
        # Stop branch always has the actual fallback, independent of padding.
        val = 1 if tr[0]==(-1,-1) else (tr[0][side]*tr[2][1-side]
                       if tr[1][0]*tr[1][1]>0 else tr[1][side]*tr[2][side]*tr[2][1-side])
        table[tr]=(nodes,val)
    assert len({tuple(v[0][-1]) for v in table.values()})>=2
    return table

def weight(a,b): # b can be a partial Bob transcript
    w=(D**(3-len(b)),0)
    for p in b:
        w=mul(w,factor(p,a[p],b[p]))
    return w

# Build the conditional Alice tree independently with prefix-dependent transitions.
# At depth d to go, mean numerator units are L^d, budget units L^(2d).
def forecast(alice,known,pref=()):
    if len(pref)==3:
        return (alice[pref][1],0), zero
    branches=[]
    for ans in answers:
        child = pref+(ans,)
        mem = alice[child+(answers[0],)*(3-len(child))][0][len(child)]
        j = list(mem)[-1]
        t = factor(j,mem[j],known[j]) if j in known else (D,0)
        branches.append((t,*forecast(alice,known,child)))
    assert total(t for t,m,v in branches)==(L,0)
    m = total(mul(t,e) for t,e,v in branches)
    v = scale(L,total(mul(t,w) for t,e,w in branches))
    if j not in known:
        var = sub(scale(L,total(mul(t,sq(e)) for t,e,w in branches)),sq(m))
        assert nn(var)
        v = total([v,var])
    return m,v

score=zero
n0=cuts=active=0
den=64*64*D**3
for x,y in product(range(2),repeat=2):
    A,B=paths(0,x),paths(1,y)
    full={(a,b):weight(A[a][0][-1],B[b][0][-1]) for a,b in product(raw,repeat=2)}
    n0+=sum(w==zero for w in full.values())
    assert all(total(full[a,b] for a in raw)==(64*D**3,0) for b in raw)
    forecasts={}
    for n in range(4):
        for pref in product(answers,repeat=n):
            b = pref+(answers[0],)*(3-n)
            known=B[b][0][n]
            assert all(B[k][0][n]==known for k in raw if k[:n]==pref)
            vals={}
            for a in raw:
                w=total(full[a,pref+suf] for suf in product(answers,repeat=3-n))
                vals[a]=weight(A[a][0][-1],known)
                assert w==scale(4**(3-n),vals[a]) # n=0 checks Alice marginals
            m,v=forecast(A,known)
            assert m==total(scale(A[a][1],vals[a]) for a in raw)
            assert nn(v)
            forecasts[pref]=(m,v)
    for pref,(m,v) in forecasts.items():
        if len(pref)==3:
            assert v==zero
            continue
        children=[forecasts[pref+(ans,)] for ans in answers]
        assert total(z for z,t in children)==scale(4,m)
        gain=sub(total(sq(z) for z,t in children),scale(4,sq(m)))
        cost=sub(scale(4,v),total(t for z,t in children))
        assert nn(gain) and nn(sub(cost,scale(2,gain)))
        cuts+=1
        active+=gain!=zero
    root, budget=forecasts[()]
    assert budget==sub((L**6,0),sq(root))
    e=total(scale(A[a][1]*B[b][1],w) for (a,b),w in full.items())
    score=total([score,scale(H(x,y),e)])
assert nn(sub((8*den**2,0),sq(score))) and active and n0
print('Crossed adaptive wirings',4*len(full),'leaf pairs, zeros',n0,'Bob cuts',cuts,
      'nonzero increments',active,'CHSH numerator',score,'denominator',den)

# Enumerate actual feasible cell assignments, no use of closed-form endpoints.
# u=p/d,v=q/d. Units after scaling are 1/(2*d*N).
def completions(rows,p,q,d):
    feasible = {0}
    plus,minus=[],[]
    for m,x,y in rows:
        X,Y=2*x-m,2*y-m
        plus.append(p*X+q*Y)
        minus.append(p*X-q*Y)
        M=2*d*m
        U,V=d*m+p*X,d*m+q*Y
        legal=[k for k in range(M+1) if min(U-k,V-k,M-U-V+k)>=0]
        feasible={i+j for i,j in product(feasible,legal)}
    def optimum(weights):
        return max(sum(i*j for i,j in zip(e,weights)) for e in product(signs,repeat=len(weights)))
    return feasible,optimum(plus),optimum(minus)

def tv(tables,p=1,q=1,d=1):
    assert len({tuple(map(sum,zip(*t))) for t in tables})==1
    N=sum(m for m,x,y in tables[0])
    choices=[completions(t,p,q,d) for t in tables]
    M=2*d*N
    width=min(max(z)-min(z) for z in product(*(c[0] for c in choices)))
    # max Bell in units 1/(d*N) vs TV = 2*width/M
    bell=max(a[1]+b[2] for a,b in product(choices,repeat=2))
    assert max(0,bell-M)==2*width
    return 2*width

buckets={}
for m in range(4):
    a,b=range(m+1),range(4-m)
    for x,y,u,v in product(a,a,b,b):
        buckets.setdefault((x+u,y+v),[]).append(((m,x,y),(3-m,u,v)))
menus=0
for group in buckets.values():
    for ts in combinations_with_replacement(group,3):
        tv(ts)
        menus+=1
print('All unordered triples of two-row tables of total count 3 with common marginals',menus)
for k,p,q in product(range(5),repeat=3):
    def menu(adaptive=False):
        return [[(m,m*(r==1),m*(s*r*(1 if adaptive else h)==1))
              for h,r in answers for m in [k if h==1 else 4-k]] for s in signs]
    tables=menu()
    hidden=tv(tables,p,q,4)
    stratified=sum(tv([t[i:i+2] for t in tables],p,q,4) for i in (0,2))
    adaptive=tv(menu(True),p,q,4)
    assert hidden==4*max(0,4*max(p,q)+abs(2*k-4)*min(p,q)-16)
    assert stratified==adaptive==16*max(0,p+q-4)
print('Mask grid 125, hidden/retained/adaptive TV at theta=1/2,u=v=1 -> 0,1,1')

# Compare all ways to split fixed row totals on a quarter grid. This is a
# necessary test. Check every survivor against actual equally mixed eighths.
def test_splits(f):
    for s in range(5):
        old = None
        for a,c in product(range(s+1),range(5-s)):
            p=f[a]+f[s-a]
            q=f[c]+f[4-s-c]
            if p+q==0 or (old and old[0]*q != old[1]*p):
                return False
            old=p,q
    return True
counts=[0,0]
for f in product(range(6),repeat=5):
    ok=test_splits(f)
    beta=f[0]
    if beta:
        expect=all(4*(f[i]-beta)==i*(f[4]-beta) for i in range(5))
        def ext(k):
            return 8*beta+k*(f[4]-beta)
    else:
        expect=f[4]>0 and f[1]>0 and f[2]==2*f[1] and f[3]==3*f[1]
        def ext(k):
            return 4*f[1]*k if k<8 else 8*f[4]
    assert expect==ok
    if not ok:
        continue
    counts[int(beta>0)]+=1
    for s in range(5):
        for a,c in product(range(s+1),range(5-s)):
            p=f[a]+f[s-a]
            q=f[c]+f[4-s-c]
            assert ext(s)+ext(4-s)>0 and p*ext(4-s)==q*ext(s)
print('Quarter-grid weight vectors',6**5,'survivors beta=0,beta>0',counts)
def firstrow(rows):
    z=[[w*w for w in row] for row in rows]
    return Q(sum(z[0]),sum(map(sum,z)))
f0=((1,1),(2,0))
f1=((1,1),(1,1))
tagged=tuple(tuple(Q(t,2) for t in row for _ in range(2)) for row in f0)
assert firstrow(f0)==firstrow(tagged)==Q(1,3) and firstrow(f1)==Q(1,2)
print('Quartic row probabilities before, coherent, tagged',*(firstrow(x) for x in (f0,f1,tagged)))
