"""U3: raw rounded rule, q=2, 3-D box.  A mover leaves along +z.  Does it ever tell the start region anything again?
Compare run A (mover) and run B (no mover).  Clean stripes ahead: never.  With other prepared marks ahead: search."""
import numpy as np, sys
def bg(t,sh):
    x,y,z=np.indices(sh); return ((t//2+x+y)%2).astype(np.uint8)
def step(old,new):
    s=sum(np.roll(new,d,a) for a in(1,2,3) for d in(1,-1))      # batch axis 0
    return old^((s>=2)&(s<=4)).astype(np.uint8)
def run(marks,T,sh):
    """marks: list (one per batch item) of cells (slice, x,y,z), slice 0 = older (t=-1), 1 = newer (t=0)"""
    B=len(marks); o=np.repeat(bg(-1,sh)[None],B,0); n=np.repeat(bg(0,sh)[None],B,0)
    for b,m in enumerate(marks):
        for (s,x,y,z) in m: (n if s else o)[b,x,y,z%sh[2]]^=1
    out=[n]
    for _ in range(T): o,n=n,step(o,n); out.append(n)
    return out
if __name__=="__main__":
    N=int(sys.argv[1]) if len(sys.argv)>1 else 1500
    sh=(12,12,96); c=6; z0=32; T=30; rng=np.random.default_rng(5)
    one=[(1,c,c,z0)]
    a=run([one],T,sh); b=run([[]],T,sh)
    for t in range(T+1):
        assert (b[t][0]==bg(t,sh)).all()
        d=np.argwhere(a[t][0]!=b[t][0]); 
        want=[[c,c,z0]] if t==0 else [[c,c,z0-t],[c,c,z0+t]]
        assert d.tolist()==want,(t,d.tolist())
    print("clean stripes: difference = two movers at z0-t, z0+t only, t<=%d; nothing returns"%T)
    found={}; tried={1:0,2:0,3:0}
    for start in range(0,N,50):
        obs=[]
        for _ in range(50):
            k=int(rng.integers(1,4)); m=[]
            while len(m)<k:
                s=int(rng.integers(0,2)); x,y=c+int(rng.integers(-1,2)),c+int(rng.integers(-1,2)); z=z0+int(rng.integers(4,12))
                if (x+y+z+s)%2!=(c+c+z0+1)%2 or (s,x,y,z) in m: continue   # same half-world as the mover
                m.append((s,x,y,z))
            obs.append(m); tried[k]+=1
        A=run([one+m for m in obs],T,sh)[T]; Bb=run(obs,T,sh)[T]
        for i,m in enumerate(obs):
            d=np.argwhere(A[i]!=Bb[i]); 
            back=[p for p in d.tolist() if p[2]<z0 and p[2]>z0-T+1]
            if back: found.setdefault(len(m),[]).append((len(back),len(d),m))
    print("obstacles tried by number of marks",tried,"; with a returned trace",{k:len(v) for k,v in found.items()})
    for k in sorted(found):
        for r in sorted(found[k])[:3]: print(k,r)
