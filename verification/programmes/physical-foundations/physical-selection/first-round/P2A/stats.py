import numpy as np, sys
L=32; rng=np.random.default_rng(5); g=np.indices((L,)*3)
D=np.abs(g-L//2).sum(0)
def ns(X): 
    return sum(np.roll(X,s,ax) for ax in range(3) for s in (1,-1))
def evo(X,Y,l,T):
    for _ in range(T): X,Y=Y,X^l[ns(Y)]
    return X,Y
def row(S):
    l=np.array([i in S for i in range(7)],dtype=np.int8)
    # dirt in every uniform history (one representative start per orbit), density .01 per slice
    seen=set();dirt=[]
    for u0 in range(2):
        for v0 in range(2):
            if (u0,v0) in seen: continue
            o=[];u,v=u0,v0
            while (u,v) not in seen: seen.add((u,v));o.append((u,v));u,v=v,u^int(l[6*v])
            X=(np.full((L,)*3,u0)^(rng.random((L,)*3)<.01)).astype(np.int8);Y=(np.full((L,)*3,v0)^(rng.random((L,)*3)<.01)).astype(np.int8)
            X,Y=evo(X,Y,l,60)
            for _ in range(60): u,v=v,u^int(l[6*v])
            sides={(l[1]^l[0]) if y==0 else (l[5]^l[6]) for _,y in o}
            cls='mixed' if len(sides)>1 else ('loud' if 1 in sides else 'silent')
            dirt.append((''.join(str(y) for _,y in o),cls,round(float(((X!=u).mean()+(Y!=v).mean())/2),3)))
    X=(rng.random((L,)*3)<.5).astype(np.int8);Y=(rng.random((L,)*3)<.5).astype(np.int8);Z=Y.copy();Z[L//2,L//2,L//2]^=1
    a,b=evo(X,Y,l,14),evo(X,Z,l,14); m=(D<=14)&((D%2)==0); dam=float((a[1]!=b[1])[m].mean())
    return dirt,round(dam,3)
if __name__=="__main__":
    for s in range(128):
        S={i for i in range(7) if s>>i&1}; R={6-i for i in S}
        if sorted(R)<sorted(S): continue
        d,dm=row(S); print(''.join(map(str,sorted(S))) or '-', 'damage',dm,'dirt',d,flush=True)
