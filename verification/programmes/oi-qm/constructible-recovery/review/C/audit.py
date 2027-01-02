"""Small adversarial controls. Supply field.py alongside. Standard Python 3."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import log2,sqrt
from field import P,Q,pairs

assert __debug__


def entropy(count):
    total = sum(count)
    return sum(k/total * log2(total/k) for k in count if k)


def timer(d):
    # Three opportunities, including deliberately selecting a miss.
    masks = list(product((False,True),repeat=3))
    sizes = [(d-1)**m.count(False) for m in masks]
    n = d**3
    curves = set()
    attained = set()
    count = 0
    for picks in product(range(3),repeat=8):
        miss = 0
        times = [0,0,0]
        for m,k,j in zip(masks,sizes,picks):
            times[j] += k
            if not m[j]:
                miss += k
        previous = 0
        optimum = []
        times.sort(reverse=True)
        for j in range(1,4):
            top = min(n, n-(d-1)**j * d**(3-j)+miss)
            optimum.append(top-previous)
            previous = top
            assert sum(times[:j]) <= top
        assert optimum == sorted(optimum,reverse=True)
        assert entropy(times)+1e-12 >= entropy(optimum)
        if miss <= (d-1)*d*d:
            curves.add(miss)
            if times == optimum:
                attained.add(miss)
        count += 1
    print("clock p=1/"+str(d),"assignments",count,"distinct costs up to baseline miss",
          len(curves),"deterministic saturations",len(attained),
          "asymptotic lower bound",f"{d*entropy([1,d-1]):.9f}")
    # Public randomization mixes priorities. S reports rank and includes fallback.
    rank = [(d-1)**2, d, d-1]
    time = [2*(d-1)**2, 2*d-1, 2*d-1]
    assert entropy(rank) < entropy(time)
    print("random priority, H(rank) and H(time) before granting order",
          f"{entropy(rank):.9f}", f"{entropy(time):.9f}")


def simulate(model, noise):
    # Units out of 1280. Hand-specified shared-coin strategies.
    # Twirl a deterministic map by translation of input and output.
    def law(t,x,y):
        v = model[t]
        return (20-noise)*v[x^y]+noise*v[x^y^3]

    def twirl(matrix,x):
        counts = Counter()

        def block(k,outputs):
            assert len(set(outputs)) <= 2
            for h in pairs:
                tag,y = outputs[x^h]
                counts[tag,y^h] += k

        def double(t,a,b,k):
            # Fold along a coordinate on which the two errors differ.
            mask = (a^b) & -(a^b)
            block(Fraction(k,2), [(t, j^(b if j&mask else a)) for j in pairs])

        for i,s in enumerate((3,5,7)):
            if matrix == 'P':
                omissions = (0,0,0,20)
                disjoint = (1,2,60)
                star = (20,20,0)
            elif matrix == 'Q':
                omissions = (0,0,0,20)
                disjoint = (0,3,60)
                star = (20,0,20)
            else:
                omissions = (0,6,6,14)
                disjoint = (0,3,51)
                star = (8,0,29)
            for omit,k in enumerate(omissions):
                block(k,[(s,0)]+[(i,omit^i)]*3)
            a,b,k = disjoint
            double(i,a^i,b^i,k)
            for v,units in enumerate(star,1):
                double(s,0,v,units)
        for t,k in ((4,100),(6,120)):
            double(t,0,3,k)
        assert sum(counts.values()) == 1280
        return counts

    witness = sum(max(law(t,0,e) for e in pairs) for t in range(8))
    gap = max(0,witness-640)
    for x in pairs:
        if model == P:
            u = twirl('P',x)
            v = twirl('P',x^3)
            simulated = {a: ((20-noise)*u[a]+noise*v[a])/20
                         for a in product(range(8),pairs)}
        else:
            simulated = twirl('Q' if noise == 0 else 'Qmasked',x)
        assert sum(abs(simulated[t,y]-law(t,x,y)) for t,y in product(range(8),pairs)) == 2*gap
    print("P" if model==P else "Q", "flip",Fraction(noise,20),
          "trace witness",Fraction(witness,1280),"bit TV",Fraction(gap,1280))


if __name__ == '__main__':
    timer(2)
    timer(4)
    for model,noise in product((P,Q),(0,3)):
        simulate(model,noise)


def J(bias):
    u,v,w = sorted(bias,reverse=True)
    c = max(w,u*v)
    return 2-entropy([1+u+v+c,1+u-v-c,1-u+v-c,1-u-v+c])


def stress():
    # A single octal stock, four loads and nonlinear permutations.
    n = 4
    fibres = Counter()
    by_launch = Counter()
    by_end = Counter()
    by_record = Counter()
    exact = Counter()
    marks = Counter()
    scored = 0
    total = 0
    for stock in range(8):
        for word in product(pairs,repeat=n):
            a = stock
            cuts = []
            for i,x in enumerate(word):
                a = ((2*x+1)*a+x*x+i+1)%8
                cuts.append(a)
            f = a
            errors = []
            for i,x in enumerate(word):
                guess = (cuts[i]//2 + sum(word[i+1:]) + f) % 4
                errors.append(x^guess)
            E = tuple(errors)
            fibres[f,E] += 1
            w = 1+19*(word[0]==stock%4)+3*(word[-1]==word[2])+9*(stock==0)
            side = (E[0]==0, E[2]//2)
            by_launch[stock,word] += w
            by_end[f] += w
            by_record[f,side] += w
            exact[f,side,E] += w
            total += w
            all_correct = True
            k = 0
            for i,e in enumerate(E):
                # First product has no side access.
                if (cuts[i]+sum(word[i+1:])) % 3:
                    k += 1
                    all_correct &= (e==0)
                # Second inclusion rule sees a side record and varies parity.
                if (i == 0 and side[0]) or (i == 2 and not side[1]) or sum(E[i+1:]) == 2:
                    scored += w
                    m = int(i==2 and sum(E[i+1:])==1)
                    b,c = divmod(e,2)
                    for j,value in enumerate((b,c,b^c^m)):
                        marks[j] += w * (value==0)
            if all_correct:
                exact_key = ('moment',f)
                fibres[exact_key] += 4**k
    assert len(fibres) == 8*(4**n+1)
    assert all(fibres['moment',s]==4**n for s in range(8))
    for s in range(8):
        words = list(product(pairs,repeat=n))
        assert all(fibres[s,w] == 1 for w in words)
        # Select one to four variable bit positions per terminal.
        pattern = [((s >> i) & 1) for i in range(s%4 + 1)]
        matched = sum(fibres[s,w] for w in words
                      if all((w[i] >> (s%2)) & 1 == b for i,b in enumerate(pattern)))
        assert matched * 2**len(pattern) == 4**n
    H = lambda c: entropy(c.values())
    D = 3+2*n - H(by_launch)
    DF = 3-H(by_end)
    S = H(by_record)-H(by_end)
    L = 2*n - (H(exact)-H(by_record))
    assert abs(D-DF+S-L) < 1e-11
    bias = [max(0,2*marks[j]/scored-1) for j in range(3)]
    bound = (scored/total)*J(bias)
    assert 0 < bound < L
    print("four-load permutations",len(exact),"all terminal product means 1")
    print("correlated launch, D D_F H(S|F) L m*J",
          *(f"{x:.9f}" for x in (D,DF,S,L,bound)))
    for r in ([1/sqrt(3)]*3,[1,0,0],[.7,.7,0],[.7,.7,1]):
        print("threshold",[round(v,6) for v in r],"price",f"{J(r):.9f}")


if __name__ == '__main__':
    stress()
