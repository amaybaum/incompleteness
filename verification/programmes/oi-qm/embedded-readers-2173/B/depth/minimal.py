"""Minimize number and spatial spread of changed stripe positions."""
from itertools import combinations
from focus import search,traces
from material import score, stationary, expected


def match(tr,t,n,simul):
    span=range(-24,-10) if not simul else range(-24+t%2,-10,2)
    keys=[{} for _ in tr]
    # Start with the rarer profile groups, then build keys only where required.
    order=sorted(range(3),key=lambda j:len(tr[j]))
    for jj,j in enumerate(order):
        m,pool=keys[j],tr[j]
        match_previous=keys[order[jj-1]] if jj else None
        for row,h in pool:
            if t-1 not in h:
                continue
            pair={**h[t-1],**h[t]}
            if jj==2:
                options=(w for w in combinations(span,n) if w in pair_support)
            else:
                options=combinations(span,n)
            for v in options:
                key=(v,tuple(sorted((k,x) for k,x in pair.items() if k not in v)))
                if jj and key not in match_previous:
                    continue
                m.setdefault(key,[]).append((tuple(pair.get(z,0) for z in v),row))
        pair_support={v[0] for v in m}
    joint=set.intersection(*map(set,keys))
    order=lambda k:(max(k[0])-min(k[0]),len(k[1]),sum(abs(z) for w,z in k[1]),k)
    print('seed',t,'controls',n,'simultaneous',simul,'shared',len(joint))
    if joint:
        key=min(joint,key=order)
        choices=[min(m[key],key=lambda g:(sum(map(abs,g[0])),g[0])) for m in keys]
        print(' best',key,*choices)
        return key,choices
    return None


if __name__=='__main__':
    base=stationary()
    loc,out=search()
    tr=traces(loc,out)
    for t in (2,1,-6,-7,0):
        for simul in (True,False):
            for n in range(2,4):
                result=match(tr,t,n,simul)
                if result:
                    key,choose=result
                    print(' exact transfer',*(score(base,z,dict(zip(loc,row)))
                          for z,(_,row) in zip(expected,choose)))
                    break
