# 3x1x1, q=3, rounded law: which starts, and T6: at/after a moment when x is a fact, best guess of p from any fact
import itertools
q=3;L=3
def st(s):
    u,b=s[:3],s[3:]
    return tuple(((4*u[i]+u[(i+1)%3]+u[i-1]+1)//3-b[i])%q for i in range(3))+tuple(u)
recs=list(itertools.product(range(3),repeat=2))
parts=[((0,),(1,2)),((1,),(0,2)),((2,),(0,1))]
def meet(rows,C,D):
    par=list(range(9))
    def f(a):
        while par[a]!=a:a=par[a]
        return a
    for S in (C,D):
        m={}
        for k,r in enumerate(rows):
            key=tuple(r[i] for c in S for i in (c,c+3)); 
            if key in m: par[f(k)]=f(m[key])
            else: m[key]=k
    g={}
    for k in range(9): g.setdefault(f(k),[]).append(k)
    return list(g.values())
def guess(M,c): return sum(max(sum(recs[k][c]==v for k in B) for v in range(3)) for B in M)
xs=[];ps=[];worst=0
for o in itertools.product(range(3),repeat=4):
    rows=[(x,o[0],o[1],p,o[2],o[3]) for x,p in recs];r0=rows;t=0;gx=gp=0;tx=None;later=0;same=0
    while 1:
        t+=1;rows=[st(r) for r in rows]
        a=b=0
        for C,D in parts:
            M=meet(rows,C,D);X,P=guess(M,0),guess(M,1);a=max(a,X);b=max(b,P)
            if X==9: same=max(same,P)
        if a==9 and tx is None:tx=t
        if tx and t>=tx: later=max(later,b)
        gx=max(gx,a);gp=max(gp,b)
        if rows==r0:break
    if gx==9:xs.append((o,tx,t,'p at same moment %d/9, later %d/9'%(same,later)))
    if gp==9:ps.append((o,t))
print('x-starts (now2,now3,before2,before3), first time, recurrence');[print(' ',v) for v in xs]
print('p-starts',[v[0] for v in ps]); print('p = time mirror of x:',sorted((o[2],o[3],o[0],o[1]) for o,*_ in xs)==sorted(v[0] for v in ps))
