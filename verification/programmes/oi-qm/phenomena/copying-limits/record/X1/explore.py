import numpy as np
rng=np.random.default_rng(3)
F=lambda s:(s+1)//3%2
def nb(C,pad):  # sum of six neighbours; pad = dict axis->(low,high) constant outside, else periodic
    s=0
    for ax in range(3):
        for d in(1,-1):
            r=np.roll(C,d,ax)
            if ax in pad:
                i=[slice(None)]*3; i[ax]=0 if d==1 else -1; r=r.copy(); r[tuple(i)]=pad[ax][0 if d==1 else 1]
            s=s+r
    return s
def st(P,C,pad,add=False):
    s=nb(C,pad); return C,((s if add else F(s))^P if not add else (s+P)%2)
# 1. sandwich: z<0 all 0, z>0 all 1, layer z=0 arbitrary
bad=0
for tr in range(30):
    L=12;Zs=7;P=np.zeros((L,L,Zs),int);C=P.copy();P[:,:,4:]=1;C[:,:,4:]=1
    P[:,:,3]=rng.integers(0,2,(L,L));C[:,:,3]=rng.integers(0,2,(L,L))
    diag=tr%2
    if diag:
        p,c=rng.integers(0,2,(2,L)); u=np.add.outer(np.arange(L),np.arange(L))%L; P[:,:,3]=p[u];C[:,:,3]=c[u]
    p2,c2=P[:,:,3].copy(),C[:,:,3].copy()
    for t in range(40):
        P,C=st(P,C,{2:(0,1)})
        m=sum(np.roll(c2,d,a) for a in(0,1) for d in(1,-1)); p2,c2=c2,p2^((m>=1)&(m<=3)); 
        bad+=(C[:,:,3]!=c2).any()+(C[:,:,:3]!=0).any()+(C[:,:,4:]!=1).any()
        if diag:
            p,c=c,(np.roll(c,1)+np.roll(c,-1)+p)%2; bad+=(C[:,:,3]!=c[u]).any()
print('sandwich violations',bad)
# 2. standing half-known law: c-world noise in x<=0, rail from x=3 on, S inserted at x=2 in the c-world only
def rail(x,y,z): return x>=1 and ((x%4==1 and (y,z)==(1,0)) or (x%4==2 and (y,z)==(0,1)) or (x%4==3 and (y,z)==(-1,0)) or (x%4==0 and (y,z)==(0,-1)))
Lx,Ly=34,16;o=8;yc=8
def standing(sig,wait,ticks,noise=True):
    P=np.zeros((Lx,Ly,Ly),int);C=P.copy()
    X,Y,Zz=np.indices((Lx,Ly,Ly)); par=(X-o+Y-yc+Zz-yc)%2
    # c-world at tick 0: newer slot of even cells, older slot of odd cells (relative to S at x=o, tick 'wait' even)
    nz=rng.integers(0,2,P.shape)
    c0=np.where(X<=o-2,nz,0) if noise else np.zeros_like(P)
    for x in range(1,Lx-o-1):
        for y in(-1,0,1):
            for z in(-1,0,1):
                if rail(x,y,z): c0[o+x,yc+y,yc+z]=1
    p0=rng.integers(0,2,P.shape)            # p-world: random everywhere
    C=np.where(par==0,c0,p0);P=np.where(par==1,c0,p0)
    pad={0:(0,0)}
    for t in range(wait): P,C=st(P,C,pad)
    ok=all(C[o+x,yc+y,yc+z]==rail(x,y,z) if par[o+x,yc+y,yc+z]==0 else P[o+x,yc+y,yc+z]==rail(x,y,z) for x in range(1,20) for y in(-1,0,1) for z in(-1,0,1))
    C[o,yc,yc]=sig        # the source is brought in
    out=[]
    for t in range(ticks+1): out.append(int(C[o+t,yc,yc])); P,C=st(P,C,pad)
    return ok,out
r=[standing(s,w,20) for s in(0,1) for w in(0,40,200) for _ in range(4)]
print('standing rail intact beside noise:',all(a for a,_ in r),'signal exact:',all(set(out)=={s} for (s,w),(a,out) in zip([(s,w) for s in(0,1) for w in(0,40,200) for _ in range(4)],r)))
