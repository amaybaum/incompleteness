import random
# q=2, digits as bit masks over all start values. cells R=0 and 1..4 (x or p known 0). T: controls c1,c2 on a,b (AND)
N=5; MAXT=3; K=2+4+2*MAXT; M=1<<K; ALL=(1<<M)-1
def var(i):
    b=1<<i; blk=((1<<b)-1)<<b; w=2*b; v=blk
    while w<M: v|=v<<w; w*=2
    return v
V=[var(i) for i in range(K)]
def plan(rng,L):
    ops=[];t=0
    while len(ops)<L:
        k=rng.random()
        if k<.3 and t<MAXT: ops.append(('T',*rng.sample(range(N),4)));t+=1
        elif k<.65: ops.append(('cp',*rng.sample(range(N),2)))
        elif k<.9: ops.append(('turn',rng.randrange(N)))
        else: ops.append(('sh',rng.randrange(N)))
    return ops
def ev(ops,mode,turned):
    x=[V[0]]+[V[1+i] if turned[i] else 0 for i in range(1,N)]; p=[V[1]]+[0 if turned[i] else V[1+i] for i in range(1,N)]
    t=0
    for o in ops:
        if o[0]=='cp': x[o[2]]^=x[o[1]];p[o[1]]^=p[o[2]]
        elif o[0]=='turn': x[o[1]],p[o[1]]=p[o[1]],x[o[1]]
        elif o[0]=='sh': x[o[1]]^=ALL
        elif mode!='none':
            _,c,d,a,b=o
            pa,pb,pc,pd=x[c]&x[d]&x[b],x[c]&x[d]&x[a],x[d]&x[a]&x[b],x[c]&x[a]&x[b]
            p[a]^=pa;p[b]^=pb;p[c]^=pc;p[d]^=pd
            if mode in('both','one'): p[c]^=V[6+2*t]
            if mode=='both': p[d]^=V[7+2*t]
            t+=1
    R=[(V[0],V[1]),(V[0],ALL^V[1]),(ALL^V[0],V[1]),(ALL^V[0],ALL^V[1])]
    cls=[ALL]
    for y in x: cls=[z for c in cls for z in(c&y,c&~y) if z]
    g=s=0
    for c in cls:
        n=[bin(c&a&b).count('1') for a,b in R]; g+=max(n); s+=sum(n) if max(n)==sum(n) else 0
    return g/M,s/M
rng=random.Random(5); n=3000; res={m:[0,0,0] for m in('bare','one','both','none')}
for _ in range(n):
    ops=plan(rng,rng.randint(6,16));tu=[rng.random()<.5 for _ in range(N)]
    for m in res:
        g,s=ev(ops,m,tu); r=res[m]; r[0]+=g>.5; r[1]+=s>0; r[2]=max(r[2],g)
print(n,"plans; mode: plans with best guess>1/2, plans with some certain opening, best guess"); print(res)
