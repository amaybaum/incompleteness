# larger blocks: random contents and all their one-slot changes, one fixed random sheet word: does every changed slot show outside, on even and on odd cells, at one tick? [numerical]
import sys,random,numpy as np,raw3d
def run(d,np_,R,T,seed,kind):
    rnd=random.Random(seed); dims=(d,d,d); word=[(a:=rnd.randrange(3),{j for j in range(-2,d+1) if rnd.random()<.5} or {0}) for _ in range(np_)]
    n=2*R+1; ax=np.arange(-R,R+1); g=np.meshgrid(ax,ax,ax,indexing='ij'); l=sum(g); s0=3*d-1; box=np.zeros(l.shape,bool); box[(slice(R,R+d),)*3]=True
    res=[]
    for w in (0,1):
        cells=[c for c in np.argwhere(box)]; W=(len(cells)+1+63)//64; full=np.uint64(2**64-1); nr=np.random.default_rng(seed+5)
        S=[]
        for shift in (-1,0):
            X=np.zeros(l.shape,bool)
            for k,(a,f) in enumerate(word):
                for par in (0,1): X|=((l+shift)==s0+4*k+par)&np.isin(g[a],list(f))
            assert not (X&box).any()
            if kind=='random': X|=box&(nr.random(l.shape)<.5)
            if kind=='ones': X|=box
            S.append(np.where(X[...,None],full,np.uint64(0))*np.ones(W,np.uint64))
        for j,c in enumerate(cells): # content j+1 differs in cell j, in the slot of world w
            slot=1 if (sum(c-R))%2==w else 0; S[slot][tuple(c)+((j+1)//64,)]^=np.uint64(1<<((j+1)%64))
        P,C=S
        for t in range(T): P,C=raw3d.step(P,C)
        for q in (0,1):
            m=(l%2==q)&~box; res.append(raw3d.classes2(np.concatenate([P[m],C[m]],0),len(cells)+1))
    return len(cells)+1,res
if __name__=="__main__":
    d,np_,R,T=map(int,sys.argv[1:5])
    for kind in ('empty','random','ones'): print(d,kind,[run(d,np_,R,T,s,kind) for s in (1,2)],flush=True)
