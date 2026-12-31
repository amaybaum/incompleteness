"""Two data bits, one label. Two incoming fair bits at the crossing, fresh in each call."""
from collections import Counter
from itertools import product

def dot(x,y):
    return (x&y).bit_count()%2

def attack(x,y,e,correct):
    # Apply fanout in the two coordinates plus offsets. Undo offsets, reverse chain.
    d=x^y
    j=0 if d&1 else 1
    k=1-j
    for a,h,l in product(range(2),repeat=3):
        q=[0,0]
        p=[l,l]
        q[j],p[j]=h,a
        if d==3:
            q[k]^=q[j]
            p[j]^=p[k]
        for i in (0,1):q[i]^=(x>>i)&1
        middle=q[0]+2*q[1]
        assert middle==(y if h else x)
        for i in (0,1):
            q[i]^=(x>>i)&1
            p[i]^=(e>>i)&1
        if d==3:
            q[k]^=q[j]
            p[j]^=p[k]
        q[j],p[j]=p[j]^correct,q[j]
        assert p[j]==h and q[k]==0
        assert (q[j]==a)==(dot(d,e)==correct)

def main():
    if not __debug__:raise RuntimeError
    labels=list(product(range(2),repeat=4))
    tables=list(product(range(4),repeat=4))
    dlist=range(4)
    counts=Counter()
    hits=0
    verified=0
    for g in labels:
        # Binary outputs have the same periods for the two complementary sets.
        K=[d for d in dlist if all(g[x]==g[x^d] for x in dlist)]
        invisible=[w for w in dlist if all(dot(d,w)==0 for d in K)]
        violations=[d for d in dlist if d not in K]
        passed=0
        biases=[]
        for t in tables:
            probs=Counter(t)
            uniform=all(probs[x]==probs[x^w] for w in invisible for x in dlist)
            bias=[sum(1-2*dot(d,e) for e in t) for d in dlist]
            safe=all(bias[d]==0 for d in violations)
            assert uniform==safe
            passed+=int(safe)
            biases.append(bias)
        # Counts are for ordered, labelled incoming assignments, not histograms.
        counts[(len(K),passed)]+=1
        for t0,t1 in product(biases,repeat=2):
            best=max((abs(t0[d])+abs(t1[d]) for d in violations),default=0)
            if best:hits+=1
            assert (best==0)==all(t[d]==0 for d in violations for t in (t0,t1))
            verified+=1
        for x,y in product(dlist,repeat=2):
            if g[x]==g[y]:continue
            for e,c in product(dlist,range(2)):
                attack(x,y,e,c)
    assert verified==16*256*256
    safe_count=sum(n*w*w for (_,w),n in counts.items())
    assert hits+safe_count==verified
    print('((period group size, protected tables per label), Boolean maps)',sorted(counts.items()))
    print('assignments',verified,'protected',safe_count,'witnessed',hits)
    print('physical direction checks including orientations',sum(
        g[x]!=g[y] for g in labels for x,y in product(dlist,repeat=2))*8*8)
if __name__=='__main__':main()
