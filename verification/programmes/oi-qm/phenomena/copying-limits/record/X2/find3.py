import sys,random,raw3d
dims=tuple(map(int,sys.argv[1:4])); np_,R,T,seed,n=map(int,sys.argv[4:9]); rnd=random.Random(seed); best=0
for it in range(n):
    w=[]
    for _ in range(np_):
        a=rnd.randrange(3); f={j for j in range(-2,dims[a]+1) if rnd.random()<.5} or {0}; w.append((a,f))
    o=raw3d.report(dims,w,R,sum(dims)-1,[T],True); s=min(min(x[3],x[4]) for x in o)
    if s>best: best=s; print(s,"of",o[0][2],w,[x[3:] for x in o],flush=True)
    if s==o[0][2]: break
