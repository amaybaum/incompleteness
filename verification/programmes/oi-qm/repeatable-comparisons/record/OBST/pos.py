"""det of A's four chance vectors, written in quantities that are >= 0 exactly when S >= 2 (t = (S-2)/4) and single questions are silent: any negative coefficient?"""
import itertools
from collections import Counter
N='t e e2 f f2 al al2 be be2 ga ga2 de de2'.split()
class P(Counter): pass
def v(n): return P({(n,):1})
def add(*ps):
    r=P()
    for p in ps:
        for k,c in p.items(): r[k]+=c
    return P({k:c for k,c in r.items() if c})
def neg(p): return P({k:-c for k,c in p.items()})
def mul(p,q):
    r=P()
    for k,c in p.items():
        for l,d in q.items(): r[tuple(sorted(k+l))]+=c*d
    return P({k:c for k,c in r.items() if c})
t,e,e2,f,f2,al,al2,be,be2,ga,ga2,de,de2=map(v,N)
c=add(t,e,e2,f,f2); A=add(c,ga,ga2); D=add(c,de,de2)
w00=[add(A,neg(e)),e2,al,be]; w01=[e,add(D,neg(e2)),al2,be2]
w10=[ga,de,add(al,al2,c,neg(f)),f2]; w11=[ga2,de2,f,add(be,be2,c,neg(f2))]
W=[w00,w01,w10,w11]; det=P()
for p in itertools.permutations(range(4)):
    s=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4)); m=P({():s})
    for i in range(4): m=mul(m,W[i][p[i]])
    det=add(det,m)
print(len(det),'terms; negative:',[(k,c) for k,c in det.items() if c<0][:12],sum(c<0 for c in det.values()),'| t^4:',det[('t',)*4])
