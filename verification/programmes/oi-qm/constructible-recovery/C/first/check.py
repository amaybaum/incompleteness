"""Finite evidence for C. Python 3.10+, standard library, assertions enabled."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import log2, lcm

assert __debug__
bits = tuple(product(range(2), repeat=2))


class Cylinder:
    """Absolute digits on a 4 by 4 by (2r+1) torus, starting at -5,-4 premarker."""
    def __init__(self, radius):
        self.r = radius
        self.n = n = 2*radius+1
        self.cells = tuple(product(range(4), range(4), range(-radius, radius+1)))
        def index(i, j, w):
            return ((i % 4)*4 + j % 4)*n + (w+radius) % n
        self.site = index
        self.nb = tuple((index(i+1,j,w), index(i-1,j,w),
                         index(i,j+1,w), index(i,j-1,w),
                         index(i,j,w+1), index(i,j,w-1)) for i,j,w in self.cells)
        self.blank = [0]*len(self.cells)

    def step(self, p, c, a):
        # Also the inverse for the same drive, with p the newer neighbour in time.
        return [((c[i]+c[j]+c[k]+c[l]+c[m]+c[n]+1)//3 - old + add) % 8
                for (i,j,k,l,m,n),old,add in zip(self.nb,p,a)]

    def arm(self, t, xy, q):
        a = self.blank.copy()
        for w,b in zip((-3,3),xy):
            for j in range(4):
                s = (-1)**j
                if t == -4:
                    a[self.site(-j,j,w-1)] = s
                    a[self.site(-j,j,w+1)] = s
                if t == -3:
                    a[self.site(-j,j,w)] = (1-b)*s
                if t == 0:
                    a[self.site(-j,j,w-1)] = s*(1-2*q)
                    a[self.site(-j,j,w+1)] = -s*(1-2*q)
        return a

    def slices(self, p, c, xy, q, adapt=False):
        drives = {t:self.arm(t,xy,q) for t in range(-4,5)}
        c = [(u+v)%8 for u,v in zip(c,drives[-4])]
        z = {-5:p,-4:c}
        for t in range(-3,5):
            if t == 1 and adapt:
                drives[1][self.site(0,0,-3)] = c[self.site(0,0,-3)] % 3
            p,c = c,self.step(p,c,drives[t])
            z[t] = c
        return z, drives


def ordinary():
    # The farthest test is |w|=22 at 52. The earliest slice is -5.
    f = Cylinder(84)
    quiet = [3]*len(f.cells)
    count = 0
    for a,q in product(bits,range(2)):
        z,_ = f.slices(quiet,quiet,a,q)
        p,c = z[3],z[4]
        assert c[f.site(0,0,0)] == 4-a[q]
        for t in range(5,45):
            p,c = c,f.step(p,c,f.blank)
        for b,r in product(bits,range(2)):
            out,_ = f.slices(p,c,b,r)
            u = out[4]
            s = 1-2*q
            assert [u[f.site(0,0,w)] for w in (0,6*(1-2*r),16*s,22*s)] == [
                4-b[r],4-b[1-r],4-a[q],4-a[1-q]]
            count += 1
    print("ordinary first and second requests, all scripts",count,"joint archive assertions",4*count)


def mixed():
    f = Cylinder(17)
    centres = [f.site(0,0,w) for w in (-3,3)]
    tag = f.site(0,0,0)
    trials = 0
    for t,e in product(range(4),bits):
        p = [(i*i+13*i+3+i//5)%8 for i in range(len(f.cells))]
        c = [(5*i+2+i//13+i//7)%8 for i in range(len(f.cells))]
        c[tag] = c[tag]//4*4+t
        u = f.slices(p,c,(1,1),0)[0][-3]
        for k,b in zip(centres,e):
            p[k] ^= (u[k]%2)^b
        for x,q in product(bits,range(2)):
            z,d = f.slices(p,c,x,q)
            later,now = z[4],z[3]
            # All inverse steps until the loaded slice use only public commands.
            for a in range(4,-2,-1):
                assert a != -3
                later,now = now,f.step(later,now,d[a])
                assert now == z[a-2]
            y = tuple(1-(now[k]%2) for k in centres)
            assert y == tuple(v^w for v,w in zip(x,e))
            # One further inversion recovers the marker and hence the tag.
            pre = f.step(later,now,d[-2])
            assert pre == z[-4] and pre[tag]%4 == t
            # External access to the old centre and its six neighbours.
            for k,v in zip(centres,x):
                h = (1+sum(pre[j] for j in f.nb[k]))//3
                assert (now[k]+p[k]-h)%8 == 1-v
            trials += 1
    print("controlled residuals, terminal inverse and leaked drive checks",trials)


def sloped():
    f = Cylinder(17)
    trials = 0
    initial = [((k*k+5*k+k//11)//3)%8 for k in range(len(f.cells))]
    other = [(k+7*k*k+k//13)%8 for k in range(len(f.cells))]
    for xy,q in product(bits,range(2)):
        z,d = f.slices(initial,other,xy,q,True)
        first = z[0][f.site(0,0,-3)]
        target = first%2
        ht = []
        for _,_,w in f.cells:
            dist = abs(w-target)
            ht.append(max(0,4-min(dist,f.n-dist)))
        h = [-4]*len(ht)
        p,c = z[-5].copy(),z[-4].copy()
        moves = []

        def summed(k,t):
            assert all(h[j] in (t,t+1) for j in f.nb[k])
            return sum(c[j] if h[j]==t else p[j] for j in f.nb[k])

        for t in range(-4,4):
            for k in reversed(range(len(ht))):
                if ht[k] <= t:
                    continue
                assert h[k] == t
                p[k],c[k] = c[k],((summed(k,t)+1)//3-p[k]+d[t+1][k])%8
                h[k] += 1
                moves.append((k,t))
        assert h == ht
        for k,t in enumerate(h):
            assert (p[k],c[k]) == (z[t-1][k],z[t][k])
        assert h[f.site(0,0,-3)] in (0,1) and h[f.site(0,0,target)] == 4
        for k,t in reversed(moves):
            assert h[k] == t+1
            p[k],c[k] = ((summed(k,t)+1)//3-c[k]+d[t+1][k])%8,p[k]
            h[k] -= 1
        assert (p,c) == (z[-5],z[-4])
        trials += 1
    print("adaptive extra drive, sloped forward and backward replays",trials)


def tiny(p,c,u,v):
    # Auxiliary small graph, 1 by 1 by 2. Four loops and two parallel edges.
    a,b = c
    return ((4*a+2*b+1)//3-p[0]+u)%8, ((4*b+2*a+1)//3-p[1]+v)%8


def leaves(stocks):
    for x,y in bits:
        seen = Counter()
        out = Counter()
        for p,c in stocks:
            z = tiny(p,c,1-x,1-y)
            s = c[0]
            if s%2:
                seen[(s,)] += 1
            else:
                h = z[(s//2)%2]
                a = tiny(c,z,-s,h)
                seen[s,h,a[1]] += 1
            word = (p[0],*c,z[0])
            out[word] += 1
            assert (z[0]+p[0]-(4*c[0]+2*c[1]+1)//3)%8 == 1-x
        assert len(seen) == 4+4*64
        assert all(n==8**(4-len(w)) for w,n in seen.items())
        assert len(out) == 8**3 and set(out.values()) == {8}
    print("tiny graph, four loads and all stocks. Each tree has",len(seen),
          "admissible leaves. Outside by one,",len(out),"possible leaves per load")


def codes(stocks):
    total = 0
    survived = Counter()
    by_old = Counter()
    for q,r in bits:
        seen = set()
        for p,c in stocks:
            for x in bits:
                a = tiny(p,c,1-x[0],1-x[1])
                b = tiny(c,a,1-q,q)
                for y in bits:
                    u = tiny(a,b,1-y[0],1-y[1])
                    v = tiny(b,u,-r,r)
                    # First delayed bit even uses a later input as independent assistance.
                    g = ((b[0]+y[1])%2,b[1]%2,u[0]%2,v[1]%2)
                    err = tuple(i^j for i,j in zip(g,x+y))
                    key = (u,v,err)
                    assert key not in seen
                    seen.add(key)
                    total += 1
                    if u[0] == 3:
                        m = 1+v[1]%2
                        survived[m,not any(err[:m])] += 1
                    if x[0] == g[0]:
                        by_old[err[0]] += 1
        assert len(seen) == 8**4 * 16
    for m in (1,2):
        assert (2**m-1)*survived[m,True] == survived[m,False]
    assert by_old == Counter({0:total//2})
    print("tiny graph, complete terminal codes",total)
    print("selection by terminal field, (m,all hit) counts",sorted(survived.items()))
    print("selection with old truth, (first error,count)",sorted(by_old.items()))


def pair_mixture(w):
    """Realize any four weights <= 1/2 as a mixture of uniform pairs."""
    n = lcm(2,*(p.denominator for p in w))
    a = [i for i,p in enumerate(w) for _ in range(int(n*p))]
    assert len(a)==n
    pairs = Counter(zip(a[:n//2],a[n//2:]))
    model = Counter()
    for (u,v),k in pairs.items():
        assert u!=v
        # One transmitted coset bit determines the two candidates, then sample.
        for x in range(4):
            choices = sorted((x^u,x^v))
            assert len({tuple(sorted((z^u,z^v))) for z in range(4)}) == 2
            for y in choices:
                model[x,y] += F(k,n)
    for x,y in product(range(4),repeat=2):
        assert model[x,y] == w[x^y]


def stock(name,rows,mask):
    n = sum(map(sum,rows))
    weights = [F(u,n) for row in rows for u in row if u]
    deficit = log2(4*len(rows))+sum(float(p)*log2(float(p)) for p in weights)
    actual = Counter()
    sim = Counter()
    for t,row in enumerate(rows):
        mass = F(sum(row),n)
        w = [((1-mask)*row[j]+mask*row[j^3])/sum(row) for j in range(4)]
        approx = w[:]
        if approx[0]>F(1,2):
            approx[1] += approx[0]-F(1,2)
            approx[0] = F(1,2)
        assert sum(approx)==1 and max(approx)<=F(1,2)
        pair_mixture(approx)
        for x,y in product(range(4),repeat=2):
            actual[x,t,y] = mass*w[x^y]
            sim[x,t,y] = mass*approx[x^y]
    diag = sum(p for (x,t,y),p in actual.items() if x==y)/4
    lower = max(F(0),diag-F(1,2))
    for x in range(4):
        tv = sum(abs(p-sim[i,t,y]) for (i,t,y),p in actual.items() if i==x)/2
        assert tv == lower
    hit = tuple(sum(p for (x,t,y),p in actual.items() if not ((x^y)&j))/4 for j in (2,1))
    print(name,"external flip",str(mask),"D",format(deficit,".9f"),
          "marginals",*(str(h) for h in hit),"joint",str(diag),"minimax TV",str(lower))
    return hit,lower


def weights():
    a = [[8,4,4,0]]*2+[[2,1,1,0]]*2
    b = [[8,4,1,0],[8,1,4,0],[4,1,0,2],[4,0,1,2]]
    assert sorted(sum(a,[]))==sorted(sum(b,[]))
    for m in (F(0),F(3,20)):
        hit,err = stock("A",a,m)
        h2,e2 = stock("B",b,m)
        assert hit==h2 and err==0 and e2==(F(1,40) if m else F(1,10))
    assert stock("independent",[[289,51,51,9]],F(0))[1]==F(89,400)
    assert stock("common",[[17,0,0,3]],F(0))[1]==F(7,20)


if __name__ == "__main__":
    small = list(product(product(range(8),repeat=2),repeat=2))
    ordinary()
    mixed()
    sloped()
    leaves(small)
    codes(small)
    weights()
