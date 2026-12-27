"""P1 finite adversarial control. Two fair target bits, one local free bit each.
Abstract success tables and role predicates, no claim of an N1 programme."""
from itertools import product
from fractions import Fraction as Q
from collections import Counter
S=range(4)
def bit(i): return i//2
def subsets(X):
    return [{x for x,o in zip(X,v) if o} for v in product(range(2),repeat=len(X))]
for p in (0,1):
    C=Counter()
    correct={(i,j) for i,j in product(S,S) if bit(i)^bit(j)==p}
    for A in subsets(sorted(correct)):
        weights=[sum(bit(i)==x for i,j in A) for x in (0,1)]
        if min(weights)==0:
            C['empty-or-one-word']+=1
            continue
        C['both']+=1
        L={i for i,j in A}
        M={j for i,j in A}
        crossed=set(product(L,M))-correct
        c=len(crossed)
        assert c*c>=4*weights[0]*weights[1]
        C['equal-bound']+=int(c*c==4*weights[0]*weights[1])
        if weights[0]==weights[1]:
            C['balanced']+=1
            assert c>=len(A)
        for k in S:
            assert sum(i==k for i,j in A)<=2 and sum(j==k for i,j in A)<=2
        eq=(len(set(product(L,M))&correct)==len(A)
            and sum(bit(i)==0 for i,j in crossed)==sum(bit(i)==1 for i,j in crossed))
        assert eq==(c*c==4*weights[0]*weights[1])
    print('p, trials:',p,sorted(C.items()))
    for L,M in product(subsets(S),repeat=2):
        T=set(product(L,M))
        a,b=[Q(sum(bit(i)==x for i,j in T&correct),4) for x in (0,1)]
        s=(a+b)/2
        t=Q(len(T-correct),8)
        assert t*t>=a*b>=max(0,2*s-1)
        if a==b: assert t>=s
    # An analyst checks equality of two schedule labels. No physical comparison.
    labels={(i,j):(bit(i),bit(j)^p) for i,j in product(S,S)}
    assert {z for z,(a,b) in labels.items() if a==b}==correct
    assert all(a!=b for z,(a,b) in labels.items() if z not in correct)
print('OK')
