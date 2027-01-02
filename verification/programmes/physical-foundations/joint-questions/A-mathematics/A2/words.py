#!/usr/bin/env python3
"""Sign rules for words in X, Y, Z on n alike carriers.  s: sign of XX.YY=s.ZZ;  m: sign of the mixed lines, e.g. XY.YX=m.ZZ.
Rule: two compatible words a, b that differ (both letters asked) on exactly two carriers i<j have product sign
s if both places go round in the same sense (X->Y->Z->X), m if in opposite senses.  For four places the two pairs are multiplied.
Asked: in every set of three pairwise compatible words the answer to a.b.c is the same in either grouping.  Exact count."""
from itertools import product
L=range(4)                      # 0 none, 1 X, 2 Y, 3 Z
mul=lambda a,b: a^b if 0 in (a,b) or a==b else 6-a-b
sense=lambda a,b: 0 if 0 in(a,b) or a==b else (1 if (b-a)%3==1 else -1)
def sign(a,b,s,m):
    k=[sense(x,y) for x,y in zip(a,b) if sense(x,y)]
    if len(k)%2: return None
    r=1
    for i in range(0,len(k),2): r*= s if k[i]==k[i+1] else m
    return r
def bad(n,s,m):
    W=list(product(L,repeat=n)); f=t=0
    M=lambda a,b: tuple(map(mul,a,b))
    for a in W:
        for b in W:
            p=sign(a,b,s,m)
            if p is None: continue
            for c in W:
                q=sign(b,c,s,m)
                if q is None or sign(a,c,s,m) is None: continue
                t+=1
                if p*sign(M(a,b),c,s,m)!=q*sign(a,M(b,c),s,m): f+=1
    return f,t
for n in (2,3):
    for s in(1,-1):
        for m in(1,-1):
            f,t=bad(n,s,m)
            print(f"n={n} XX.YY={s:+d}ZZ XY.YX={m:+d}ZZ  half-step={'yes' if s*m<0 else 'no ':3s} contradictory triples {f} of {t}")
