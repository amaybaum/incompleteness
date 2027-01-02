import re,sys,itertools
from collections import defaultdict
D=((1,0),(-1,0),(0,1),(0,-1))
SY=[]
for sw in(0,1):
  for fx in(1,-1):
    for fy in(1,-1):
      m=lambda d:((fx*d[0],fy*d[1]) if not sw else (fy*d[1],fx*d[0]))
      SY.append([D.index(m(d)) for d in D])
def act(P,s,a):
    b=[0]*4
    for i in range(4):b[P[i]]=s*a[i]
    return tuple(b)
def canon(i,o): return max((act(P,s,i),act(P,s,o)) for P in SY for s in(1,-1))
def label(i,o):
    i,o=canon(i,o)
    if o==i:return 'pass'
    if o==(i[1],i[0],i[3],i[2]):return 'return'
    return 'turn'
def table(rule):
    t={}
    for i,o in rule:
        for P in SY:
            for s in(1,-1):
                k,v=act(P,s,i),act(P,s,o);assert t.get(k,v)==v;t[k]=v
    return t
def parse(fn):
    for l in open(fn):
        if not l.startswith('HIT'):continue
        E,T,sx,sy=map(int,re.match(r'HIT E=(\d+) T=(\d+) shift (-?\d+),(-?\d+)',l).groups())
        a,b=l.split(' rule')
        seed={}
        for m in re.findall(r'\((-?\d+),(-?\d+):([-\d,]+)\)',a):seed[(int(m[0]),int(m[1]))]=tuple(map(int,m[2].split(',')))
        rule=[(tuple(map(int,x.split(','))),tuple(map(int,y.split(',')))) for x,y in re.findall(r'\[([-\d,]+)>([-\d,]+)\]',b)]
        yield E,T,(sx,sy),seed,rule
def nstep(a,t):
    """independent step: t = table of odd classes; default pass"""
    o={}
    for (x,y),L in a.items():
        S=sum(L)
        if S%2==0: out=[S//2-L[c^1] for c in range(4)]
        else: out=t.get(tuple(L),L)
        for c in range(4):
            if out[c]:
                p=(x+D[c][0],y+D[c][1]);o.setdefault(p,[0]*4)[c]=out[c]
    return {p:tuple(L) for p,L in o.items()}
LONE=((1,0,0,0),(0,1,0,0))
if __name__=="__main__":
    G=defaultdict(list)
    for fn in sys.argv[1:]:
        for E,T,sh,seed,rule in parse(fn):
            t=table(rule+[LONE]);a=seed
            for _ in range(T):a=nstep(a,t)
            assert a=={(p[0]+sh[0],p[1]+sh[1]):L for p,L in seed.items()},(E,seed,rule)
            G[frozenset(canon(*r) for r in rule)].append((E,T,sh,seed))
    print("all hits re-run and confirmed; distinct rule choices",len(G))
    for r,h in sorted(G.items(),key=lambda z:(sum(label(*q)=='turn' for q in z[0]),len(z[0]),z[1][0][0])):
        print(sorted(set((x[0],x[1],tuple(sorted(map(abs,x[2])))) for x in h)),len(h),[(label(*q),)+q for q in sorted(r)])
