# SM 3.1 on small rings: what can the group outside two sites know about x1-x2, p1-p2, x1-p2, p1-x2 ?
import numpy as np, itertools as I, sys
def run(q,L,j,T):
    i=0; out=[c for c in range(L) if c not in(i,j)]; m=len(out)
    # all starts: axes digits before (L), now (L)
    A=np.array(list(I.product(range(q),repeat=2*L)),dtype=np.int8); b,x=A[:,:L].copy(),A[:,L:].copy()
    kb,kx=b[:,out].copy(),x[:,out].copy()
    U=np.stack([(x[:,i]-x[:,j])%q==0,(b[:,i]-b[:,j])%q==0,(x[:,i]-b[:,j])%q==0,(b[:,i]-x[:,j])%q==0])
    H=[]
    for t in range(T):
        r1,r2=np.roll(x,-1,1),np.roll(x,-2,1); n=(np.roll(x,1,1)+np.where(r1==0,r2,r1)-b)%q
        b,x=x,n.astype(np.int8); H.append(x[:,out] @ (q**np.arange(m)))
    full=sum(h.astype(np.int64)*(q**m)**k for k,h in enumerate(H))
    # K: everything outside known; H: each outside cell one known digit (now or before)
    def groups(mask): # known part of start
        g=np.zeros(len(A),dtype=np.int64)
        for k,(kk) in enumerate(mask):
            if 'x' in kk: g=g*q+kx[:,k]
            else: g=g*q
            if 'p' in kk: g=g*q+kb[:,k]
            else: g=g*q
        return g
    def det(g,sig):  # for every preparation g: which of 4 comparisons are determined by sig
        S=int(sig.max())+1; key=g*S+sig; ku,inv=np.unique(key,return_inverse=True); cnt=np.bincount(inv)
        G,gi=np.unique(ku//S,return_inverse=True); r=[]
        for u in U:
            s=np.bincount(inv,weights=u); mixed=(s!=0)&(s!=cnt); r.append(np.bincount(gi,weights=mixed)==0)
        return np.array(r)
    res={}
    for name,masks in(('K',[('xp',)*m]),('H',list(I.product(('x','p'),repeat=m))),('U one cell unknown',[tuple('' if k==u else 'xp' for k in range(m)) for u in range(m)]),('U one digit unknown',[tuple(w if k==u else 'xp' for k in range(m)) for u in range(m) for w in 'xp'])):
        tot=0; one=np.zeros(4,int); both=[0,0]; bs=[0,0]
        for M in masks:
            g=groups(M); D=det(g,full); tot+=D.shape[1]; one+=D.sum(1); both[0]+=(D[0]&D[1]).sum(); both[1]+=(D[2]&D[3]).sum()
        res[name]=(tot,one.tolist(),[int(v) for v in both])
    print('q',q,'L',L,'sites 0,%d'%j,'ticks',T,{k:v for k,v in res.items()},flush=True)
print('entries: preparations, [XX,PP,XP,PX] known to the group, [XX&PP, XP&PX together]')
for q,L,T in((2,4,2),(2,4,4),(2,5,1),(2,5,2),(2,5,4),(2,6,2),(2,6,4),(3,4,2),(3,4,4)):
    for j in range(1,L//2+1): run(q,L,j,T)
