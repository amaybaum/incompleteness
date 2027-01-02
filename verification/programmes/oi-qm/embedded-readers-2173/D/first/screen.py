"""Try exact noisy H protocols under preselected loss. No exhaustive negative inference."""
from itertools import combinations
from random import Random
from collections import Counter

def dot(i,x):
    return int.bit_count(i&x)%2

A = [i for i in range(16) if not dot(i,15)]
B = [1,3,8,10,5,6,12,15]
H = A+[16*i for i in B]
G = []
for i in range(16):
    high=i&((i>>1)|((i&1)<<3))
    G.append((high<<4) | (i^high))

def project(p,x):
    return sum(dot(k,x)<<j for j,k in enumerate(p))

def attempts(v):
    # Try the original sets and 4x4 splits of A and B.
    rng=Random(v)
    rows=[i for i in range(1,256) if dot(i,v)==0]
    tries=Counter()
    sets={}
    for _ in range(400):
        p=rng.sample(rows,3)
        z=[project(p,x) for x in H]
        for a in [255]+[sum((1<<i) for i,c in enumerate(A) if dot(c,h)==t)+0xf00 for h in range(1,8) for t in (0,1)]:
            for k in (a,65535^a):
                if k not in sets and len({z[i] for i in range(16) if (k>>i)&1})==8:
                    sets[k]=p
                    if 65535^k in sets:
                        return k,sets[k],sets[65535^k]
    return None

if __name__=='__main__':
    found={v:attempts(v) for v in range(1,256)}
    print('preselected one-dimensional binary kernel, certificates',sum(bool(p) for p in found.values()))
    print('without certificate in this screen',[v for v,p in found.items() if not p])
    for v in (1,2,4,8,16,32,64,128):
        print('omit',v,found[v])
    for a,b in combinations(range(8),2):
        m=(1<<a)|(1<<b)
        d=sum(abs(sum((e&m)==x for e in G)-sum((e&m)==x for e in H)) for x in [0,1<<a,1<<b,m])
        if d:print('pair',a,b,'TV in 32nds',d)
