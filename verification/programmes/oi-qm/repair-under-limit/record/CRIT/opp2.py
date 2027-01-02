import itertools
from collections import defaultdict
w=[(1,0),(0,1),(0,-1),(-1,0),(0,0)];g=[[w[(j-k)%5] for j in range(5)] for k in range(4)]
C=[z for z in itertools.product(range(3),repeat=10) if not any(sum(g[k][j][0]*z[2*j+1]-g[k][j][1]*z[2*j] for j in range(5))%3 for k in range(4))]
fam=[z for z in C if z[:4]==(0,0,0,0)];U=lambda z:(sum(z[0::2])%3,sum(z[1::2])%3)
for c in range(1,5):
  for k in range(4):
    r=[]
    for kind in(0,1):
        d=defaultdict(set)
        for z in fam: d[sum(g[k][j][0]*z[2*j+1]-g[k][j][1]*z[2*j] for j in range(c,5))%3,sum(z[kind::2])%3].add(U(z))
        r.append(max(len(v) for v in d.values()))
    print('RAIL-S, S-rider kind',k+1,'on cell',c,'with f=',c,'at the start, then one asking ride x / p: values of U left',r)
