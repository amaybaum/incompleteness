import itertools
N4=((1,0),(-1,0),(0,1),(0,-1))
def step(st):
    u,v=st;S={}
    for (x,y),a in v.items():
        for dx,dy in N4:
            k=(x+dx,y+dy);S[k]=S.get(k,0)+a
    w={}
    for k in S.keys()|u.keys():
        s=S.get(k,0);b=u.get(k,0)
        r=s//2-b if s%2==0 else b
        if r:w[k]=r
    return v,w
def E(st):
    u,v=st
    return 2*(sum(a*a for a in u.values())+sum(a*a for a in v.values()))-sum(a*sum(v.get((x+dx,y+dy),0) for dx,dy in N4) for (x,y),a in u.items())
def norm(st):
    K=list(st[0])+list(st[1])
    if not K:return (0,0),((),())
    mx=min(k[0] for k in K);my=min(k[1] for k in K)
    return (mx,my),tuple(tuple(sorted((x-mx,y-my,a) for (x,y),a in s.items())) for s in st)
def shift(st,p):return tuple({(x+p[0],y+p[1]):a for (x,y),a in s.items()} for s in st)
def add(*ss):
    o=({},{})
    for s in ss:
        for i in(0,1):
            for k,a in s[i].items():o[i][k]=o[i].get(k,0)+a
    return tuple({k:a for k,a in o[i].items() if a} for i in(0,1))
def neg(st):return tuple({k:-a for k,a in s.items()} for s in st)
