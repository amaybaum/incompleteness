"""Combinatorial stopping, selection and reweighting tests. Python 3, assertions on."""
from fractions import Fraction as F
from itertools import product
from collections import Counter


def label_credit(e, bit):
    # Independent common flips, or one common mask reused for all pairs.
    if bit:
        return F(3 if (e >> 1) else 17,20)
    return F((17,0,0,3)[e],20)


def separate(n,bit):
    rows = list(product(range(4),repeat=n))
    hit = lambda e: (e >> 1)==0 if bit else e==0
    won = same = last = 0
    observed = F(0)
    for errors in rows:
        # At each observation the future residuals can be computed from
        # still untouched independent stations. Never test the current error.
        eligible = [not any(hit(z) for z in errors[k+1:]) for k in range(n)]
        t = eligible.index(True)
        won += hit(errors[t])
        same += hit(errors[0])
        last += hit(errors[-1])
        observed += label_credit(errors[t],bit)
    p = F(1,2) if bit else F(1,4)
    assert F(won,len(rows)) == 1-(1-p)**n
    assert F(same,len(rows))==F(last,len(rows))==p
    assert observed/len(rows)==F(17,20)-(F(17,20)-p)*(1-p)**(n-1)
    if n in (1,2,6):
        print("separated",n,"bit" if bit else "pair","first eligible",
              F(won,len(rows)),"last eligible",p,"original first",observed/len(rows))


def contexts():
    # Two opportunities. At fixed other material and E2, E1 is uniform.
    for bit in (False,True):
        hit = lambda e: (e >> 1)==0 if bit else e==0
        trials = list(product(range(4),repeat=2))
        candidates = []
        for f in product((False,True),repeat=4):
            chosen = [a if f[b] else b for a,b in trials]
            candidates.append((F(sum(map(hit,chosen)),16),
                               sum(label_credit(e,bit) for e in chosen)/16))
        best = (F(3,4),F(27,40)) if bit else (F(7,16),F(2,5))
        assert tuple(map(max,zip(*candidates)))==best
        print("two cuts", "bit" if bit else "pair",
              "first decisions tested",len(candidates),"best",*best)
    # Choose the second always and the first iff the second is wrong.
    hist = Counter((1+(b!=0),b==0) for _,b in trials)
    assert hist=={(1,True):4,(2,False):12}
    print("number retained and all hit",sorted(hist.items()))
    # Three scores with wagers depending on all future errors.
    count = total = 0
    for last in (False,True):
        for rule in product((False,True),repeat=4):
            for c in range(16):
                amount = 0
                for a,b,d in product(range(4),repeat=3):
                    # First wager mean one. Its preferred error can vary.
                    first = (b+2*d+c)%4
                    wager = (4 if a==first else 0) if (b^d)<c else 1
                    if rule[d]:
                        wager *= 2 if b<2 else 0
                    if last:
                        wager *= 4 if d==0 else 0
                    amount += wager
                assert amount==64
                count += 1
                total += amount
    print("adaptive products",count,"sum of individual totals",total)


def reweight():
    # Two different terminal fields, sixteen error words each.
    rows = list(product((0,1),range(4),range(4)))
    reference = [1+s for s,a,b in rows]
    equalities = strict = 0
    for i,j in product(range(len(rows)),repeat=2):
        if i==j:
            continue
        w = reference[:]
        w[i] -= 1
        w[j] += 1
        for keep in ((0,),(1,),(0,1)):
            hit = sum(k for k,(s,a,b) in zip(w,rows) if s in keep and (a,b)[s]==s)
            stays = sum(k for k,(s,a,b) in zip(w,rows) if s in keep)
            # Total mass unchanged. One unit of total variation was moved.
            assert abs(4*hit-stays)<=4
            if 4*hit-stays==4:
                equalities += 1
            else:
                strict += 1
    assert equalities and strict
    print("robustness, exact upper equality",equalities,"other cases",strict)


if __name__=="__main__":
    assert __debug__
    for n,bit in product(range(1,7), (False,True)):
        separate(n,bit)
    contexts()
    reweight()
