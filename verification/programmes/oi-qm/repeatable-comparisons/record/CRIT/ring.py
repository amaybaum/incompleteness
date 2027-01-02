"""Own program, SM 3.1. All cells outside sites 0,j are watched for T ticks. For how many surroundings (K all known, H one digit per outside cell known) are XX and PP both fixed by what is seen? T until the count stops changing."""
import numpy as np, itertools as I
def go(q,L,j,Ts):
    A=np.array(list(I.product(range(q),repeat=2*L)),dtype=np.int64); b,x=A[:,:L].copy(),A[:,L:].copy(); out=[c for c in range(L) if c not in(0,j)]
    xx=(x[:,0]-x[:,j])%q==0; pp=(b[:,0]-b[:,j])%q==0; b0,x0=b.copy(),x.copy(); seen=np.zeros(len(A),dtype=np.int64); res=[]
    pw=q**np.arange(len(out))
    for t in range(1,max(Ts)+1):
        n=np.empty_like(x)
        for i in range(L): n[:,i]=(x[:,i-1]+np.where(x[:,(i+1)%L]==0,x[:,(i+2)%L],x[:,(i+1)%L])-b[:,i])%q
        b,x=x,n; seen=np.unique(seen*pw[-1]*q+x[:,out] @ pw,return_inverse=True)[1]
        if t in Ts:
            r={}
            for nm,masks in(('K',[None]),('H',list(I.product((0,1),repeat=len(out))))):
                tot=good=0
                for M in masks:
                    if M is None: g=(np.hstack([b0[:,out],x0[:,out]]) @ (q**np.arange(2*len(out))))
                    else: g=np.stack([(x0 if m else b0)[:,c] for m,c in zip(M,out)],1) @ pw
                    k=np.unique(g*(seen.max()+1)+seen,return_inverse=True)[1]; c=np.bincount(k); ok=np.ones(len(A),bool)
                    for u in(xx,pp): s=np.bincount(k,weights=u); ok&=((s==0)|(s==c))[k]
                    G=np.unique(g,return_inverse=True)[1]; tot+=G.max()+1; good+=int((np.bincount(G,weights=~ok)==0).sum())
                r[nm]=f'{good}/{tot}'
            res.append((t,r))
    print('values',q,'ring',L,'sites 0,%d'%j,res,flush=True)
for q,L,j,Ts in((2,4,1,(4,8,24)),(2,4,2,(4,8,24)),(2,5,1,(4,8,24)),(2,5,2,(4,8,24)),(3,4,1,(8,12,60)),(3,4,2,(8,12,60))): go(q,L,j,Ts)
for j in(1,2,3): go(2,6,j,(4,8))
