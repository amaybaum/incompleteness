"""Composition tests on the eight localized data contacts. Standard Python 3."""
from itertools import product
from collections import Counter
from fractions import Fraction as F
from math import log2

assert __debug__
A0,B0 = (1,4,4,0),(4,1,1,3)
A1,B1 = (3,1,1,0),(4,0,0,1)


def rearrange(r,s):
    def shift(i):
        return tuple(r[e^i] for e in range(4))
    return (r,shift(1),shift(2),s,(5,0,0,5),s,(6,0,0,6),s)


A = rearrange(A0,A1)
B = rearrange(B0,B1)


def counts(raw,x):
    # Two raw centre digits and the odd contact j=1 at w=-3.
    m,n,r = raw
    tag = (m+n)%8
    y = 2*(1-m%2)+(1-r%2)
    return A[tag][x^y],B[tag][x^y]


def examine():
    spec = sorted(sum(A,()))
    assert spec == sorted(sum(B,())) and sum(spec)==64
    cost = 5+sum((v/64)*log2(v/64) for v in spec if v)
    print("same spectrum nonzero values",Counter(v for v in spec if v),
          "local deficit",format(cost,".9f"))
    print("same tag weights",list(map(sum,A)))
    gap = []
    for x in range(4):
        p = [Counter() for i in range(3)]
        q = [Counter() for i in range(3)]
        fibres = Counter()
        variation = 0
        for z in product(range(8),repeat=3):
            a,b,c = z
            t = (a+b)%8
            e = 2*(a%2)+c%2
            fibres[t,e] += 1
            raw = ((a+1-(x>>1))%8,(b-1+(x>>1))%8,(c+1-x%2)%8)
            m,n = counts(raw,x)
            assert (m,n)==(A[t][e],B[t][e])
            variation += abs(m-n)
            for i in range(3):
                event = raw[:i]+raw[i+1:]
                p[i][event] += m
                q[i][event] += n
        assert p==q and all(sum(row.values())==1024 for row in p)
        assert len(fibres)==32 and set(fibres.values())=={16}
        gap.append(F(variation,2048))
    assert len(set(gap))==1 and gap[0]>0
    print("all three proper marginals identical per load, triple TV",gap[0])
    for t in range(8):
        a,b=A[t],B[t]
        assert sum(a)==sum(b)
        assert a[0]+a[1]==b[0]+b[1]
        assert a[0]+a[2]==b[0]+b[2]
    for table in (A,B):
        assert tuple(map(sum,zip(*table)))==(29,8,8,19)
    print("aggregate error masses 29 8 8 19 out of 64, marginal hit 37/64")


def qubit():
    # Lower witness from maximum-likelihood guesses. Supply a one-bit
    # simulation by explicitly matching tagged singlets to donor triples.
    for name,table in (("A",A),("B",B)):
        for m in (0,3):
            rows = [[(20-m)*row[e]+m*row[e^3] for e in range(4)] for row in table]
            n = sum(map(sum,rows))
            delta = max(0,sum(map(max,rows))-n//2)
            before = [x[:] for x in rows]
            need = delta
            for i,row in enumerate(rows):
                if i in (3,5,7):
                    k = min(need,row[0]-sum(row)//2)
                    assert k>=0
                    row[0] -= k
                    row[1] += k
                    need -= k
            assert need==0
            single = []
            triple = []
            for i in (3,5,7):
                q = max(0,2*rows[i][0]-sum(rows[i]))
                single += [i]*q
                rows[i][0] -= q
            for i in (0,1,2):
                row = rows[i]
                cap = min(sum(row)//3,sum(row)-2*max(row))
                take = min(len(single)-len(triple),cap)
                assert take>=0
                low = [max(0,x-(sum(row)-3*take)//2) for x in row]
                for j in range(4):
                    low[j] += min(min(row[j],take)-low[j],3*take-sum(low))
                assert sum(low)==3*take
                for j in range(4):
                    row[j] -= low[j]
                    triple += [(i,j)]*(take-low[j])
            assert len(single)==len(triple)
            sim = Counter()
            for t,(u,j) in zip(single,triple):
                for x,h in product(range(4),repeat=2):
                    # Transmit one bit, answering whether x equals h.
                    y = (t,h) if x==h else (u,h^j)
                    sim[x,y[0],x^y[1]] += 1
            for t,row in enumerate(rows):
                assert sum(row)%2==0 and sum(row)>=2*max(row)
                seq = [j for j,k in enumerate(row) for _ in range(k)]
                mid = len(seq)//2
                for a,b in zip(seq[:mid],seq[mid:]):
                    # One bit selects a coset, then sample uniformly.
                    outputs = [tuple(sorted((x^a,x^b))) for x in range(4)]
                    assert a!=b and len(set(outputs))==2
                    for x,out in enumerate(outputs):
                        for y in out:
                            sim[x,t,x^y] += 1
            for x in range(4):
                assert sum(sim[x,t,j] for t,j in product(range(8),range(4)))==n
                tv = sum(abs(sim[x,t,j]-before[t][j]) for t,j in product(range(8),range(4)))
                assert tv==2*delta
            assert F(delta,n)==(F(0) if name=="A" else (F(3,160) if m else F(3,64)))
            print(name,"mask",F(m,20),"TV",F(delta,n),"cross-tag blocks",len(single))


def site(p):
    w,i,j=p
    return (w,i%4,j%4)


def around(p):
    w,i,j=p
    return tuple(site(z) for z in
                 ((w-1,i,j),(w+1,i,j),(w,i-1,j),(w,i+1,j),(w,i,j-1),(w,i,j+1)))


contacts = tuple(site((w,-j,j)) for w in (-3,3) for j in range(4))
core = (contacts[0],contacts[1],contacts[4])


def command(p,t,q):
    w,i,j=p
    if (i+j)%4 or w not in (-4,-2,2,4):
        return 0
    h = (-1)**j
    if t==-4:
        return h
    if t==0:
        return h*(1-2*q)*(1 if w in (-4,2) else -1)
    return 0


def one_site(target,end,q):
    # Dense in the complete backward cone. The two previous slices in
    # the recurrence use the same absolute digits and no added observer.
    need = {end:{target},end-1:set()}
    for t in range(end,-3,-1):
        need.setdefault(t-1,set()).update(b for p in need[t] for b in around(p))
        need.setdefault(t-2,set()).update(need[t])
    active = tuple(p for p in contacts if p in need[-3])
    assert set(core)<=set(active)
    assert len(active)==4
    active = core+tuple(p for p in active if p not in core)
    seed = {p:3+command(p,-4,q) for p in need[-4]}
    plain = {p:3 for p in need[-3]}
    order = {t:[(p,around(p),command(p,t,q)) for p in need[t]]
             for t in range(-2,end+1)}
    delta = [[0]*8 for x in range(4)]
    lookup = {}
    for values in product(range(8),repeat=len(active)):
        z,y = seed,plain.copy()
        y.update(zip(active,values))
        for t in range(-2,end+1):
            nxt = {}
            for p,(a,b,c,d,e,f),h in order[t]:
                nxt[p] = ((y[a]+y[b]+y[c]+y[d]+y[e]+y[f]+1)//3-z[p]+h)%8
            z,y=y,nxt
        lookup[values] = y[target]
        for x in range(4):
            a,b=counts(values[:3],x)
            delta[x][y[target]] += a-b
    assert all(sum(row)==0 for row in delta)
    denominator = 1024*8**(len(active)-3)
    expected = [0]*8 if target==(-1,0,0) else [0,0,3,-2,-1,0,0,0]
    assert denominator==8192
    assert delta==[[s*v for v in expected] for s in (1,-1,-1,1)]
    print("probe (w,i,j)",target,"tick",end,"request",q,"four contacts, even-load A minus B",
          expected,"over",denominator)
    return active,lookup


def dense(active,lookup,q):
    # Reproduce the first discriminatory aperture, on a dense torus
    # with all raw drives, and independently vary the inactive contacts.
    cells = tuple(product(range(-6,7),range(4),range(4)))
    idx = {p:i for i,p in enumerate(cells)}
    def ix(w,i,j):
        return idx[(w+6)%13-6,i%4,j%4]
    nb = tuple(tuple(ix(*x) for x in around(p)) for p in cells)
    def step(p,c):
        return [((1+c[a]+c[b]+c[d]+c[e]+c[f]+c[g])//3-h)%8
                for (a,b,d,e,f,g),h in zip(nb,p)]
    c = [3+command(z,-4,q) for z in cells]
    static = step([3]*len(cells),c)
    turns = [(idx[z],command(z,0,q)) for z in cells if command(z,0,q)]
    for vals in product(range(8),repeat=4):
        x = (vals[1]+vals[3])%4
        post = dict(zip(active,vals))
        old = [3]*len(cells)
        inject = []
        for j,z in enumerate(contacts):
            i = idx[z]
            bit = (x>>1) if z[0]<0 else (x%2)
            v = (1-bit)*(-1)**z[2]
            inject.append((i,v))
            # Match each prescribed d at -3 by setting just one old digit.
            d = post.get(z,(sum(vals)+j)%8)
            old[i] = (static[i]+3+v-d)%8
        raw = step(old,c)
        for i,v in inject:
            raw[i] = (raw[i]+v)%8
        assert all(raw[idx[p]]==v for p,v in post.items())
        a,b = c,raw
        for t in range(-2,2):
            a,b = b,step(a,b)
            if t==0:
                for i,v in turns:
                    b[i] = (b[i]+v)%8
        assert b[idx[0,3,0]]==lookup[vals]
    print("dense checks",len(lookup),"request",q)


if __name__=="__main__":
    examine()
    qubit()
    for p in ((-1,0,0),(0,3,0),(0,0,1)):
        for q in (0,1):
            active,lookup = one_site(p,1,q)
            if p==(0,3,0):
                dense(active,lookup,q)
