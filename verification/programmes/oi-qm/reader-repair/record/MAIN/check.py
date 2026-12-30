"""Own check of a found supply, written separately: plain sets, direct count, no symmetry. usage: check.py file.json"""
import json,sys
d=json.load(open(sys.argv[1])); a,T,n=d['a'],d['T'],d['n']; N=T*n; E={tuple(p) for p in d['incoming']}
from itertools import product
kb=int(sys.argv[2]) if len(sys.argv)>2 else 0; inner=list(product(*map(range,a))); dist=lambda p:sum(max(0,-x,x-k+1) for x,k in zip(p,a))
cells=[p for p in product(*[range(-N,k+N) for k in a]) if dist(p)<=N]
def step(S,t):
    c={}
    for (x,y,z) in S:
        if (x+y+z+t)%2==0:
            for q in ((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)): c[q]=c.get(q,0)+1
    return S^{q for q,k in c.items() if 2<=k<=4 and dist(q)<=N-1-t}
refs=[]; bad=0; tot=0; free=0; res=[]
for w in d['words']:
    w={tuple(p) for p in w}; ref=[E|w]
    for t in range(N): ref.append(step(ref[-1],t))
    refs.append(ref)
    for r in range(n+1): tot+=1; bad+={p for p in ref[r*T] if p in inner}!=w
    for t0 in range(N):
        for p in [q for q in cells if dist(q)<=min(kb,N-t0)]:
            if t0 and (sum(p)+t0)%2: continue
            S=ref[t0]^{p}; out=[]
            for t in range(t0,N):
                S=step(S,t)
                if (t+1)%T==0: out.append({q for q in S if q in inner}==w)
            res.append((t0,p,out)); box=[q for q in cells if dist(q)<=kb]
late=[(t0,p,o) for t0,p,o in res if len(o)>=2 and not all(o[1:])]
print(sys.argv[1].split('/')[-1],'intact ends checked',tot,'wrong',bad,'| faults with at least two round ends left',sum(len(o)>=2 for _,_,o in res),'not restored from the second end on:',len(late),'| restored already at the first end:',sum(o[0] for _,_,o in res if o),'of',sum(bool(o) for _,_,o in res))

leak=[sum(1 for p in refs[0][t]^refs[1][t] if p not in inner and dist(p)<=N-t) for t in range(N+1)]
per=sum(1 for ref in refs for r in range(1,n+1) for p in ref[r*T]^ref[0] if p not in inner and dist(p)<=N-r*T)
print('  surroundings that differ between the two values, tick by tick:',leak,'| surroundings that differ from the start at round ends:',per)

from collections import Counter
f=[(t0,dist(p),o) for t0,p,o in res if len(o)>=2]
print('  faults by distance from the store: (distance, stored value right from the second round end on):',sorted(Counter((d,all(o[1:])) for t0,d,o in f).items()))
