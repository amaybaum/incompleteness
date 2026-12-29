#!/usr/bin/env python3
"""Independent verification of fixed witness and stronger finite controls.
Only integers and fractions determine assertions. No sampled empirical laws.
"""
from fractions import Fraction as F
from itertools import product
from math import comb
from collections import Counter
from random import Random

N=771
L=128
B=64
MOTIF='0010010001001110011111110011100100010111001001001100010110001001'
assert len(MOTIF)==B

def actual(events,extra=None):
    # Implement the same physical transition and initial state across branches.
    state=0
    bits=[]
    used=0
    for t in range(N):
        if t in events:
            state=(t+events[t])%B
        used+=int(t in events or t==extra)
        bits.append(int(MOTIF[state]) ^ (t==extra))
        state=(state+1)%B
    assert used<=3
    return bits

def splice():
    common={104:49,217:16}
    x0=actual(common)
    x1=actual({434:43,547:15,666:52})
    s=331
    y=x0[:s]+x1[s:]
    diff=[t for t in range(s) if x0[t]!=x1[t]]
    assert len(diff)==129 and diff[0]==105
    print("True changed bits",len(diff),"marker",diff[0])
    # A second window computation using mismatch prefix sums at each lag.
    hist=Counter()
    pairs=[]
    for k in range(1,N-L+1):
        part=[0]
        for j in range(N-k):
            part.append(part[-1]+int(y[j]!=y[j+k]))
        for i in range(N-k-L+1):
            dist=part[i+L]-part[i]
            hist[dist]+=1
            if dist==9:
                pairs.append((i,i+k))
    print("Windows",N-L+1,"pairs",sum(hist.values()),"minimum",min(hist),"first witnesses",pairs[:5])
    assert sum(hist.values())==comb(644,2) and min(hist)==9
    p=F(1,257)
    assert p+2*p*(len(diff)-1)==1
    e=F(1,6400000)
    # Prior mass p for x1 and 2p for each true decoy differing at t.
    for k,t in enumerate(diff[1:],1):
        a=actual(common,t)
        assert a[:t]==x0[:t] and a[t]==x1[t] and a[t+1:]==x0[t+1:]
        # At the trigger context, compare the two possible kinds of raw paths.
        forced=p*e*(1-e)**(t-k)
        decoy=2*p*(1-e)**t
        posterior=forced/(forced+decoy)
        assert posterior==e/(e+2*(1-e)**k) and posterior<=e
        adjusted=e*(1-1/(2*(1-e)**(k-1)))
        assert 0<adjusted<=e and forced+adjusted*decoy==e*(forced+decoy)
    hit=p*e*(1-e)**(N-len(diff))
    print("exactly balanced observed-history hazards verified at",len(diff)-1,"contexts")
    print("P(fixed rejected word) >=",float(hit),"at e=1/6400000")
    assert hit>F(6,10**10)
    # (1-1/m)^m >= 1/4 for integer m>=2, by monotonicity.
    assert hit/4 > F(15,10**11)
    print("Joint with all-pass independent calibration >",1.5e-10)
    print("Flip-history count bound",float(F(comb(N,5),10**25)))
    exact=F(comb(N,8),10**40)
    print("Sharper bound under full conditioning",float(exact))
    assert (N-L+1-3*L-B)*5==980 and 7*L<980<=8*L

def mindist(word,n,l):
    wins=[(word>>i)&((1<<l)-1) for i in range(n-l+1)]
    return min((x^z).bit_count() for i,x in enumerate(wins) for z in wins[:i])

def nonvacuous():
    # B=2, r=1, L=12, K=1. Generate the full set using reachability.
    l=12
    n=2*(2+l)+1
    words=set()
    for t0,t1 in product(range(4),repeat=2):
        trans=(t0,t1)
        partial={(0,0,0),(0,1,0)}
        for _ in range(n):
            partial={((w<<1)|(code>>1),code&1,used+int(code!=trans[s]))
                     for w,s,used in partial
                     for code in (range(4) if not used else [trans[s]])}
        words.update(w for w,s,u in partial)
    reports={w^m for w in words for m in [0]+[1<<i for i in range(n)]}
    assert max(mindist(w,n,l) for w in words)==0
    largest=max(mindist(w,n,l) for w in reports)
    assert largest<=2
    print("L=12 distinct raw",len(words),"one-or-zero flip records",len(reports),"max min distance",largest)
    # A negative control unrestricted binary word of the same length.
    rng=Random(104)
    for j in range(20000):
        w=rng.getrandbits(n)
        h=mindist(w,n,l)
        if h>2:
            print("negative control",f'{w:029b}',"distance",h)
            break
    else:
        raise AssertionError("No negative control")
    # Original length 3 gives 9 windows but only 8 possible words.
    assert 11-3+1>2**3

if __name__=='__main__':
    splice()
    nonvacuous()
