"""many requests one after another: every m-th bit asked back; and the same with 8-bit words exhaustively for two requests"""
from r5 import *
rng=np.random.default_rng(4); X=rng.integers(0,2,(256,26)).astype(np.uint8); T=530
def show(req):
    F=ticks(dev(X,req,T=T),X); return all(len(f)>=1 for f in F),[F[j][-1]-F[j][0] if len(F[j])>1 else None for j,_ in req],sum(len(f)>0 for f in F)
for m in (5,6,7):
    req=[std(1)]; j=1
    while j+m<=21:
        j+=m; best=None
        for d in (0,2,-2,4,-4):
            r=show(req+[(j,std(j)[1]+d)])
            if r[0] and r[1][-1]: best=d; break
        if best is None: print("every",m,": bit",j,"cannot be added at the delays tried"); break
        req.append((j,std(j)[1]+best))
    print("every",m,"-th bit:",[a for a,_ in req],"extra delays",[t-std(a)[1] for a,t in req],show(req),flush=True)
