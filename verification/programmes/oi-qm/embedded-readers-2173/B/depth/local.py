"""Bounded alternating-time stripe launcher survey."""
import numpy as np
from itertools import product, combinations
from explore import frames, run

tasks=tuple(frames)
target={t:[run(t)[u].get(-12,0) for u in range(2,41)] for t in tasks}


def rows(width,amp=2):
    yield from product(range(-amp,amp+1), repeat=width)


def project(entries,where):
    lo=-48
    m=len(entries)
    a=np.zeros((m,64),dtype=np.int16)
    b=a.copy()
    for k,w in enumerate(where):
        (a if w%2 else b)[:,w-lo]=np.array([e[k] for e in entries])
    fit=np.ones((m,3),dtype=bool)
    indexes=np.arange(m)
    for step in range(39):
        match=np.array([target[t][step] for t in tasks])[None,:]
        fit &= b[:,-12-lo,None]==match
        alive=(fit.any(axis=1)&(np.abs(b).max(axis=1)<=3)
               &(b[:,0]==0)&(b[:,-1]==0))
        if not alive.all():
            indexes,a,b,fit=(x[alive] for x in (indexes,a,b,fit))
        if step!=38:
            a,b=b,(np.roll(b,-1,axis=1)+np.roll(b,1,axis=1)+1)//3-a
    return [[entries[i] for i in indexes[passrow]] for passrow in fit.T]


def search(width=7,anchor=-14):
    loc=tuple(range(anchor,anchor-width,-1))
    out=[[] for _ in tasks]
    n=0
    group=[]
    for row in rows(width):
        group.append(row)
        if len(group)==5000:
            for o,p in zip(out,project(group,loc)):
                o.extend(p)
            n+=len(group)
            group=[]
    for o,p in zip(out,project(group,loc)):
        o.extend(p)
    print(loc,'offered',n+len(group),'profiles',*[len(p) for p in out])
    return loc,out


def merge(loc,out,nchoice=3):
    for k in range(len(loc)+1):
        matches=[]
        for vary in combinations(range(len(loc)),k):
            maps=[{} for _ in tasks]
            for m,pool in zip(maps,out):
                for row in pool:
                    key=tuple(x if j not in vary else None for j,x in enumerate(row))
                    m.setdefault(key,[]).append(row)
            for selected in combinations(range(3),nchoice):
                overlap=set.intersection(*(set(maps[j]) for j in selected))
                for key in overlap:
                    options=[min(maps[j][key],key=lambda xs:sum(map(abs,xs))) for j in selected]
                    matches.append((tuple(tasks[j] for j in selected),tuple(loc[j] for j in vary),options))
        if matches:
            print('variable stripes',k,'common keys',len(matches))
            for key in sorted(matches,key=lambda z:sum(sum(map(abs,row)) for row in z[2]))[:5]:
                print('  example',key)
            return matches
    return []


if __name__=='__main__':
    loc,out=search()
    merge(loc,out)
    for pair in combinations(range(3),2):
        keep=[pool if j in pair else [] for j,pool in enumerate(out)]
        merge(loc,keep,2)
