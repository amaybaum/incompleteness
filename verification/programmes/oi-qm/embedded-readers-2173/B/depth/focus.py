"""Test alternate initialization times for a localized stripe selector."""
from local import search, tasks
from material import stripe
from explore import advance
from itertools import combinations


def traces(loc,out):
    collect=[]
    fails=[]
    for group in out:
        cells=[]
        for row in group:
            h=stripe(dict(zip(loc,row)))
            h[1]={k:v for k,v in h[1].items() if v}
            h[2]={k:v for k,v in h[2].items() if v}
            for t in range(3,8):
                h[t]=advance(h[t-2],h[t-1])
            for t in range(0,-9,-1):
                try:
                    h[t]=advance(h[t+2],h[t+1])
                except AssertionError:
                    break
            cells.append((row,h))
        collect.append(cells)
    return collect


def focus(loc,out,span):
    tr=traces(loc,out)
    for t in range(-7,8):
        keys=[{} for _ in tasks]
        usable=[]
        for m,pool in zip(keys,tr):
            n=0
            for row,h in pool:
                if t-1 not in h:
                    continue
                pair={**h[t-1],**h[t]}
                n+=1
                for v in span:
                    if (t+v)%2==1:
                        continue
                    key=(v,tuple(sorted((k,x) for k,x in pair.items() if k!=v)))
                    m.setdefault(key,[]).append((pair.get(v,0),row))
            usable.append(n)
        counts=[len(set(keys[i])&set(keys[j])) for i,j in combinations(range(3),2)]
        joint=set.intersection(*map(set,keys))
        print(t,usable,counts,len(joint))
        if joint:
            v,k=min(joint,key=lambda u:(len(u[1]),sum(abs(z) for w,z in u[1]),u))
            print('triple',v,k,*(keys[i][(v,k)] for i in range(3)))
        if t in (-7,2,5):
            for i,j in combinations(range(3),2):
                overlap=set(keys[i])&set(keys[j])
                if overlap:
                    v,k=min(overlap,key=lambda u:(len(u[1]),sum(abs(z) for w,z in u[1]),u))
                    print('pair',i,j,v,k,keys[i][(v,k)],keys[j][(v,k)])


if __name__=='__main__':
    focus(*search(),range(-25,-10))
