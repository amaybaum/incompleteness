"""Independent exact integer audit of the reduced trit comparisons.
All array entries are numerator units with one denominator per original wire.
"""
from itertools import combinations, product
from math import prod
from collections import Counter
from fractions import Fraction

Z = range(3)
P = tuple(product(Z, repeat=2))
origin = (0, 0)
point = {a: int(a == origin) for a in P}
values = lambda w: tuple(w[a] for a in P)

def signed(a):
    return {b: -2 if b == a else 1 for b in P}

def minus(a,b):
    return (a-b)%3

def plus(a,b):
    return (a+b)%3

def dual_check(g,h):
    assert len(g)==len(h)
    for i,row in enumerate(g):
        for j,dual in enumerate(h):
            assert sum(x*y for x,y in zip(row,dual))%3 == int(i==j)

D = ((1,-1),(-1,-1)), ((-1,1),(1,1))
T = ((1,1,1),(0,0,1),(1,-1,0)), ((-1,-1,0),(1,1,1),(-1,1,0))
X = ((1,0),(-1,1)), ((1,1),(0,1))
Y = X[::-1]
# Order used by the tree is branch first, probe last.
C = ((-1,1),(1,0)), ((0,1),(1,1))
for g,h in D,T,X,Y,C:
    dual_check(g,h)
print("D,T,X,Y,C duality passed")

def mat(g,w):
    return tuple(sum(x*y for x,y in zip(row,w))%3 for row in g)

def seed(w,pair):
    g,h = D if pair else T
    out = Counter()
    fail = Counter()
    for words in product(P,repeat=len(g)):
        a,b = zip(*words)
        x,y = mat(g,a), mat(h,b)
        weight = prod(w[p] for p in words)
        if pair:
            out[x[0],y[0]] += weight
        elif (x[0],y[1]) == origin:
            out[x[2],y[2]] += weight
        else:
            fail[x[0],y[1]] += weight
    assert sum(out.values())+sum(fail.values()) == sum(w.values())**len(g)
    return out,fail

def primitive_four(w,v):
    slots = Counter()
    fail = Counter()
    count = Counter()
    for a,b,c,d in product(P,repeat=4):
        weight = w[a]*w[b]*w[c]*v[d]
        xsum,ysum = (sum(e)%3 for e in zip(a,b,c))
        if (xsum,ysum) != origin:
            fail[xsum,ysum] += weight
            count["failed"] += 1
            continue
        x,y = minus(a[0],b[0]), minus(b[1],a[1])
        offset = minus(d[0],x), plus(d[1],y)
        count[offset] += 1
        slots[offset] += weight
    assert count["failed"] == 5832 and all(count[k]==81 for k in P)
    assert sum(slots.values())+sum(fail.values()) == sum(w.values())**3*sum(v.values())
    return slots,fail

for pos in P:
    v = signed(pos)
    pair, _ = seed(v,True)
    triple, tfail = seed(v,False)
    assert values(pair) == (12,3,3,3,3,3,3,3,3)
    assert values(triple) == (0,)*9
    forward, ff = primitive_four(point,v)
    reverse, rf = primitive_four(v,point)
    assert values(forward)==values(v)
    assert values(reverse)==(0,)*9
    assert ff.total()==0 and rf.total()==216
    print("signed at",pos, "forward /6", values(forward), "reverse /216", values(reverse),
          "prefix failures by nonzero sums /216", tuple(rf[k] for k in P[1:]))
print("Four-input atoms per order and position: 6,561 = 5,832 prefix failures + 9 * 81 terminal fibres")

def cross(u,v,y=False,offset=0):
    g,h = Y if y else X
    out = Counter()
    for a,b in product(P,repeat=2):
        i,j = mat(g,(a[0],b[0])),mat(h,(a[1],b[1]))
        if (j[1] if y else i[1])==offset:
            out[i[0],j[0]] += u[a]*v[b]
    return out

def cmp(u,v):
    g,h = C
    out = Counter()
    for a,b in product(P,repeat=2):
        x,y = mat(g,(a[0],b[0])),mat(h,(a[1],b[1]))
        out[x[0],y[1]] += u[a]*v[b]
    return out

def nested(w,v,terms):
    # Independent literal fibre sums on two agreement blocks, and on the fresh probe.
    total = Counter()
    for (n,s,k),(m,t,l) in product(terms, repeat=2):
        c = p = 0
        for i,j in P:
            xprobe = (i+j)%3
            for ys in product(Z,repeat=n+m):
                a,b = sum(ys[:n]),sum(ys[n:])
                if (a+s-b-t)%3: continue
                c += 1
                p += (prod(w[i,y] for y in ys[:n]) * prod(w[j,y] for y in ys[n:])
                      * v[xprobe,(-a-s)%3])
        assert c == 3**(n+m+1)
        total[n+m+1] += k*l*p
    # By contrast, iterate the actual two-wire contacts on the intermediate sum.
    z = Counter()
    for n,s,k in terms:
        u = w
        for _ in range(n-1):
            u = cross(u,w)
        for i,j in P:
            z[i,(j+s)%3] += k*u[i,j]
    direct = sum(total.values())
    assert direct == cmp(cross(z,z,True),v)[origin]
    return dict(sorted(total.items())),direct

w = dict(zip(P,(5,0,0,1,1,-1,1,-1,1)))
totals,p = nested(w,signed(origin),((1,0,4),(2,1,2),(2,-1,2),(3,0,1)))
assert tuple(totals.values())==(-512,256,-3352,3280,-33728) and p == -34056
print("Archived 16 products by widths in numerator units",totals,"sum",p,"scaled by 1/(6*7^6)",Fraction(p,6*7**6))
d,_ = seed(w,True)
a,b,c = (d[1,j] for j in Z)
nm = (a-c)**2-(a-c)*(b-c)+(b-c)**2
totals,p = nested(d,w,((1,0,nm),(2,1,2),(2,-1,2),(3,0,1)))
print("Homogeneous Generated check: D seeds, filter e=0 f=2 nm=",nm,
      "two separate branches Y2 then compare W at (0,0).")
print("Contributions by original width in numerator units",{2*k-1:v for k,v in totals.items()},"sum",p)
assert len(totals)==5

# A reduced mixed probe with nontrivial X and Y widths and a signed comparison.
w = dict(zip(P,(5,1,0,0,2,0,0,0,1)))
v = signed((2,1))
u,_ = seed(w,False)
xx = cross(u,u)
via_matrices = cmp(cross(xx,xx,True),v)
raw = Counter()
for a,b,c,d in product(P,repeat=4):
    if a[0]!=b[0] or c[0]!=d[0] or (a[1]+b[1]-c[1]-d[1])%3: continue
    for x,y in P:
        raw[(x-a[0]-c[0])%3,(y+a[1]+b[1])%3] += u[a]*u[b]*u[c]*u[d]*v[x,y]
assert values(raw)==values(via_matrices)
print("13-input mixed probe, W=(5,1,0,0,2,0,0,0,1)/9, V at (2,1), n=m=2")
print("All terminal numerators",values(raw),"denominator",6*9**12)

# Cell residual, with the signed counter-control retained.
lines = [tr for tr in combinations(P,3) if all(sum(q)%3==0 for q in zip(*tr))]
assert len(lines)==12
for label,table in (("ordinary",w),("signed positive determinant control",dict(zip(P,
      (1730,-742,-742,1215,-21,-21,2039,1421,1421))))):
    m=sum(table.values())
    p2=sum(x*x for x in table.values())
    p3=sum(x**3 for x in table.values())
    L=sum(prod(table[x] for x in tr) for tr in lines)
    residual=sum(prod(table[x] for x in tr) for tr in combinations(P,3) if tr not in lines)
    assert m**3-3*m*p2+2*p3-6*L==6*residual
    print(label, "unit 1-3 S2",Fraction(m*m-3*p2,m*m),"det",Fraction(3*L-p3,m**3),
          "noncollinear sum",Fraction(residual,m**3))
    if label.startswith("signed"):
        assert m*m<3*p2 and 3*L>p3

# Stronger inverse-direction control. Do not discard nonzero prefix atoms.
for pos in P:
    v = signed(pos)
    by_prefix = Counter()
    for a,b,c in product(P,repeat=3):
        x,y = zip(a,b,c)
        p,q = mat(T[0],x),mat(T[1],y)
        by_prefix[(p[0],q[1]),(p[2],q[2])] += v[a]*v[b]*v[c]
    for h in P:
        for i,j in P:
            d = i,(-j)%3
            expected = 9 if h != origin and d in {origin,h,((-h[0])%3,(-h[1])%3)} else 0
            assert by_prefix[h,(i,j)] == expected
    assert by_prefix.total()==216
    # Compare all terminal values and *all* prefixes in each order, on fresh words.
    for A,B in ((v,point),(point,v)):
        out = Counter()
        for a,b,c,d in product(P,repeat=4):
            x,y = zip(a,b,c)
            p,q = mat(T[0],x),mat(T[1],y)
            i = mat(C[0],(p[2],d[0]))[0]
            j = mat(C[1],(q[2],d[1]))[1]
            out[(p[0],q[1]),(i,j)] += A[a]*A[b]*A[c]*B[d]
        assert len(out)==81
        if A is v:
            assert sorted(out.values()) == [0]*57 + [9]*24 and out.total()==216
        else:
            assert sorted(out.values()) == [-2]+[0]*72+[1]*8 and out.total()==6
print("For every signed cell, all 81 four-wire outcomes per order. Reverse 57 zeros, 24 times 9/216. Forward 72 zeros, eight times 1/6, one -2/6.")
