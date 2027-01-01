"""Independent bounded checks. Run with python3 -B check.py. No data files required."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict, Counter
from math import log2

bits = (0, 1)
pairs = tuple(product(bits, repeat=2))
trit = (0, 1, None)
tables = tuple(product(trit, repeat=2))
O = (0, 0, 0)
dirs = ((1,0,0), (0,1,0), (0,0,1), (-1,0,0), (0,-1,0), (0,0,-1))
left, right = (0,0,0), (20,0,0)

def shift(z, direction, distance=1):
    return tuple(x+distance*y for x,y in zip(z,direction))

def install(P, C, z, table, setting, pilot=True):
    # Physical symbols, prior (-1) and present (0) slices. Implicit background 3.
    # Make no changes after launching.
    a,b = table
    v = [3+k if k is not None else None for k in table]
    for i in (0,1):
        if v[i] is None:
            v[i] = 5 if v[1-i] == 4 else 2
    d = v[1]-v[0]
    # Special convention for both aborts
    if a is None and b is None:
        assert v == [2, 2]
    assert abs(d) <= 1
    latent = 3*(d+1)
    if a is not None and b is not None:
        delta = [b]*3+[1-a]*3
    else:
        delta = [int(i < latent) for i in range(6)]
    assert sum(delta) == latent
    C[z] = 3 + setting
    assert C[z] in range(8)
    for i,j in enumerate(dirs):
        # B_i sum = 3(v0+3)
        bval = 4 if v[0] == 5 else (v[0] if i < 3 else 3)
        P[shift(z,j)] = 6 - bval
        C[shift(z,j,2)] = 3 + delta[i]
        if pilot and i in (0,3):
            P[shift(z,j,3)] = 1

def parity_pulse(C, z=O, long=False):
    """Prepared third control, independent of the encoded table."""
    big = ((1,2,3),(1,3,3),(1,5,1),(1,6,2),(2,4,1),
           (2,3,-2),(2,6,-2),(3,5,-1),(5,6,-1))
    small = ((1,5,3),(1,6,4),(2,3,1),(5,6,-1))
    C[z] = 4 if long else 6
    for i,j,d in big if long else small:
        loc = shift(shift(z,dirs[i-1]),dirs[j-1])
        assert loc not in C
        C[loc] = 3+d

def run(P, C, points, q=8, rounded=True):
    # Backward recursion in actual levels (not deviations). Both slices used.
    cache = {}
    def cell(z,t):
        key = (z,t)
        if key not in cache:
            if t <= 0:
                val = (C if t == 0 else P).get(z,3)
            else:
                val = sum(cell(shift(z,d),t-1) for d in dirs)
                if rounded:
                    val = (val+1)//3
                val -= cell(z,t-2)
            cache[key] = val % q
        return cache[key]
    return tuple(cell(z,2) for z in points)

def ports(z):
    return (z, shift(z,dirs[0],2), shift(z,dirs[3],2))

def digit(x):
    return x - 3 if x in (3,4) else None

def check_field():
    counts = Counter()
    library = {}
    for tab in tables:
        for setting in bits:
            P,C = {},{}
            install(P,C,O,tab,setting)
            out = tuple(map(digit,run(P,C,ports(O))))
            assert out[0] == tab[setting]
            if None not in tab:
                assert out[1:] == (1-tab[1],tab[0])
                library[tab,setting] = out
                assert run(P,C,(O,),2,False)[0]^1 == 1^tab[1]^setting
                assert digit(run(P,C,(O,),8,False)[0]) is None
                counts['valid binary and matched additive controls'] += 1
            counts['rounded ternary-function settings'] += 1
    # Test partner extensions on the same actual initial state
    for ta,tb in product(tables,repeat=2):
        for x,y in pairs:
            P,C = {},{}
            install(P,C,left,ta,x)
            install(P,C,right,tb,y)
            actual = tuple(map(digit,run(P,C,ports(left)+ports(right))))
            assert actual[0] == ta[x] and actual[3] == tb[y]
            if None not in ta:
                assert actual[:3] == library[ta,x]
            if None not in tb:
                assert actual[3:] == library[tb,y]
            counts['separated pairs of ternary-function settings'] += 1
    # Expanded setting level at the original centre only.
    for tab in pairs:
        for setting in range(-3,5):
            P,C = {},{}
            install(P,C,O,tab,setting)
            k,r = divmod(setting,3)
            expected = (3+tab[int(r==1)]-k)%8
            assert run(P,C,(O,))[0] == expected
            counts['expanded centre readings'] += 1
    for tab in pairs:
        for long,pilot in product([False,True], repeat=2):
            P,C = {},{}
            install(P,C,O,tab,0,pilot)
            parity_pulse(C,long=long)
            assert run(P,C,(O,))[0] == 3+(tab[0]^tab[1])
            counts['two profiles of parity pulses with / without pilot stock'] += 1
    # Dedicated binary preparation, same support restrictions, both orientations.
    for a,setting in pairs:
        P = {dirs[0]:1^a}
        C = {O:1^setting}
        assert run(P,C,(O,),2,False)[0]^1 == a^setting
        counts['binary orientations'] += 1
    for name, count in sorted(counts.items()):
        print(name,count)

def e(a,b,x,y):
    return a[x]^b[y]^(x*y)

def classify(a,b):
    losses = {(x,y):e(a,b,x,y) for x,y in pairs}
    count = sum(losses.values())
    assert count in (1,3)
    minority = int(count==1)
    (u,v), = [s for s,val in losses.items() if val==minority]
    assert 1-u == b[0]^b[1] and 1-v == a[0]^a[1]
    return minority, u, v

def test_tables():
    seen = set()
    by_defect = defaultdict(list)
    for a,b in product(tables,repeat=2):
        n=w=0
        for x,y in pairs:
            if a[x] is None or b[y] is None:
                continue
            n += 1
            w += int(e(a,b,x,y)==0)
        assert w <= 3 and 2*w <= 2+n and w <= n
        seen.add((n,w))
        if n == 4:
            by_defect[classify(a,b)].append((a,b))
    print('all 81 local strategies, (active, winning) over four settings', sorted(seen))
    assert len(by_defect)==8 and all(len(rows)==2 for rows in by_defect.values())
    assert all(len({a[0] for a,b in rows})==2 for rows in by_defect.values())
    return by_defect

def projection(rows, predicate, f):
    ans = defaultdict(F)
    for row,p in rows:
        if predicate(*row):
            ans[f(*row)] += p
    total = sum(ans.values())
    return {k:p/total for k,p in ans.items()}

def tv(p,q):
    return sum(abs(p.get(k,0)-q.get(k,0)) for k in set(p)|set(q))/2

def check_direct():
    rows = []
    for x,a in pairs:
        for (g,h),p in zip(pairs, [F(7,10),F(3,20),F(3,20),F(0)]):
            t = (a^g,a^x^h)
            rows.append(((x,a,t),p/4))
        for y in bits:
            law = projection(rows,lambda i,j,t: i==x and j==a,lambda i,j,t:t[y])
            assert law[a^(x*y)]==F(17,20)
    for f,expected in [(lambda i,j,t:t[0],0),(lambda i,j,t:t[1],0),
                       (lambda i,j,t:t,F(2,5)), (lambda i,j,t:t[0]^t[1],F(2,5))]:
        p,q = [projection(rows,lambda i,j,t:i==x,f) for x in bits]
        assert tv(p,q)==expected
    for typ in range(3):
        acc = sum(p for (i,j,t),p in rows
                  if (t[0],t[1],t[0]^t[1])[typ]==(j,i^j,i)[typ])
        assert acc == [F(17,20),F(17,20),F(7,10)][typ]
    print('direct one-port parity TV 0 on each setting, simultaneous table and parity TV 2/5')
    print('three fixed-port accuracies 17/20 17/20 7/10, squared biases 57/50')

def check_density():
    # Bob basis Z or X. Arithmetic is over the rationals throughout.
    I=(1,0,0,1)
    Z=(1,0,0,-1)
    X=(0,1,1,0)
    def inner(E,B):
        return sum(x*y for x,y in zip(E,B))
    for x,a in pairs:
        E = tuple((i+(-1)**a*F(7,10)*(z+(-1)**x*t))/2 for i,z,t in zip(I,Z,X))
        assert E[0]+E[3]==1 and E[0]*E[3]-E[1]*E[2]==F(1,200)
        for y,b in pairs:
            B = tuple(F(i+(-1)**b*n,2) for i,n in zip(I,(Z,X)[y]))
            assert inner(E,B)/2 == (F(17,40) if a^b==x*y else F(3,40))
    print('four rational states, determinant 1/200, each joint event 17/40 or 3/40')

def entropy(ps):
    return -sum(float(p)*log2(float(p)) for p in ps if p)

def check_trade(by,s,verbose=False):
    e0 = F(3,20)
    p = [e0, F(7,20)-s/2,F(7,20)-s/2,e0+s]
    r,t = p[3]/p[1], p[0]*p[3]/(p[1]**2)
    assert 0<r<=1 and 0<t<=1
    zp,zm = t+2*r+r*r,1+t*(2*r+r*r)
    assert zp>=zm
    assert [z/zp for z in (t,r,r,r*r)] == p
    # Check the exponential normalization, including the 3-loss strategy.
    for (kind,u,v),rows in by.items():
        for a,b in rows:
            assert sum(t**e(a,b,x,y)*r**((x^u)+(y^v)) for x,y in pairs)==(zp if kind else zm)
    # Coupled launch, with common mask in the two compatible tables.
    law = []
    for x,y in pairs:
        for (du,dv),m in zip(pairs,p):
            for a,b in by[(1,x^du,y^dv)]:
                law.append(((x,y,a,b),m/8))
    assert sum(z for k,z in law)==1
    allrows = lambda *row:True
    assert set(projection(law,allrows,lambda x,y,a,b:(a,b)).values())=={F(1,8)}
    assert set(projection(law,allrows,lambda x,y,a,b:(x,y)).values())=={F(1,4)}
    for i,j in pairs:
        out = projection(law,lambda x,y,a,b:x==i and y==j,lambda x,y,a,b:(a[i],b[j]))
        assert out=={(u,v):F(17 if u^v==i*j else 3,40) for u,v in pairs}
    for k in bits:
        assert tv(*[projection(law,lambda x,y,a,b:(x,y)==(k,j),lambda x,y,a,b:a)
                    for j in bits]) == s
        assert tv(*[projection(law,lambda x,y,a,b:(x,y)==(j,k),lambda x,y,a,b:b)
                    for j in bits]) == s
    cb = tv(*[projection(law,lambda x,y,a,b:y==j,lambda x,y,a,b:(x,a[x],b)) for j in bits])
    ca = tv(*[projection(law,lambda x,y,a,b:x==i,lambda x,y,a,b:(y,b[y],a)) for i in bits])
    assert ca==cb==F(1,5)-s/2
    cost = 2-entropy(p)
    assert abs(cost-(2+float(e0)*log2(t)+float(1+s)*log2(r)-log2(zp))) < 1e-12
    if verbose:
        print('mean side TV',s,'cross-context TV',cb,'cost bits %.12f'%cost)

def check_binary_cost():
    rows = []
    for x,y in pairs:
        for h in bits:
            for loss in bits:
                c = (x|y)^loss
                a,b = (h,1-h),(h^c,1-(h^c))
                rows.append(((x,y,a,b),F(17 if loss==0 else 3,160)))
    for i,j in pairs:
        out = projection(rows,lambda x,y,a,b:x==i and y==j,lambda x,y,a,b:(a[i],b[j]))
        assert out=={(u,v):F(17 if u^v==i*j else 3,40) for u,v in pairs}
    law = projection(rows,lambda *row:True,lambda x,y,a,b:a[0]^b[0])
    assert law=={0:F(13,40),1:F(27,40)}
    print('binary orientation cost bits %.12f'%(entropy(law.values())-entropy([F(3,20),F(17,20)])))

def check_rejection(by):
    # Fair mixture of all one-loser strategies, plus Bob rejecting one column.
    rows = []
    for x,y in pairs:
        for (kind,u,v),ab in by.items():
            if kind != 1:
                continue
            for a,b in ab:
                rows.append(((x,y,a,b),F(3,7*32)))
                rows.append(((x,y,a,tuple(None if i==v else b[i] for i in bits)),F(4,7*32)))
    for i,j in pairs:
        cond = lambda x,y,a,b:x==i and y==j
        out = projection(rows,cond,lambda x,y,a,b:(a[i],b[j]))
        assert sum(out[u,v] for u,v in pairs)==F(5,7)
        assert all(out[u,v]==F(5,7)*F(17 if u^v==i*j else 3,40) for u,v in pairs)
    print('local detection mimic completion 5/7 per setting, conditional win 17/20')

if __name__ == '__main__':
    check_density()
    check_field()
    by = test_tables()
    check_direct()
    check_rejection(by)
    check_binary_cost()
    for m in range(21):
        check_trade(by,F(m,150),m in (0,10,20))
    print('checked 21 points of the exact side-TV trade. All assertions passed.')
