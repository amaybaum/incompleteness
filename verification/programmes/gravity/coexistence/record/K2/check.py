"""check.py: raw rule at q=2 (numpy, written separately from the C++ search and from why.py). Decision rules are fixed in the asserts."""
import numpy as np,random,itertools
bad=[]
def ck(n,ok,*i):
    print('ok  ' if ok else 'BAD ',n,*i,flush=True)
    if not ok: bad.append(n)
A,B,L=12,12,260;x,y,z=np.indices((A,B,L));M=130
def step(p,c): return c,((sum(np.roll(c,s,a) for a in range(3) for s in(1,-1))+1)//3-p)%2
S={'stripes':(x+y)%2,'sheets':((x%3==0)^(y%2==1)).astype(int),'tiles':((x%3==0)^(y%3==0)^True).astype(int)}
bg=lambda n,t:(S[n]+t//2)%2
def go(n,errs,T,ph=0):   # errs: (tick,x,y,z); returns wrong sets per tick, start slices ph, ph+1
    p,c=bg(n,ph),bg(n,ph+1);out=[]
    for t in range(ph,ph+T):
        if t==ph:
            for e in errs:
                if e[0]==ph: p[e[1:]]^=1
        else:
            if t>ph+1: p,c=step(p,c)
            for e in errs:
                if e[0]==t: c[e[1:]]^=1
        out.append((p if t==ph else c)!=bg(n,t))
    return out
for n in S:
    p,c=bg(n,0),bg(n,1);ok=True
    for t in range(2,14): p,c=step(p,c);ok&=np.array_equal(c,bg(n,t))
    s=S[n];m=sum(np.roll(s,d,a) for a in range(3) for d in(1,-1));ck(n+': solves the rule, period 4, neighbour sums 2..4',ok and set(np.unique(m))<={2,3,4},'share of cells that react to one neighbour %.3f'%(m!=3).mean())
# control: an unbalanced colouring is not a background of this form
s=((x+y+z)%2).astype(int);p,c=s,s.copy();p,c=step(p,c);ck('control: 3-D checkerboard (sums 0 and 6) does not run 0,0,1,1',not np.array_equal(c,1-s))
# general balanced colouring, random walls: aperiodic
rng=random.Random(4)
def walls(m):
    w=[0]*m
    while True:
        w=[rng.random()<.3 for _ in range(m)]
        if sum(w)%2==0 and not any(w[i] and w[(i+1)%m] for i in range(m)): return np.cumsum(w)
wx,wy=walls(A),walls(B);s=(x+y+wx[x]+wy[y])%2;m=sum(np.roll(s,d,a) for a in range(3) for d in(1,-1));p,c=s.copy(),s.copy();ok=True
for t in range(2,14): p,c=step(p,c);ok&=np.array_equal(c,(s+t//2)%2)
ck('irregular walls (no two adjacent) give backgrounds as well',ok and m.min()>=2 and m.max()<=4)
# every single error, 4 phases
for n,cells in (('stripes',[(4,4),(4,5)]),('sheets',list(itertools.product(range(3,6),(4,5)))),('tiles',list(itertools.product(range(3,6),range(3,6))))):
    res={}
    for ph in range(4):
        for (i,j) in cells:
            o=go(n,[(ph+1,i,j,M)],70,ph);k=(max(int(e.sum()) for e in o[40:]),any(bool(q[:,:,M-9:M+10].any()) for q in o[-4:]));res[k]=res.get(k,0)+1
    ck(n+': every single error keeps at most 3 wrong cells per slice',max(k[0] for k in res)<=3,'(wrong cells, still in window): count',res)
# the two sources
def src(n,z): return (z==1 and n%2==0) or (2<=z<=n+1 and (n+1-z)%4==0) or (z<=0 and -z<=n+1 and (n+1+z)%4==0)
o=go('sheets',[(1,3,4,M),(3,4,4,M+1)],100)
ok=all(o[n+2][3,4,k]==src(n,k-M) for n in range(98) for k in range(M-110,M+111)) and all(o[t].sum()==o[t][3,4].sum()+(t>=3 and t%2==1) for t in range(100))
ck('sheets: pair (signal cell, inert side cell two ticks later) = the formula of inert_pair_grows, 98 ticks',ok,'wrong cells at ticks 24,48,96:',[int(o[t].sum()) for t in(24,48,96)])
s0=lambda n,z:(z==1 and n%2==0) or (2<=z<=n+1 and (n-z)%6==5) or (z<=0 and n+z>=5 and (n+z)%6==5)
s1=lambda n,z:(z==1 and n%2==1) or (z>=2 and z+2<=n and (n-z)%6==2) or (z<=0 and n+z>=2 and (n+z)%6==2)
def two(n): return go(n,[(0,3,4,M+1),(1,3,4,M+2),(1,3,5,M+1)],100)
o=two('stripes');ok=all(o[n][3,4,k]==s0(n,k-M) and o[n][3,5,k]==s1(n,k-M) for n in range(100) for k in range(M-110,M+111)) and all(e.sum()==e[3,4:6].sum() for e in o)
ck('stripes: signal + one wrong cell beside it = the formula of signal_and_error_grow, 100 ticks',ok,[int(o[t].sum()) for t in(24,48,96)])
o2=go('stripes',[(1,3,4,M),(3,3,5,M+1)],100);ck('stripes: two single errors, the second two ticks later beside the runner, also make a source',int(o2[-1].sum())>30,int(o2[-1].sum()))
o=go('sheets',[(1,3,4,M),(3,4,4,M+3)],100);ck('control: the same pair at another height stays small',int(o[-1].sum())<=5,int(o[-1].sum()))
# every finite error on the lines clears; tiles: all lines at once
for n,lines in (('tiles',[(i,j) for i in range(0,A,3) for j in range(0,B,3)]),('sheets',[(i,j) for i in range(0,A,3) for j in range(0,B,2)])):
    ok=True;last=0
    for trial in range(4):
        e=[(s,i,j,M+k) for (i,j) in lines for s in(0,1) for k in range(-6,7) if rng.random()<.5];o=go(n,e,100)
        mask=np.zeros((A,B),bool);mask[tuple(zip(*lines))]=True;ok&=all(not q[~mask].any() for q in o)
        for t,q in enumerate(o):
            if q[:,:,M-6:M+7].any(): last=max(last,t)
    ck(n+': random errors on every marked line at once: window clean, other cells untouched',ok and last<=48,'errors about',len(e),'last tick',last)
# confinement
ok=True;g=[]
for trial in range(4):
    # a tile is centred on (3a,3b): columns 3a-1..3a+1
    e=[(s,i,j,M+k) for i in range(2,5) for j in range(2,5) for s in(0,1) for k in range(-3,4) if rng.random()<.5];o=go('tiles',e,100)
    ok&=all(q.sum()==q[2:5,2:5].sum() for q in o);g.append((int(o[50].sum()),int(o[99].sum())))
ck('tiles: errors filling one 3x3 tube never leave it',ok,'wrong cells at ticks 50, 99:',g)
ok=True
for trial in range(4):
    e=[(s,i,j,M+k) for i in range(4,8) for j in range(4,8) for s in(0,1) for k in range(-3,4) if rng.random()<.5];o=go('sheets',e,100);ok&=all(q.sum()==q[4:8,4:8].sum() for q in o)
ck('sheets: errors in a rectangle of columns never leave it',ok)
print('all as expected' if not bad else 'FAILED '+str(bad))
