"""writes SelfMade.lean: the trajectories (as numbers, bit 3(x+1)+y) are produced here and CHECKED by the Lean kernel against the raw rule."""
def cnt(b,x,y): return sum(b>>(3*X+Y)&1 for X,Y in((x+1,y),(x-1,y),(x,y+1),(x,y-1)) if 0<=X<3 and 0<=Y<3)
def st(a,b): return sum(((a>>(3*x+y)&1)^(2<=cnt(b,x,y)<=4))<<(3*x+y) for x in range(3) for y in range(3))
def bit(x,y): return 1<<(3*(x+1)+y)
def traj(a,b,n):
    L=[a,b]
    for _ in range(n): L.append(st(L[-2],L[-1]))
    return L
def ready(u,v): return traj(bit(0,1)|bit(1,1), bit(0,0)|bit(0,2)|bit(1,0)|bit(1,2)|u*bit(0,1)|v*bit(1,1),5)
pre={(u,v):ready(u,v) for u in(0,1) for v in(0,1)}
B=lambda b:'true' if b else 'false'
rows_pre='\n'.join(f'  | {B(u)}, {B(v)} => {pre[u,v]}' for u in(0,1) for v in(0,1))
rows_run=[]
for u in(0,1):
    for v in(0,1):
        for p in(0,1):
            for c in(0,1):
                a,b=pre[u,v][-2:]; assert not (a|b)&1
                L=traj(a|p,b|c,60); assert L[-2:]==L[:2]
                rows_run.append(f'  | {B(u)}, {B(v)}, {B(p)}, {B(c)} => {L}')
T=open('SelfMade.tmpl').read().replace('@PRE',rows_pre).replace('@RUN','\n'.join(rows_run))
open('SelfMade.lean','w').write(T)
