"""Own test of the four-cell device and of what happens when ONE more excited slot is placed anywhere near it (raw rule, sparse, 3-D)."""
from itertools import product,combinations
D=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(P,C):
    n={}
    for r in C:
        for d in D:
            s=(r[0]+d[0],r[1]+d[1],r[2]+d[2]); n[s]=n.get(s,0)+1
    return C,P^frozenset(s for s,m in n.items() if m in(2,3,4))
FS={'a':lambda a,b:a,'b':lambda a,b:b,'parity':lambda a,b:a^b,'pair':lambda a,b:(a,b)}
def table(oldx,newx,T=60):
    runs={}
    for a,b in product((0,1),repeat=2):
        P=frozenset(oldx+([(3,0,0)] if b else [])); C=frozenset(newx+([(0,0,0)] if a else [])); w=[(P,C)]
        for _ in range(T): w.append(step(*w[-1]))
        runs[a,b]=w
    per=next((t for t in range(1,T+1) if all(w[t]==w[0] for w in runs.values())),None)
    first={}
    for t in range(per or T):
        cells=sorted(set().union(*[w[t][0]|w[t][1] for w in runs.values()]))
        # only cells whose content depends on (a,b) matter
        act=[c for c in cells if len({(c in w[t][0],c in w[t][1]) for w in runs.values()})>1]
        col=[{ab:(c in w[t][0],c in w[t][1]) for ab,w in runs.items()} for c in act]
        def det(idx,f): 
            seen={}
            return all(seen.setdefault(tuple(col[i][ab] for i in idx),f(*ab))==f(*ab) for ab in runs)
        # a part's knowledge only depends on which pairs of inputs it separates: sixfold bit sets, no size limit
        prs=list(combinations(runs,2)); sep=[sum(1<<k for k,(x,y) in enumerate(prs) if c[x]!=c[y]) for c in col]
        reach={(0,0)}
        for s in sep: reach={q for u,v in reach for q in((u|s,v),(u,v|s))}
        for nme,f in FS.items():
            need=sum(1<<k for k,(x,y) in enumerate(prs) if f(*x)!=f(*y))
            if nme not in first and any(u&need==need and v&need==need for u,v in reach): first[nme]=t
    return per,first
if __name__=='__main__':
    print('device as given: period, first tick at which it is copied:',table([(1,0,0)],[(2,0,0)]))
    B=[(x,y,z) for x in range(-2,6) for y in range(-2,3) for z in range(-2,3)]
    cnt={}
    for c in B:
        for slot in(0,1):
            if (slot==0 and c in((1,0,0),(3,0,0))) or (slot==1 and c in((2,0,0),(0,0,0))): continue
            o,n=[(1,0,0)],[(2,0,0)]; (o if slot==0 else n).append(c)
            per,f=table(o,n); k=('pair copied' if 'pair' in f else 'limit by kind' if len(f)==3 else 'copied: '+','.join(sorted(f)), 'returns within 60' if per else 'no return in 60'); cnt[k]=cnt.get(k,0)+1
    print('one more excited slot anywhere in an 8x5x5 box:'); [print('  ',*k,v) for k,v in sorted(cnt.items())]
