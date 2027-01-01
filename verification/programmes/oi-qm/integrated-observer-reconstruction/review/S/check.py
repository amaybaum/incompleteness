"""Independent finite checks. Python 3 with assertions, no author imports."""
from fractions import Fraction as F
from itertools import product
from math import comb, exp, log2, ceil

pairs = list(product(range(2), repeat=2))
# Raw digit 3 is stored as offset 0. A missing site is on the background.
def wrap(x):
    return (x + 3) % 8 - 3

def step(a, b):
    sums = {}
    for (i, j, k), value in b.items():
        for s in (-1, 1):
            for site in (((i+s)%4,j,k), (i,(j+s)%4,k), (i,j,(k+s)%256)):
                sums[site] = sums.get(site,0) + value
    c = {}
    for site in sums.keys() | a.keys():
        v = wrap((sums.get(site,0)+1)//3 - a.get(site,0))
        if v:
            c[site] = v
    return b, c

def apply(b, time, origin, data, query):
    # 0,1 ordinary, 2 off-diagonal flag, 3 trit, 4 joint
    for center, d in zip((-3,3),data):
        for w in (center-1,center,center+1):
            if time == -3 and w == center:
                amp = 1-d
            elif time == -4 and w != center:
                amp = 1
            elif time == 0 and w != center:
                amp = (center-w) * (-1 if query == 1 else 1)
            else:
                continue
            for j in range(4):
                inc = (-1)**j * amp
                if (time,w) == (0,2):
                    if (query,j) in ((2,0),(3,1)):
                        inc = -inc
                    elif query == 4 and j != 2:
                        inc = 2
                k = (-j%4,j,(origin+w)%256)
                b[k] = wrap(b.get(k,0) + inc)

def read(b,k):
    return 3+b.get((0,0,k%256),0)

def answer(data,q):
    u,v = data
    return [4-u,4-v,3+(u==0 and v==1),5-u-v,6-2*u-v][q]

def visit(state, data, q, remote=None):
    a, b = state
    b = b.copy()
    for time in range(-4,5):
        if time != -4:
            a,b = step(a,b)
        apply(b,time,0,data,q)
        if remote:
            apply(b,time,128,*remote)
    return a,b

def coast(state,ticks):
    for _ in range(ticks):
        state = step(*state)
    return state

def field():
    count = archived = 0
    records = {}
    for prior,q0 in product(pairs, (0,1,2)):
        state = visit(({},{}),prior,q0)
        assert read(state[1],0) == answer(prior,q0)
        a,b = coast(state,38)
        c,d = step(a,b)
        quiet = all(min(w,256-w)>7 or not v for s in (c,d) for (_,_,w),v in s.items())
        state = step(c,d)
        if q0 == 2:
            hits = sum(read(visit(state,x,q)[1],0)==answer(x,q)
                       for x,q in product(pairs,(0,1)))
            records[prior] = quiet, hits
            continue
        assert quiet
        for x,q,y,r in product(pairs,range(5),pairs,range(2)):
            _,b = visit(state,x,q,(y,r))
            sign = 1-2*q0
            assert read(b,0) == answer(x,q)
            assert read(b,128) == answer(y,r)
            assert read(b,16*sign) == 4-prior[q0]
            assert read(b,22*sign) == 4-prior[1-q0]
            count += 1
    assert list(records.values()) == [(False,h) for h in (3,6,0,2)]
    for tape in product(pairs,repeat=3):
        state = ({},{})
        for t,x in enumerate(tape):
            if t:
                state = coast(state,40)
            state = visit(state,x,0)
        got = tuple(tuple(4-read(state[1],16*h+offset) for offset in (0,6))
                    for h in (2,1,0))
        assert got == tape
        archived += 1
    print("Two-station final controls",count,"three-frame archives",archived,
          "ordinary hits following off-diagonal flag",sum(h for _,h in records.values()),"/ 32")

# Tables are ordered by y, W, UV. One weight unit equals 1/100.
Zmin = ((72,9,9,0),(0,1,1,8))
Zmax = ((81,0,0,9),(1,0,0,9))
Xexact = ((32,18,0,0),(32,0,18,0))
Xopp = ((0,50,0,0),(0,0,50,0))
fixed = (((68,11,11,0),(0,3,3,4)), ((34,14,0,2),(34,0,14,2)))
loose = (((70,11,9,0),(0,3,1,6)), ((34,14,0,2),(32,0,18,0)))
edge = (Zmin,Xexact)
def mix(a,b,t):
    if isinstance(a,tuple):
        return tuple(mix(c,d,t) for c,d in zip(a,b))
    return a+(b-a)*t

def assess(tables):
    err = 0
    gaps = []
    sigma = [0,0]
    for y,rows in enumerate(tables):
        assert sum(map(sum,rows)) == 100 and min(map(min,rows)) >= 0
        uv = list(map(lambda t: sum(t)/F(100),zip(*rows)))
        gaps.append((uv[1],uv[1]+uv[2]))
        for x in range(2):
            diff = 0
            sigma[x] += (1-2*y)*sum(v for p,v in zip(pairs,uv) if p[x])
            for r,a,b in product((1,-1), repeat=3):
                W = -r*b if y else b
                m = sum(v for p,v in zip(pairs,rows[int(W==-1)]) if 1-2*p[x] == a)
                target = (100+64*a+(-36*(1-2*x)*r*a*b if y else 80*b+80*a*b))
                diff += abs(m/F(200)-F(target,800))
            err = max(err,diff/2)
    return err,max(map(abs,sigma)),tuple(abs(h-k) for h,k in zip(*gaps))

def frontiers():
    # The common law at the origin of both frontiers is obtained by gluing
    # conditional W distributions at each UV. No agreement across y is needed elsewhere.
    assert list(map(sum,zip(*fixed[0]))) == list(map(sum,zip(*fixed[1])))
    G = F(4,25)
    for i,j in product(range(11),repeat=2):
        t = F(i,10)
        a = F(j,10)
        eps,sig,(off,dis) = assess(mix(mix(fixed,loose,a),edge,t))
        assert off == t*G/2 and sig == (1-t)*a*G/4
        assert eps == max(0,(G-2*off)/8,(G-2*off-2*sig)/4)
        if a == 0:
            assert dis == t*G and eps == (G-dis)/4
    for i in range(101):
        delta = F(i,100)
        table = (mix(fixed,edge,delta/G) if i <= 16 else
                 (mix(Zmin,Zmax,F(i-16,20)),Xexact) if i <= 36 else
                 (Zmax,mix(Xexact,Xopp,F(i-36,64))))
        eps,_,(_,gap) = assess(table)
        assert gap == delta
        assert eps == max(0,(G-delta)/4,(delta-F(9,25))/2)
    wins = [int(u==z)+int(v==z)+int(u==-r*x)+int(v==r*x)
            for u,v,z,x,r in product((1,-1),repeat=5)]
    assert max(wins) == 3
    print("Off-diagonal mixtures 121, fixed disagreement shifts 101, at shift 1 error",eps)
    print("Fixed-record win maximum",max(wins),"/ 4")

def same_marginals():
    # Draw U=V=a. Correlate the remote X response with the local command
    # while keeping both stations' entire separate script laws constant.
    signs = (1,-1)
    def target(r,a,b,x,y):
        return F(100+64*a+(-36*x*r*a*b if y else 80*b+80*a*b),800)
    local = []
    remote = []
    for x in (1,-1):
        law = {}
        for r,a,z,b in product(signs,repeat=4):
            law[r,a,z,b] = target(r,a,z,x,0)*target(r,a,b,x,1)/F(100+64*a,400)
        assert sum(law.values()) == 1 and min(law.values()) >= 0
        local.append([sum(p for t,p in law.items() if t[:2]==key)
                      for key in product(signs,repeat=2)])
        remote.append([sum(p for t,p in law.items() if t[2:]==key)
                       for key in product(signs,repeat=2)])
        for r,a,b in product(signs,repeat=3):
            assert sum(law[r,a,z,b] for z in signs) == target(r,a,b,x,1)
            assert sum(law[r,a,b,z] for z in signs) == target(r,a,b,x,0)
    assert local[0]==local[1] and remote[0]==remote[1]
    print("Matching separate station laws, exact ordinary targets and U=V")

def witness():
    p = F(3,20)
    for b in (F(0),p*p,p):
        w = (1-2*p+b,p-b,p-b,b)
        success = [0,0,0,0]
        for (i,j),((g,h),wt) in product(pairs,zip(pairs,w)):
            x = i^g,j^h
            target = (4-i,4-j,4-(i==j),bool(i^j))
            for k,wanted in enumerate(target):
                out = answer(x,k)
                if k == 3:
                    out = out==4
                success[k] += (out == wanted)*wt/4
        assert tuple(success) == (1-p,1-p,F(3,5)+b,1-2*p+2*b)
        sq = sum((2*(v-F(1,320))-1)**2 for v in success[:3])
        assert sq >= F(25603,25600)
        print("Double error",b,"ordinary sequence price",format(2+sum(float(v)*log2(v) for v in w if v),'.6f'))

    # Enumerate the proposed one-bit simulator in units of 1/240.
    err = 0
    for i,j in pairs:
        values = [0]*16
        trit = {3:0,4:0,5:0}
        d = 5-i-j
        for absent,s,guess in product((3,4,5),range(2),range(2)):
            if absent != d:
                rules = [(d,14 if absent==4 else 23)]
            elif absent == 4:
                rules = [(5-2*(i^s),14)]
            else:
                rules = [(4,14),(8-d,9)]
            for digit,n in rules:
                trit[digit] += n
                if absent == 4:
                    code = 1+((digit==3)^s)
                else:
                    code = {5:0,4:1+guess,3:3}[digit]
                for mask in range(16):
                    special = {1:digit==5,8:digit==3,6:digit==4}
                    if mask in special:
                        yes = special[mask]
                    elif (15-mask) in special:
                        yes = not special[15-mask]
                    else:
                        yes = (mask>>code)&1
                    values[mask] += n*yes
        assert sum(trit.values()) == 240
        tv = sum(abs(n-204*(k==d)-36*(k==8-d)) for k,n in trit.items())//2
        errs = [abs(n-204*((m>>(2*i+j))&1)-36*((m>>(3-2*i-j))&1))
                for m,n in enumerate(values)]
        err = max(err,tv,*errs)
    assert F(err,240)==F(7,30)
    print("Three levels plus every binary question",F(err,240))

def archive():
    for n in (1,2,10,20,100):
        distance = sum(comb(n,k)*max(0,17**(n-k)*3**k-10**n) for k in range(n+1))
        print("TV",n, format(distance/20**n,'.10f'))
    for n in range(1,6):
        d = 2**n
        w = [F(3**k * 17**(n-k),20**n) for k in range(n+1)]
        # Extra exact simulator with a separate independent uniform fallback.
        a = 1/(2*d*w[0])
        count = ceil(4*n*d*w[0])
        f = (1-a)**count
        q = [(r-f/d)/(1-f) for r in w]
        assert sum(comb(n,k)*r for k,r in enumerate(q)) == 1
        for r,u in zip(w,q):
            assert 0 <= a*d*u <= 1 and (1-f)*u+f/d == r
    print("Exact fallback laws checked through n = 5")

def exact_rank():
    # Test every sorted tail through 13 and the mixture of two subset sizes through 8.
    for n in range(1,14):
        d = 2**n
        K = ceil(d*d*F(17,20)**n)
        ell = K//d
        remain = 20**n
        missed = [F(1),F(1)]
        j = 0
        for k in range(n+1):
            w = 17**(n-k)*3**k
            for _ in range(comb(n,k)):
                if j:
                    assert w*(d-j) <= ell*remain
                remain -= w
                if n <= 8:
                    missed = [t*max(0,d-j-ell-m)/(d-j) for m,t in enumerate(missed)]
                    avoid = missed[0]+F(K%d,d)*(missed[1]-missed[0])
                    assert F(remain,20**n) >= avoid
                j += 1
    print("Sorted mask tails through n = 13, subset mixture through n = 8")

def statistics():
    for k,h in ((51809,150),(12953,75)):
        assert exp(-2*k/h**2)<.01<exp(-2*(k-1)/h**2)
    n = 8192
    p = 19**n
    tail = 0
    for i in range(n,6345,-1):
        tail += p
        p,remainder = divmod(p*i*6,(n-i+1)*19)
        assert remainder==0
    assert 1000*tail<25**n<1000*(tail+p)
    print("Null binomial tail",format(tail/25**n,'.10f'))

if __name__ == '__main__':
    assert __debug__
    field()
    frontiers()
    same_marginals()
    witness()
    archive()
    exact_rank()
    statistics()
