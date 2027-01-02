"""Finite program synthesis on binary displacement differences."""
from itertools import product
from functools import lru_cache

Z=(0,0,0)
X=(0,1,1)
Y=(1,0,1)
P=(1,1,0)


def neg(a):
    return tuple(-x for x in a)


def gate(a,b,r):
    return tuple((x+y+r)//3 for x,y in zip(a,b))


def bases(a,b):
    return sorted(set(gate(a,b,r) for r in range(3)))


def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))


def binary(x):
    u=(0,)+x
    return max(u)-min(u)<=1


@lru_cache(None)
def evolve(s):
    a,c,b=s
    choices=[]
    for f in bases(a,b):
        z=sub(f,c)
        if not binary(z):
            continue
        for h,k in product(bases(z,Z),repeat=2):
            l,r=sub(h,a),sub(k,b)
            if binary(l) and binary(r):
                choices.append((l,z,r))
    return choices


def search():
    src=X,Z,Y
    reach={src:0}
    depth=[[src]]
    for n in range(30):
        todo=set()
        for v in depth[-1]:
            for u in evolve(v):
                if u not in reach:
                    todo.add(u)
                    reach[u]=n+1
        if not todo:
            break
        depth.append(sorted(todo))
    assert not todo
    print('reachable',len(reach),'by distance',list(map(len,depth)))
    print('centre',sorted({s[1] for s in reach}))
    print('side',sorted({s[0] for s in reach}))



@lru_cache(None)
def gate_options(l,r,old):
    vals=[sub(t,old) for t in bases(l,r)]
    return [u for u in vals if binary(u)]

def advance(row,k):
    row2=Z,*row,Z
    idx=range(k,len(row),2)
    tab=[gate_options(row2[i],row2[i+2],row[i]) for i in idx]
    for vals in product(*tab):
        seq=list(row)
        seq[k::2]=vals
        yield tuple(seq)

def intersections(t=7,n=16,sign=1):
    src=Z,X,Z,Y,Z
    dst=src if sign>0 else tuple(neg(u) for u in src)
    fore={src}
    for k in range(1,t+1):
        fore={u for v in fore for u in advance(v,(k+1)%2)}
    back={dst}
    for k in range(n,t+1,-1):
        back={u for v in back for u in advance(v,(k+1)%2)}
    qs=[X,Y,P]
    links={}
    for row in fore:
        for i in range((t+1)%2,5,2):
            if row[i] not in qs:
                continue
            left,right=(i-1,i-2),(i+1,i+2)
            for j,l in left,right:
                if not (0<=j<=4 and 0<=l<=4 and row[j]==Z and row[l]==Z):
                    continue
                if any(post[j]==row[i] and post in back for post in advance(row,t%2)):
                    links.setdefault((i,j),set()).add(qs.index(row[i]))
    print(t,n,sign,sorted((k,sorted(v)) for k,v in links.items()))

def reach(a,b,pos,end):
    table={end:None}
    rows=[table]
    for k in range(a,b,pos):
        nex={}
        for v in table:
            for u in advance(v,(k+1)%2):
                nex.setdefault(u,v)
        rows.append(nex)
        table=nex
    return rows


def menus(t=10,n=20):
    src=Z,X,Z,Y,Z
    dst=tuple(neg(u) for u in src)
    fore=reach(1,t+1,1,src)
    back=reach(n,t+1,-1,dst)
    for goal in (X,Y,P):
        links=[]
        for r in fore[-1]:
            if r[1]!=goal or r[2]!=Z or r[3]!=Z:
                continue
            for p in advance(r,t%2):
                if p[2]!=goal or p not in back[-1]:
                    continue
                links.append((r,p))
        r,p=links[0]
        path=[r]
        for d in reversed(fore[1:]):
            path.insert(0,d[path[0]])
        path.append(p)
        for d in reversed(back[1:]):
            path.append(d[path[-1]])
        yield path
