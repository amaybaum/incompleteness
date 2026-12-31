"""Independent finite controls for first B. Run with python3 -I -B check.py."""
from itertools import product, permutations
from collections import Counter

T, M, A, U, B, W, I = range(7)
DX = (0, 0, 0, 1, 1, -1, 1)
P = ("programmable",)
LOAD = ("X", T, U)
READ = ("C", B, W)
HT = ("H", T)
CT = ("C", T, M)
D = (0, 1)
GAPS = (None, 0, 1)
# Truth table index in increasing (q,c,r) order
def kick(f, q, c, r):
    return (f >> (4*q + 2*c + r)) & 1

def sense(i=M, j=A, k=B, g="C", b=1, c=0):
    return ("S", i, j, k, g, b, c)

def act(w, code):
    op, i, *args = code
    if op == "H":
        if w[i] is not None:
            name, a, u = w[i]
            w[i] = (name, u, a)
        return
    j, = args
    if op == "X":
        w[i], w[j] = w[j], w[i]
    else:
        assert op == "C"
        if w[i] is not None and w[j] is not None:
            n, a, u = w[i]
            m, b, v = w[j]
            w[i], w[j] = (n, a, u^v), (m, b^a, v)

def collide(f, w, code, r, tile=P, undo=False):
    if tile != P:
        act(w, tile)
    elif code is not None:
        if code[0] != "S":
            act(w, code)
        else:
            _, i, j, k, g, b, c = code
            if w[i] is not None and r is not None:
                name, a, u = w[i]
                if undo and c == b:
                    act(w, (g, j, k))
                c0 = c^a if undo else c
                w[i] = (name, a, u^kick(f, a, c0, r))
                c ^= a
                if not undo and c == b:
                    act(w, (g, j, k))
                code = (*code[:-1], c)
    return code

def run(f, tiles, stream, supply, n, transverse=True):
    # Sparse representation. Every unspecified site lacks hardware and material.
    for _ in range(n):
        for x, tile in tiles.items():
            w = [stream.pop((x, j), None) for j in range(6)]
            code = stream.pop((x, I), None)
            w.append(collide(f, w, code, supply.get((x, 0)), tile))
            for j, obj in enumerate(w):
                if obj is not None:
                    stream[x, j] = obj
        stream = {(x+DX[j], j): obj for (x, j), obj in stream.items()}
        supply = {((x,z+1) if transverse else (x+1,z)): r
                  for (x,z), r in supply.items()}
    return stream, supply

def local():
    n = 0
    for g, b, c, r, f in product(("C","X"), D, D, GAPS, (0,170)):
        code = sense(0, 1, 2, g, b, c)
        for row in product(range(5), repeat=3):
            w = [None if z == 4 else (j,z//2,z%2) for j,z in enumerate(row)]
            before = w.copy()
            o = collide(f, w, code, r)
            if w[0] is None or r is None:
                assert before == w and code == o
            assert collide(f, w, o, r, undo=True) == code and w == before
            n += 1
    print("S active ports including gaps, inverse checks", n)

def baseline():
    n = 0
    for q, u, v, w, force in product(D, repeat=5):
        start = [("t",q,u), ("m",0,v), ("s",0,w), ("a",1,0)]
        x = start.copy()
        for op in [HT, CT]:
            act(x, op)
        assert x[T] == ("t",u,q^v) and x[M] == ("m",u,v)
        z = x.copy()
        act(z, HT)
        assert z[T] == ("t",q^v,u)
        for op in [HT, CT, HT]:
            act(z, op)
        assert z == start
        z = x.copy()
        for op in [("C",M,2),CT,HT]:
            act(z, op)
        assert z[T] == ("t",q^w,u) and z[2] == ("s",u,w)
        for branch in [force, u]:
            z = x.copy()
            if branch:
                act(z, ("C",3,2))
            for op in [CT,HT]:
                act(z, op)
            assert z[T] == start[T] and z[2][1] == branch
        n += 1
    print("copy, reversal, destructive, second record, forced and switched", n)

def pulse(code, timing=0, correction=False):
    core = [[CT, code, CT], [code, CT, CT], [CT, CT, code]][timing]
    return [LOAD, HT, *core, HT] + ([("C", A, T)] if correction else []) + [LOAD]

def install(stream, supply, seq, t, q, u, y, w, l, e, r):
    k = next(i for i,op in enumerate(seq) if op[0] == "S")
    for j, code in enumerate(seq):
        stream[-t-j,I] = code
    stream[-t,U] = ("t"+str(t),q,u)
    stream[-t-k,B] = ("b"+str(t),y,w)
    stream[t+k+2,W] = ("w"+str(t),l,e)
    if r is not None:
        supply[0,-t-k] = r
    return k

def solo(f,q,u,m,v,a,h,y,w,l,e,c,b,r,timing=0,correction=False):
    seq = pulse(sense(b=b,c=c), timing, correction)
    data = {(0,M): ("m",m,v), (0,A): ("a",a,h)}
    supply = {}
    k = install(data, supply, seq, 0, q, u, y, w, l, e, r)
    n = len(seq)
    s, out = run(f, {0:P, 1:READ}, data, supply, n)
    active = r is not None
    value = m ^ (u if timing == 0 else 0)
    c1 = c ^ (value if active else 0)
    gate = active and c1 == b
    cost = kick(f, value, c, r) if active else 0
    j = y ^ (a if gate else 0)
    assert s[1,U] == ("t0",q^(cost if timing == 0 else 0)^(a if correction else 0),u)
    assert s[0,A] == ("a",a,h^(w if gate else 0)^(u if correction else 0))
    assert s[0,M] == ("m",m,v^cost) and (0,T) not in s
    assert s[n-k,I] == sense(b=b,c=c1)
    assert s[n-k,B] == ("b0",j,w^e)
    assert s[k+2-n,W] == ("w0",l^j,e)
    assert out == ({(0,n-k):r} if active else {})
    return s[1,U][1:], j, s[k+2-n,W][1]

def singles():
    n = 0
    for f, r in product((0,170), GAPS):
        for row in product(D, repeat=12):
            solo(f,*row,r)
            n += 1
    print("one transfer, all visible and hidden inputs including gap", n)
    for f, timing in product((0,170), range(3)):
        hit = old = total = 0
        for q,u,v,h,w,e,r,b in product(D, repeat=8):
            pair, j, _ = solo(f,q,u,0,v,1,h,0,w,0,e,0,b,r,timing)
            correct = (j^1^b) == u
            hit += correct and pair == (q,u)
            old += correct
            total += 1
        print("d, timing, readable-old, simultaneous, total", int(f!=0),timing,old,hit,total)

def twice():
    n = 0
    for f in (0,170):
        for v,h,u,w,e,r,s,z,g,p in product(D, repeat=10):
            data = {(0,M): ("m",0,v), (0,A): ("a",1,h)}
            supply = {}
            seq = pulse(sense())
            install(data, supply, seq, 0, 0, u, 0, w, 0, e, r)
            install(data, supply, seq, 7, 1, s, 0, z, 0, g, p)
            out, _ = run(f, {0:P, 1:READ}, data, supply, 14)
            dr, dp = (r,p) if f else (0,0)
            assert out[8,U] == ("t0",dr,u) and out[1,U] == ("t7",1^dp,s)
            assert out[0,M] == ("m",0,v^dr^dp)
            assert out[0,A] == ("a",1,h^(u*w)^(s*z))
            assert out[11,B] == ("b0",u,w^e) and out[4,B] == ("b7",s,z^g)
            assert out[-9,W] == ("w0",u,e) and out[-2,W] == ("w7",s,g)
            n += 1
    print("two successive transfers with one body", n)

def routes():
    n = 0
    for f in (0,170):
        for q,u,v,w,z,e,r,b,delay in product(D, repeat=9):
            seq = pulse(sense(M,B,W,"X",b,0))
            if delay:
                seq.insert(-1, None)
            data = {(0,M): ("m",0,v), (0,U): ("t",q,u),
                    (-3,B): ("b",1,w), (3,W): ("z",0,z), (5,W): ("e",0,e)}
            for j,code in enumerate(seq):
                if code is not None:
                    data[-j,I] = code
            t = len(seq)
            out,_ = run(f, {0:P, 1:READ}, data, {(0,-3):r}, t)
            K = r if f else 0
            J = int(u == b)
            assert out[0,M] == ("m",0,v^K) and (0,T) not in out
            assert out[1,U] == ("t",q^K,u)
            assert out[3-t,W] == (("b",1,w) if J else ("z",0,z))
            assert out[t-3,B] == (("z",0,z^e) if J else ("b",1,w^e))
            assert out[5-t,W] == ("e",1^J,e)
            n += 1
    print("exchange, branch-dependent identity, ordinary and late release", n)

def moving():
    tiles = {0:("H",U), 1:("C",U,B), 2:P, 3:P, 4:("C",U,B), 5:("H",U)}
    n = 0
    for f, transverse in product((0,170), (False,True)):
        good = total = 0
        for q,u,m,v,a,h,w,y,c,b,r,z in product(D, repeat=12):
            if not transverse and r != z:
                continue
            code = sense(B,A,M,"C",b,c)
            data = {(0,U):("t",q,u),(0,B):("m",m,v),(0,I):code,
                    (2,A):("a",a,h),(2,M):("r",y,w),(3,A):("d",a,0),(3,M):("s",y,0)}
            supply = {(2,-2):r,(3,-3):z} if transverse else {(0,0):r}
            out, _ = run(f, tiles, data, supply, 6, transverse)
            first = (c^m^u)==b
            charge = (r^z) if f else 0
            assert out[6,U] == ("t",q^charge,u) and out[6,B] == ("m",m,v^charge)
            assert out[6,I] == code
            assert out[2,A] == ("a",a,h^(w if first else 0))
            assert out[2,M] == ("r",y^(a if first else 0),w)
            assert out[3,M] == ("s",y^(a if c==b else 0),0)
            if a:
                estimate = out[2,M][1]^y^1^b^c^m
                assert estimate == u
                good += out[6,U] == ("t",q,u)
                total += 1
            n += 1
        print("two crossings d, transverse, simultaneous when donor=1, total",
              int(f!=0), int(transverse), good, total)
    print("two crossings including inactive donor", n)

def graph():
    # Binary words are interleaved q0,p0,q1,p1,..., each low bit q.
    def polar(x,y):
        z = ((x >> 1) & y) ^ (x & (y >> 1))
        return (z & 0x555).bit_count() & 1
    n = 0
    for f,b,c,g in product((0,170),D,D,("X","C")):
        slices = [Counter(), Counter()]
        for x,r in product(range(64),D):
            w = [(i,(x>>(2*i))&1,(x>>(2*i+1))&1) for i in range(3)]
            op = collide(f,w,sense(0,1,2,g,b,c),r)
            y = sum((q+2*p)<<(2*i) for i,(_,q,p) in enumerate(w))
            slices[op[-1]][x+(y<<6)] += 1
        for hist in slices:
            assert len(hist)==(64 if f else 32)
            assert set(hist.values()) == ({1} if f else {2})
            base = min(hist)
            space = {x^base for x in hist}
            assert all((x^y) in space and not polar(x,y) for x,y in product(space,repeat=2))
            n += 1
    print("S graph slices, uniform affine isotropic dimensions d0=5 d1=6", n)

def classify():
    counts = Counter()
    witnesses = 0
    for f in range(256):
        bad = []
        for q,c in product(D, repeat=2):
            k = [kick(f,q,c,r) for r in D]
            if k[0] == k[1]:
                bad.append((q,c,k[0]))
            for v in D:
                dist = Counter(v^a for a in k)
                assert (dist == Counter(D)) == (k[0] != k[1])
        counts[len(bad)] += 1
        for h,c,k in bad:
            for u,r in product(D, repeat=2):
                pair, j, flag = solo(f,0,u,0,0,1,0,0,0,1^h,0,c,1^c,r,correction=k)
                assert j == u and flag == (u==h)
                if flag:
                    assert pair == (0,u)
                witnesses += 1
    print("tables by number of constant rows", sorted(counts.items()))
    print("physical flag control runs, fixed spectator p values", witnesses)

def writable():
    kinds = Counter()
    for perm in permutations(range(4)):
        # Index 2*p+r before and after
        k = tuple(sum(perm[2*p+r]//2 for r in D) for p in D)
        kinds[k] += 1
    assert kinds == Counter({(0,2):4, (2,0):4, (1,1):16})
    print("writable charge permutations by output sums for p=0,1", sorted(kinds.items()))

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    local()
    baseline()
    singles()
    twice()
    routes()
    moving()
    graph()
    classify()
    writable()
