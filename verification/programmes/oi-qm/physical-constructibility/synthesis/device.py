"""77-vertex calculation by pullback of binary effects on all launch slots.
No third-party dependencies. All starts covered on the indicated stocks."""
import json
from itertools import product

V = 77
T = 6
def q(i): return 1 << i
def p(i): return 1 << (V+i)
def parity(x): return x.bit_count() & 1
def sym(x,y):
    return parity((x >> V) & y) ^ parity((y >> V) & x)

def basis(rows):
    piv = {}
    for r in rows:
        while r:
            i = r.bit_length()-1
            if i not in piv:
                piv[i] = r
                break
            r ^= piv[i]
    return [piv[i] for i in sorted(piv, reverse=True)]

def red(row,b):
    for r in b:
        if row & (1 << (r.bit_length()-1)):
            row ^= r
    return row

def rank(rows): return len(basis(rows))
def gram(rows):
    return rank(sum(sym(x,y)<<j for j,y in enumerate(rows)) for x in rows)

def ix(a,u,d):
    assert 0<=a<4 and 0<=u<=1 and 1<=d<=8
    return 12+16*a+8*u+d-1

X = ix(1,0,3)
Y = ix(1,0,2)
C = ix(2,0,1)
H = ix(3,0,1)
J = 76
source = [f(i) for f in (q,p) for i in range(12)]
launch = [q(i) for i in range(1,11)] + [p(11)]
rb = basis(launch)
cmask = sum(source)
def layout(choice):
    adj = [0]*V
    def edge(i,j):
        assert i!=j and not adj[i]&q(j)
        adj[i] ^= q(j)
        adj[j] ^= q(i)
    for i in range(12):
        edge(i,(i+1)%12)
    roots = [[8],[9,ix(0,0,1)],[X,Y],[J]+[z for k,z in enumerate([X,Y]) if choice>>k&1]]
    for a in range(4):
        for u in range(2):
            for i in roots[a]:
                edge(i,ix(a,u,1))
            for d in range(1,8):
                edge(ix(a,u,d),ix(a,u,d+1))
    return adj

def pull(adj,row,t):
    # Simultaneous backward transport through q'=Dq+p, p'=q.
    for _ in range(t):
        s = (row>>V) ^ ((row&(q(V)-1))<<V)
        r = row & (q(V)-1)
        while r:
            z = r&-r
            s ^= adj[z.bit_length()-1]
            r ^= z
        row=s
    return row

def stock(full):
    rows = [q(J)]
    for a in range(4):
        for d in range(1,9 if a<2 or full else 7):
            for f in (q,p):
                rows.append(f(ix(a,0,d))^f(ix(a,1,d)))
        if a>=2:
            rows.append(q(ix(a,0,8))^p(ix(a,0,7)))
    return rows

def deployment(choice,full=False):
    adj = layout(choice)
    bare = [q((i-1)%12)^q((i+1)%12) for i in range(12)]+[0]*(V-12)
    rows = stock(full)
    assert rank(rows)==len(rows)==(67 if full else 59)
    assert gram(rows)==(4 if full else 0)
    def at(e,t): return pull(adj,e,t)
    def observed(i,t): return at(q(i),t)
    b = basis(rows)
    assert red(observed(J,T),b)==0
    errors = [observed(X,T)^q(0),observed(Y,T)^p(0)]
    assert all(red(x&cmask,rb)==0 for x in errors)
    checks = [x&~cmask for x in errors]
    assert rank(rows+checks)==len(rows)+2
    assert gram(rows+checks)==(8 if full else 4)
    assert all(gram(rows+[x])==(6 if full else 2) for x in checks+[checks[0]^checks[1]])
    assert red(observed(C,7)^observed(X,6)^observed(Y,6),b)==0
    assert red(observed(H,7)^(observed(X,6) if choice&1 else 0)^
               (observed(Y,6) if choice&2 else 0),b)==0
    for i in (C,H):
        assert not (pull(adj,q(i),1)&cmask)
        assert at(p(i),8)==observed(i,7)
        assert bool(adj[i]&q(J))==(i==H)
    for i in (X,Y):
        assert at(p(i),7)==observed(i,6)
    # Query injection q_J at the cut. Include its effect in source check.
    earliest = []
    for ready in [rows, rows+checks]:
        r = basis(ready)
        diff = next(((t,(z.bit_length()-1)%V) for t in range(1,22)
                     for z in source
                     if red(at(z,t)^pull(bare,z,t),r) or
                     (t>T and pull(adj,z,t-T)&q(J))),None)
        assert diff is None if full else (diff and diff[0]>7)
        earliest.append(diff)
    # Fixed-input truth table over all possible calibration errors.
    tables = []
    for e,f in product((0,1),repeat=2):
        score = []
        for x,y,j in product((0,1),repeat=3):
            u,v = x^e,y^f
            r = j^(u if choice&1 else 0)^(v if choice&2 else 0)
            score.append(int(r==[x,y][j])*2048)
        tables.append(dict(err=[e,f],hits_per_2048=score,misses=0,
                           joint_correct_per_2048=int(not(e or f))*2048))
    return dict(menu=choice,full=full,vertices=len(adj),edges=sum(x.bit_count() for x in adj)//2,
                degree=max(x.bit_count() for x in adj),checks=[hex(x) for x in checks],
                rank=[gram(rows),gram(rows+checks)],first_change=earliest,
                tables=tables if not full else [])

def regions():
    # Integer weights, including empty error cells. Same denominator for both axes.
    pts = 0
    projections = 0
    for d in range(1,19):
        cells = [(a,b,c,d-a-b-c) for a in range(d+1) for b in range(d-a+1)
                 for c in range(d-a-b+1)]
        pts += len(cells)
        for cap in range(d+1):
            actual={(a+b,a+c) for a,b,c,f in cells if max(a,b,c,f)<=cap}
            for x,y in product(range(d+1),repeat=2):
                feasible=(max(x,y,d-x,d-y)<=2*cap and abs(2*x-d)+abs(2*y-d)<=2*cap)
                assert feasible==((x,y) in actual)
                projections+=1
    return dict(last_denominator=d,quadruples=pts,cap_tests=projections)

if __name__ == '__main__':
    assert __debug__
    print(json.dumps(dict(cases=[deployment(a,f) for f in [False,True] for a in range(4)],
                          grid=regions()),indent=2))
