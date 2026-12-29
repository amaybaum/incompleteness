import random,collections
R=random.Random(3)
# H4 front lemma in the gas rule (p,p,r,r)->(r,r,p,p) (energy a^2, momentum per axis exact): front either never passes its start or, once it moves out, runs 1 per tick for ever
C=((1,0),(-1,0),(0,1),(0,-1))
def st(a):
    n=collections.defaultdict(lambda:[0]*4)
    for (x,y,c),v in a.items():n[x,y][c]=v
    r={}
    for (x,y),v in n.items():
        if v[0]==v[1] and v[2]==v[3]:v=[v[2],v[3],v[0],v[1]]
        for c,q in enumerate(v):
            if q:r[x+C[c][0],y+C[c][1],c]=q
    return r
bad=0;minw=99
for _ in range(3000):
    a={(R.randrange(4),R.randrange(4),R.randrange(4)):R.choice((1,2)) for _ in range(R.randint(1,8))}
    f=[max(k[0] for k in a)];w=[]
    for t in range(25):a=st(a);f.append(max(k[0] for k in a));w.append(max(max(k[i] for k in a)-min(k[i] for k in a) for i in(0,1)))
    out=False
    for p,q in zip(f,f[1:]):
        if out and q!=p+1:bad+=1
        out|=q>f[0] or False
        if q>p+1:bad+=1
    minw=min(minw,w[-1])
print('front lemma violations in 3000 seeds',bad,'smallest width after 25 ticks',minw)
# counterexample to "sum over several cells": 1 axis. carriers F (forward, energy 2), B (backward, energy 1). node map on isolated pairs: (F at x,B at x-3)<->(F at x-1,B at x); then stream
def blk(F,B):
    if F-B==3:return F-1,F
    if B-F==1:return B,B-3
    return F,B
F,B=0,-3;tr=[]
for t in range(1000):
    F,B=blk(F,B);F+=1;B-=1;tr.append((F,B))
print('pair in block rule: states',tr[:6],'... after 1000 ticks',tr[-1],'energy 3, block energy and momentum 2-1=1 exact, speed',(tr[-1][0]-tr[-3][0])/2)
