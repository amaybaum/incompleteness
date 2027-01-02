"""One shared fair bit c, fixed before the preparations: body A holds three settled answers with product c, body B with product -c.
Each body alone: all 8 triples that agree with its preparation, so both are of the same make. Contact: compares all three. Exact."""
from fractions import Fraction as Q
from itertools import product
S=(1,-1); C=list(product(S,repeat=3)); pr=lambda f:f[0]*f[1]*f[2]
def body(a,s,c): L=[f for f in C if f[a]==s and pr(f)==c]; return {f:Q(1,len(L)) for f in L}
bad=even=0; M={}; al={}
for a,s,b,t in product(range(3),S,range(3),S):
    law={}
    for c in S:
        for (f,p),(g,q) in product(body(a,s,c).items(),body(b,t,-c).items()):
            w=p*q/2; o=tuple(x*y for x,y in zip(f,g)); law[o]=law.get(o,0)+w; even+=pr(o)!=-1
            M.setdefault((a,b),{}); M[a,b][(c,f,g)]=M[a,b].get((c,f,g),0)+w/4
            for k,h in(('A',f),('B',g)): al.setdefault((k,a if k=='A' else b,s if k=='A' else t),{}); d=al[(k,a if k=='A' else b,s if k=='A' else t)]; d[h]=d.get(h,0)+w
    for o in C: bad+=law.get(o,0)!=(Q(1,4)*(1+(o[a]*s*t if a==b else 0)) if pr(o)==-1 else 0)
print('36 pairs of preparations, wrong chances:',bad,'; even runs:',even)
print('whole state (bit, both bodies) has the same law after all 9 pairs of questions:',all(v==M[0,0] for v in M.values()))
print('each body alone has the same law for A and B:',all(al['A',a,s]==al['B',a,s] for a in range(3) for s in S))
# a stock of n such bodies, ANY two may be compared: smallest average share of like pairs = smallest average total error without a mark
for n in range(2,13): 
    m=min(Q(k*(k-1)+(n-k)*(n-k-1),n*(n-1)) for k in range(n+1)); print('stock',n,': total error at least',m,end='; ')
print()
