"""Exact, bounded D controls. Run python3 -B checks.py. No file or network input."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from math import lcm

assert __debug__, "assertions required"
SIG = (1, -1)
BITS = (0, 1)
def coin(mean, sign):
    assert -1 <= mean <= 1
    return (1 + sign * F(mean)) / 2

def tv(p, q):
    assert set(p) == set(q)
    assert sum(p.values()) == sum(q.values()) == 1
    assert min(min(p.values()), min(q.values())) >= 0
    return sum(abs(p[k]-q[k]) for k in p) / 2

def moment(p, mask):
    return sum(w * prod(k[i] for i in mask) for k,w in p.items())

def prod(xs):
    t = 1
    for x in xs:
        t *= x
    return t

def mobius(t):
    t = F(t)
    return (1 - t*t)/(1+t*t), 2*t/(1+t*t)

def init(n, markers):
    # Real unnormalised product vector, photons first, then marker(s).
    return {b: prod(m[j] for j,m in zip(b[n:], markers))
            for b in product(BITS, repeat=n+len(markers))}

def contact(w, i, j):
    return {b: (-v if b[i] and b[j] else v) for b,v in w.items()}

def exchange(w, i, j):
    def swap(b):
        c = list(b)
        c[i], c[j] = c[j], c[i]
        return tuple(c)
    return {swap(b): v for b,v in w.items()}

def reflect(w, i, j, m):
    # Controlled reflection in m. R = 2 m m^t / |m|^2 - I.
    norm = sum(x*x for x in m)
    out = {}
    for b,v in w.items():
        f = list(b)
        f[j] ^= 1
        u = m[b[j]]*v + m[1-b[j]]*w[tuple(f)]
        out[b] = 2*m[b[j]]*u / norm - v if b[i] else v
    return out

def run(n, m, alt=False):
    w = init(n, [m])
    for i in range(n):
        if alt:
            w = reflect(w, i, n, m)
        w = contact(w, i, n)
    return w

X, Y, Z, I = (F(1),F(0)), (F(0),F(1)), 'Z', None

def expect(w, axes):
    # Compute <w| product of local observables |w> directly in the bit basis.
    # Complex coefficients use pairs of Fractions. I means no readout.
    val, imag, norm = 0, 0, 0
    for b,v in w.items():
        assert len(b) == len(axes)
        norm += v*v
        row, re, im = list(b), v, 0
        for i,op in enumerate(axes):
            s = 1-2*b[i]
            if op == Z:
                re,im = s*re,s*im
            elif op is not I:
                c,d = op
                assert c*c+d*d == 1
                row[i] ^= 1
                re,im = c*re-s*d*im, s*d*re+c*im
        val += w[tuple(row)] * re
        imag += w[tuple(row)] * im
    assert imag == 0
    return F(val,norm)

def joint(w, axes):
    # Project each bit with (I+sign*observable)/2, expanding by linearity.
    n = len(axes)
    moments = {tuple(i for i,x in enumerate(mask) if x):
               expect(w, [a if x else I for a,x in zip(axes,mask)])
               for mask in product(BITS, repeat=n)}
    return {k: sum(v * prod(k[i] for i in js) for js,v in moments.items())/(2**n)
            for k in product(SIG, repeat=n)}

def vd(m):
    a,b = m
    return F(a*a-b*b,a*a+b*b), F(2*a*b,a*a+b*b)

def one(m, th, y):
    # Explicit kick and tag construction, closed or open interferometer
    V,D = vd(m)
    out = defaultdict(F)
    for z,k,eta in product(SIG,repeat=3):
        w = coin(V,k)*coin(D,eta)/2
        a_mean = z if th == Z else k*th[0]
        for a in SIG:
            out[a,k if y == Z else eta*z] += w * coin(a_mean,a)
    return out

def pointer(m):
    V,D = vd(m)
    w = init(1,[m,m])
    first = contact(w,0,1)
    fresh = exchange(first,1,2)
    assert expect(first,[X,I,I]) == V
    assert expect(fresh,[X,I,I]) == V
    assert expect(fresh,[Z,X,I]) == 0
    assert expect(fresh,[Z,I,X]) == D
    assert contact(first,0,1) == w
    assert contact(exchange(fresh,1,2),0,1) == w
    assert expect(contact(fresh,0,1),[X,I,I]) == V*V
    # Surviving perfect time flag even after local unmarking
    v = init(1,[m,(1,1)])
    v = contact(contact(contact(v,0,1),0,2),0,1)
    assert expect(v,[X,I,I]) == 0 and expect(v,[Z,I,X]) == 1
    assert run(1,m,True) == run(1,m)
    twin = run(2,m,True)
    assert expect(twin,[X,X,I]) == V*V
    assert expect(twin,[Y,Y,I]) == D*D
    assert expect(run(2,m),[X,X,I]) == 1
    assert expect(run(2,m),[Y,Y,I]) == 0
    assert expect(run(2,m),[Z,I,X]) == 0
    assert expect(run(2,m),[Z,Z,X]) == D
    # Control with a different marker for each photon
    own = contact(contact(init(2,[m,m]),0,2),1,3)
    assert expect(own,[X,X,I,I]) == V*V
    assert expect(own,[Y,Y,I,I]) == 0

def local_ghz(V, D, axes):
    T = min(F(1,2),D)
    out = {k:F(0) for k in product(SIG,repeat=3)}
    p,q,y = axes
    for k,z1,z2,y1,y2 in product(SIG,repeat=5):
        r = {X:k,Y:y1,Z:z1}[p]
        a = {X:k,Y:y2,Z:z2}[q]
        bmean = {Z:k, X:T*(z1*z2-y1*y2), Y:T*(z1*y2+y1*z2)}[y]
        for b in SIG:
            out[r,a,b] += coin(V,k)/16 * coin(bmean,b)
    return out

def ghz_test(m):
    V,D = vd(m)
    worst = F(0)
    S = 0
    w = run(2,m)
    for axes in product((X,Y,Z),repeat=3):
        p = joint(w,axes)
        q = local_ghz(V,D,axes)
        worst = max(worst,tv(p,q))
        for j in [(0,), (1,), (2,), (0,1), (0,2), (1,2)]:
            assert moment(p,j) == moment(q,j)
        sign = {(Z,Z,X):1,(Z,Y,Y):1,(Y,Z,Y):1,(Y,Y,X):-1}.get(axes,0)
        if sign:
            S += sign*moment(p,(0,1,2))
    assert S == 4*D and worst == max(F(0), (D-F(1,2))/2)
    return S,worst

def serial_local(m, th, y, exact_pairs):
    # A single distribution of the preassigned r, phase tag k and fair j
    # works simultaneously for every allowed last angle and either marker axis.
    V,D = vd(m)
    c,s = th
    C,B = abs(c),D*abs(s)
    gap = max(F(0), C+B-1)
    u = C if exact_pairs else C-gap/2
    v = B-gap if exact_pairs else B-gap/2
    assert 0 <= u <= 1 and 0 <= v <= 1-u
    p = defaultdict(F)
    for r,k,j in product(SIG,repeat=3):
        h = (V*C+k*u)/(1+k*V) if 1+k*V else 0
        g = v*(1-abs(h))/(1-u) if u != 1 else 0
        h = h if c >= 0 else -h
        g = g if s >= 0 else -g
        for a in SIG:
            b = k if y == Z else -r*j
            p[r,a,b] += coin(V,k)/4 * coin(h+g*j,a)
    return p

def serial_test(m, th):
    V,D = vd(m)
    c,s = th
    assert c>=0 and s>=0
    score, best, paired = 0,0,0
    w = run(2,m)
    for x,y in product(SIG,(Z,X)):
        angle = (c,x*s)
        p = joint(w,(Y,angle,y))
        # Independent prediction from the marker-conditioned click law
        calc = {}
        for r,a,b in product(SIG,repeat=3):
            calc[r,a,b] = ((1+b*V)*(1+a*b*c) if y==Z else
                           (1+a*V*c-r*a*b*x*D*s))/8
        assert tv(p,calc) == 0
        score += moment(p,(1,2)) if y == Z else -x*moment(p,(0,1,2))
        q = serial_local(m,angle,y,False)
        z = serial_local(m,angle,y,True)
        best = max(best,tv(p,q))
        paired = max(paired,tv(p,z))
        for j in [(0,), (1,), (2,), (0,1), (0,2), (1,2)]:
            assert moment(p,j) == moment(z,j)
    assert score==2*(c+D*s)
    assert best==max(F(0),(score-2)/8)
    assert paired==2*best
    return score,best,paired

def exhaustive():
    gs = set()
    for z1,y1,z2,y2,mx,my in product(SIG,repeat=6):
        gs.add(z1*z2*mx + z1*y2*my + y1*z2*my - y1*y2*mx)
    assert gs == {-2,2}
    ss = set()
    for r,a0,a1,z,b in product(SIG,repeat=5):
        ss.add((a0+a1)*z-r*(a0-a1)*b)
    assert ss == {-2,2}
    # Disallowed dependence on later x in r can reach the algebraic maximum.
    assert max((a0+a1)*z-(r0*a0-r1*a1)*b
               for r0,r1,a0,a1,z,b in product(SIG,repeat=6)) == 4

def serial_sampler():
    # Allow classical communication. Hidden rational uniforms are reused
    # across the alternative choices, never across independent blocks.
    m = F(3),F(1)
    c,s = mobius(F(1,3))
    laws = {(x,y): joint(run(2,m),(Y,(c,x*s),y)) for x,y in product(SIG,(Z,X))}
    cond1,cond2,cond3 = {},{},{}
    for (x,y),p in laws.items():
        cond1[x,y] = sum(w for (r,a,b),w in p.items() if r==1)
        for r,a in product(SIG,repeat=2):
            ra = sum(p[r,a,b] for b in SIG)
            if a==1:
                cond2[x,y,r] = 2*ra
            if ra:
                cond3[x,y,r,a] = p[r,a,1]/ra
    assert set(cond1.values()) == {F(1,2)}
    assert all(cond2[x,X,r] == cond2[x,Z,r] for x,r in product(SIG,repeat=2))
    ns = tuple(lcm(*(v.denominator for v in d.values())) for d in (cond1,cond2,cond3))
    for (x,y),p in laws.items():
        q = {k:0 for k in p}
        for i,j,k in product(*(range(n) for n in ns)):
            r = 1 if 2*i < ns[0] else -1
            a = 1 if j < ns[1]*cond2[x,Z,r] else -1
            b = 1 if k < ns[2]*cond3[x,y,r,a] else -1
            q[r,a,b] += 1
        assert tv(p,{t:F(n,prod(ns)) for t,n in q.items()}) == 0
    return ns

def main():
    exhaustive()
    markers = [(1,0),(5,1),(4,1),(3,1),(2,1),(1,1)]
    phases = [mobius(F(n,d)) for n,d in [(0,1),(1,5),(1,3),(1,2),(3,4),(1,1)]]
    print('V D | GHZ maxTV | serial(c=4/5) maxTV maxTV_pairs')
    for a,b in markers:
        m = F(a),F(b)
        V,D = vd(m)
        pointer(m)
        for th,y in product([Z]+phases+[(F(-1),F(0))],(Z,X)):
            assert tv(one(m,th,y),joint(run(1,m),(th,y))) == 0
        G,tg = ghz_test(m)
        for th in phases:
            serial_test(m,th)
        S,ts,tp = serial_test(m,phases[2])
        print(V,D,'|',G,tg,'|',S,ts,tp)
        if D:
            assert serial_test(m,mobius(D/2))[0] > 2
    print('communicating sampler seed sizes',serial_sampler())
    print('all exact checks passed')

if __name__ == '__main__':
    main()
