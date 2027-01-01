"""Independent arithmetic on the marked comparison. Run python3 -B check.py."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb

assert __debug__
S = (1, -1)
contexts = list(product(S, "ZX"))
signs = list(product(S, repeat=3))
words = list(product(S, repeat=6))
V, A, C, B = F(4, 5), F(16, 25), F(4, 5), F(9, 25)


def optical(x, y, r, a, b):
    # Sum the two path amplitudes at each detector in sequence.
    # Marker Z eigenvalue h contributes
    # m_h (1 - i r h)(5 + 4 a h - 3 i a x h) / sqrt(4000).
    real = imag = 0
    for h, m in ((1, 3), (-1, 1)):
        bra = int(h == b) if y == "Z" else (1 if h == 1 else b)
        real += m * bra * (5 + 4*a*h - 3*r*a*x)
        imag -= m * bra * (r*h*(5 + 4*a*h) + 3*a*x*h)
    return F(real**2 + imag**2, 4000 if y == "Z" else 8000)


target = {(x, y): {z: optical(x, y, *z) for z in signs} for x, y in contexts}


def tv(x, y, observed):
    assert min(observed.values()) >= 0 and sum(observed.values()) == 1
    return sum(abs(observed[z] - target[x, y][z]) for z in signs) / 2


def won(x, y, r, a, b):
    return a == b if y == "Z" else -x*r*a*b == 1


def check_optical():
    rates = []
    for x, y in contexts:
        law = target[x, y]
        for r, a, b in signs:
            corr = b*V + a*b*C if y == "Z" else -x*r*a*b*B
            assert law[r, a, b] == (1 + a*A + corr)/8
        rates.append(sum(p for z, p in law.items() if won(x, y, *z)))
        for r in S:
            assert sum(law[r, 1, b] for b in S) == (1+A)/4
            if y == "X":
                for b in S:
                    assert sum(law[r, a, b] for a in S) == F(1, 4)
                    assert 4*sum(a*law[r, a, b] for a in S) == A-x*r*b*B
    assert sum(rates) == F(79, 25)
    print("32 sequential projections, mean wins", sum(rates)/4, "CHSH", 2*sum(rates)-4)
    # Single photon. M,S denote fixed physical registers after SWAP.
    # With S holding the old tag, the two amplitudes differ by S's sign.
    for again in ("none", "M", "S"):
        joint = {}
        for a, m, s in signs:
            weight = (3 if m == 1 else 1) * (3 if s == 1 else 1)
            kick = s * {"none": 1, "M": m, "S": s}[again]
            joint[a, m, s] = F((weight * (1+a*kick))**2, 400)
        assert sum(joint.values()) == 1
        mean = sum(a*p for (a, m, s), p in joint.items())
        assert mean == {"none": V, "M": V*V, "S": 1}[again]
        if again == "none":
            for b in S:
                assert sum(joint[1,b,s] for s in S) == (1+b*V)*(1+V)/4
                assert sum(joint[1,m,b] for m in S) == (1+b*V)*(1+b)/4
        print("After SWAP, recontact", again, "signal X mean", mean)


def check_scripts():
    perfect = 0
    for p, m, u, v, k, j in words:
        wins = sum(won(x,y,p if x == 1 else m,u if x == 1 else v,k if y == "Z" else j)
                   for x, y in contexts)
        assert wins <= 3 + (p != m)
        perfect += wins == 4
    assert perfect == 4
    for f, dep in ((0,0), (2,1), (0,4), (4,0)):
        f, dep = F(f,25), F(dep,25)
        for paired in (False, True):
            residual = C + B - 1 - f - dep
            c = C if paired else C - residual/2
            scores = [F(0)]*3
            masses = defaultdict(list)
            for x, y in contexts:
                out = defaultdict(F)
                for p, m, u, v, k, j in words:
                    mass = F(0)
                    if u == -v and p == m == -u*j:
                        mass = (1-c+k*(V-A))/8
                    if u == v == k:
                        if p == m:
                            mass = (c-f-dep+k*A)/8 + dep/4*(p == -x*k*j)
                        elif p == -k*j:
                            mass = f/4
                    assert mass >= 0
                    masses[p,m,u,v,k,j].append(mass)
                    r, a, b = p if x == 1 else m, u if x == 1 else v, k if y == "Z" else j
                    out[r,a,b] += mass
                    for i, valid in enumerate((won(x,y,p,a,b), won(x,y,r,a,b),
                                             won(x,y,r,a,b) and (y == "Z" or r == p))):
                        scores[i] += mass * valid / 4
                err = tv(x,y,out)
                assert err == (residual/4 if not paired else (0 if y == "Z" else residual/2))
                if paired:
                    for i in range(3):
                        for two in product(S,repeat=2):
                            assert sum(out[z]-target[x,y][z] for z in signs
                                       if z[:i]+z[i+1:] == two) == 0
            assert sum(map(min,masses.values())) == 1-dep
            assert sum(min(w) for z,w in masses.items() if z[0] != z[1]) == f
            assert scores == [(3+dep)/4,(3+dep+f)/4,(3+dep)/4]
        print("f", f, "rho", dep, "TV", residual/4, "pair TV", residual/2,
              "fixed, late, audited", *scores)


def check_shift():
    # Force the actual disagreement-rate difference to equal d.
    for i in range(101):
        d = F(i,100)
        e1, e2 = max(F(0),(C+B-1-d)/4), max(F(0),(d-B)/2)
        c, t = C-2*e1, B-2*e1
        qz = max(F(0),t-d)
        errors, flags = [], []
        for y in "ZX":
            flags.append(F(0))
            projected = {x: defaultdict(F) for x in S}
            for w in S:
                if y == "Z":
                    total = (1+w*V)/2
                    u = v = (1+w*V+A+w*c)/4
                    h = u - min(u,total-u)*qz/(1-c)
                else:
                    total = F(1,2)
                    u = (1+A+w*t)/4 - e2*(w == -1)
                    v = (1+A-w*t)/4 - e2*(w == 1)
                    h = min(u,v)
                cells = (h,u-h,v-h,total-u-v+h)
                assert min(cells) >= 0
                for (i,j), mass in zip(product(S,repeat=2),cells):
                    flags[-1] += mass*(i != j)
                    for r,x in product(S,repeat=2):
                        projected[x][r,i if x == 1 else j,w if y == "Z" else -r*w] += mass/2
            errors.extend(tv(x,y,projected[x]) for x in S)
        assert flags[1]-flags[0] == d and max(errors) == max(e1,e2)
        if d in (0,F(4,25),B,F(1,2),1):
            print("Exact shift", d, "flags Z, X", *flags, "max TV", max(errors))
    # A common marginal law on local variables alone is insufficient.
    for x,y in contexts:
        local = defaultdict(F)
        for r,u,v,b in product(S,repeat=4):
            a,unused = (u,v) if x == 1 else (v,u)
            local[r,u,v] += target[x,y][r,a,b]*(1+unused*A)/2
        assert all(local[r,u,v] == (1+A*u)*(1+A*v)/8 for r,u,v in signs)
    print("101 exact shifts attained. Local-only premise admits exact fit with zero shift.")


def tails(n,p,q,k):
    # Start at the proposed cutoff and recur upwards.
    term = comb(n,k)*p**k*(q-p)**(n-k)
    prev = comb(n,k-1)*p**(k-1)*(q-p)**(n-k+1)
    total = term
    for a in range(k,n):
        term, remainder = divmod(term*p*(n-a),(a+1)*(q-p))
        assert not remainder
        total += term
    return total, total+prev, q**n


def check_thresholds():
    for p,q,k,expected in ((3,4,6265,[991,999999,999544]),(19,25,6346,[925,999657,880904])):
        num, prior, den = tails(8192,p,q,k)
        assert 1000*num < den < 1000*prior
        result = [(num*10**6+den-1)//den]
        for alt in (79,78):
            v,_,w = tails(8192,alt,100,k)
            result.append(v*10**6//w)
        assert result == expected
        print("8192 trials, threshold",k,"size ceiling and power floors per million",*result)


if __name__ == "__main__":
    check_optical()
    check_scripts()
    check_shift()
    check_thresholds()
