"""Independent direct truth sets and basis response for one reciprocal meter."""
from itertools import product
from functools import reduce
from operator import xor
import json

if not __debug__:
    raise RuntimeError("run with assertions")

ring = list(range(12))
sources = ['Q','K','M','H']
parents = {'a':[0], 'b':[11], 'c':[1],
           'qa':['Q'], 'ka':['K'], 'ma':['M'], 'ha':['H'],
           'x':['a'], 'y':[0,'b','c'], 'qb':['qa'],
           'kb':['ka'], 'mb':['ma'], 'hb':['ha'],
           'ox':['x','qb','kb'], 'oy':['y','qb','mb'], 'oh':['hb'],
           'ux':['ox'], 'uy':['oy'], 'uh':['oh']}

def graph(pairs):
    edges = {}
    def link(i,j):
        assert i != j and j not in edges.setdefault(i, [])
        edges[i].append(j)
        edges.setdefault(j, []).append(i)
    for i in ring:
        link(i,(i+1)%12)
    for u in sources:
        edges[u] = []
    for label, links in pairs.items():
        for v in (label, label+'-'):
            for i in links:
                link(i,v)
    assert all(u in edges[v] for u in edges for v in edges[u])
    return edges

net = graph(parents)
ref = graph({})
edges = sum(map(len,net.values()))//2
def tick(g,qp):
    q,p = qp
    return {v:reduce(xor,(q[i] for i in g[v]),p[v]) for v in g}, q

def run(g,qp,n):
    history=[qp]
    for _ in range(n):
        nxt=tick(g,history[-1])
        assert tick(g,nxt[::-1])[::-1] == history[-1]
        history.append(nxt)
    return history

# Every raw coordinate is an independent basis direction, including both sides
# of each receiver. Compare with a second representation on the supplied stock.
N=len(net)
def basis(v,p=0):
    return 1 << (p*N+list(net).index(v))
basis0=tuple({v:basis(v,p) for v in net} for p in range(2))
def induce(qp,g):
    return tuple({i:s[i] for i in g} for s in qp)
def blank(t):
    return tuple({i: (s[i] if i in ref else 0) for i in net} for s in t)

symbolic=run(net,blank(basis0),14)
reference=run(ref,induce(basis0,ref),14)
for t in range(15):
    assert induce(symbolic[t],ref) == reference[t]
    for v in parents:
        for side in (0,1):
            assert symbolic[t][side][v]==symbolic[t][side][v+'-']
    if t>=12:
        assert reference[t]==reference[t-12]
for v,u,constant in [('x',basis(0),'K'),('y',basis(0,1),'M')]:
    expect=u ^ basis('Q') ^ basis(constant)
    assert symbolic[2][0][v]==u
    assert symbolic[3][0]['o'+v]==symbolic[4][1]['o'+v]==symbolic[4][0]['u'+v]==expect
for t in range(3):
    for s in symbolic[t]:
        assert all((s[v]&basis('Q'))==0 for v in net if v not in ('Q','qa','qa-','qb','qb-'))
assert [symbolic[t][0]['oh'] for t in range(4)]==[0,0,0,basis('H')]
assert symbolic[4][0]['uh']==basis('H')
# Imperfect loading and subsequent reentry.
noise=run(net,basis0,4)
for u in ('ox','oy'):
    for v in ('ox','oy'):
        assert bool(noise[3][0][u] & basis(v,1)) == (u!=v)
assert noise[1][0][0] & basis('a')
reread=[]
for t in range(3,15):
    reread.append([t, *[symbolic[t][0][u]==symbolic[3][0][u] for u in ('ox','oy')]])
# Cut contamination test using arbitrary perturbations to the source at tick 2.
after = run(net,tuple({i:(s[i] if i in ring else 0) for i in net} for s in basis0),2)
for v in ('x','y'):
    assert after[1][0]['o'+v] == after[2][0]['u'+v] == 0

# Direct truth sets. Each set bit is a distinct assigned trial, 13 benchmark
# coordinates first, with Q,K,M independent. No posterior or analytic readout.
D=1<<16
allbits=(1<<D)-1
def col(i):
    n=1<<i
    return allbits//((1<<n)+1)<<n
X,Y,Z,Q,K,M = [col(i) for i in (0,1,2,13,14,15)]
assert [z.bit_count() for z in (X,Y,Z,Q,K,M)]==[D//2]*6
start=({v:0 for v in net},{v:0 for v in net})
start[0].update({0:X,11:Z,'Q':Q,'K':K,'M':M,'H':allbits})
start[1][0]=Y
for i in range(1,11):
    start[1][i]=col(i+2)
hist=run(net,start,4)
assert hist[2][0]['x']==X and hist[2][0]['y']==Y
for v,expect in [('x',X^Q^K),('y',Y^Q^M),('h',allbits)]:
    assert hist[3][0]['o'+v]==hist[4][1]['o'+v]==hist[4][0]['u'+v]==expect
# Both users begin with toggles at one. The reading acts on them while
# preserving the delivered q values as p, with no feedback into the senders.
toggle=tuple(dict(s) for s in start)
for v in ('ux','uy','ux-','uy-'):
    toggle[0][v]=allbits
used=run(net,toggle,4)
for v in ('x','y'):
    assert used[4][0]['u'+v]==allbits^hist[3][0]['o'+v]
    assert used[4][1]['o'+v]==hist[3][0]['o'+v]
assert hist[2][0]['ox']==0 and hist[2][0]['oy']==X
def condition(v,t):
    return {'0':v^allbits,'1':v,'*':allbits}[str(t)]
def count(s,f):
    return (s&f).bit_count()
def entry(s,f,g):
    return [s.bit_count(),count(s,f),count(s,g),count(s,f&g)]
outx,outy = hist[3][0]['ox'],hist[3][0]['oy']
late = {}
joint = {}
for k in '01*':
    for j in (0,1):
        setting=condition(K,k)&condition(M,0)&condition(Q,j)
        for x,y in product(range(2),repeat=2):
            s=setting&condition(X,x)&condition(Y,y)
            want=(X,Y)[j]
            late[k+str(j)+str(x)+str(y)] = [s.bit_count(),count(s,allbits^want^outx),count(s,allbits^want^outy)]
assert late['0000']==[2048,2048,2048]
for q,k,m in product('01*',repeat=3):
    s=condition(K,k)&condition(M,m)&condition(Q,q)
    f=allbits^X^outx
    g=allbits^Y^outy
    joint[q+k+m]=entry(s,f,g)
    for x,y in product(range(2),repeat=2):
        assert [4*i for i in entry(s&condition(X,x)&condition(Y,y),f,g)]==joint[q+k+m]
triples=sorted({(4*a//t,4*b//t,4*c//t) for t,a,b,c in joint.values()})
assert len(triples)==11 and (4,4,4) in triples and (2,2,1) in triples
# A separate fixed affine effect, stored outside this meter, can realize any
# three-input row with a constant. Test first-hit grading and broad, exclusive
# success evidence at the level of the cube. No control law inferred.
cube=list(product(range(2),repeat=3))
def bitset(f):
    return sum(f(x,y,j)<<i for i,(x,y,j) in enumerate(cube))
rows={bitset(lambda x,y,j:(a*x)^(b*y)^(c*j)^d) for a,b,c,d in product(range(2),repeat=4)}
want=bitset(lambda x,y,j:y if j else x)
jj=bitset(lambda x,y,j:j)
def scores(ok):
    return (count(ok,255^jj),count(ok,jj))
direct=sorted({scores(255^want^row) for row in rows})
assert direct==[(0,2),(2,0),(2,2),(2,4),(4,2)]
# Superclass of arbitrary sets where each success has a witness vanishing on
# every opposite successful trial. All one-rail and multirail subsets included.
def covered(s):
    return reduce(int.__or__,(r for r in rows if not (s&r)),0)
exclusive=set()
for s in range(256):
    t=s&want
    u=s&(255^want)
    if (t&covered(u))==t and (u&covered(t))==u:
        exclusive.add(scores(s))
assert exclusive=={(a,b) for a in range(5) for b in range(5) if min(a,b)<=2}
def first(x,y,j):
    return next(r for f,r in [(x,1),(1-j,0),(y,1),(1,0)] if f)
first_grade=scores(255^want^bitset(first))
assert first_grade==(4,3)
assert all(sum(t==(y if j else x) for t in (x,x^j,y,y^j^1))==3 for x,y,j in cube)
# Prior controls and the complete cut of our meter, conditional on fixed equipment.
def rank(rows):
    pivots={}
    for x in rows:
        while x:
            k=x.bit_length()
            if k not in pivots:
                pivots[k]=x
                break
            x ^= pivots[k]
    return len(pivots)
bench = basis(0)|basis(11)|sum(basis(i,1) for i in range(11))
u9=[reference[t][0][9]&bench for t in range(12)]
u8=[reference[t][0][8]&bench for t in range(12)]
ry=basis(0,1)
assert (rank(u9),rank(u9+[ry]),rank(u9+u8))==(8,9,13)
assert u9[3]^u9[9]==basis(0) and u8[3]^u9[4]==ry
partial={}
for step in ('flip','preset'):
    w=tuple(dict(s) for s in reference[3])
    if step=='preset':
        w[0][8]=0
    trace=run(ref,w,12)
    new=u9[:3]+[trace[t][0][9]&bench for t in range(12)]
    # Fixed offset affects only constants, which do not alter rank.
    assert new[3]^new[9]==basis(0)
    partial[step]=[rank(new[:12]),rank(new[:12]+[ry])]
    assert rank(new)==(8 if step=='flip' else 9)
    assert rank(new+[ry])==9
    if step=='preset':
        assert new[4]==ry
records=[]
for t in range(15):
    rows=[slot[v]&bench for slot in symbolic[t] for v in net if v not in ref]
    records.append([t,rank(rows)])
assert records[2][1]==4
# Independent triangular delay lines. Every edge in this separate installation
# is reciprocal. Two identical chains at each parent cancel its return current.
def attach(g,a,b):
    assert b not in g.setdefault(a,[])
    g[a].append(b)
    g.setdefault(b,[]).append(a)
def pair_paths(g,z,base):
    for side in (0,1):
        last=z
        for d in range(1,15):
            v=(base,side,d)
            attach(g,last,v)
            last=v
def scanner():
    g={i:ref[i].copy() for i in ring}
    for i in (8,9):
        pair_paths(g,i,i)
    for v,look in [('X',[(9,3),(9,9)]),('Y',[(9,4),(8,3)])]:
        for side in (0,1):
            for i,t in look:
                for d in (12-t,14-t):
                    attach(g,(i,0,d),(v,side))
        pair_paths(g,(v,0),v)
    return g
sc=scanner()
for states in (start, basis0):
    initial=tuple({v:(s[v] if v in ring else 0) for v in sc} for s in states)
    actual=run(sc,initial,14)
    original=run(ref,induce(states,ref),14)
    for t in range(15):
        for s in (0,1):
            assert all(actual[t][s][i]==original[t][s][i] for i in ring)
    for i,d in product((8,9),range(1,13)):
        assert actual[12][0][(i,0,d)]==original[12-d][0][i]
    for i,v in enumerate(('X','Y')):
        for obs in (actual[13][0][(v,0)],actual[14][1][(v,0)],actual[14][0][(v,0,1)]):
            if states is start:
                assert obs==states[i][0]
            else:
                assert obs&bench==states[i][0]
sc_stats=dict(sites=len(sc),edges=sum(map(len,sc.values()))//2,degree=max(map(len,sc.values())))
print(json.dumps(dict(control='pass',scan=sc_stats,record_ranks=records,window12=partial,sites=N,edges=edges,degree=max(map(len,net.values())),
    basis_slots=2*N,trial_count=D,late=late,joint=joint,quarter_triples=triples,
    direct_cube_quarters=direct,exclusive_success_cube_quarters=sorted(exclusive),
    first_hit_quarters=first_grade,unrestricted_recurrence=reread),sort_keys=True,separators=(',',':')))
