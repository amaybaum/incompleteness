import numpy as np,time,sys
P=32749
def rank(M):
    M=M.astype(np.int64)%P; r=0; n,m=M.shape
    for j in range(m):
        nz=np.nonzero(M[r:,j])[0]
        if len(nz)==0: continue
        i=r+nz[0]
        if i!=r: M[[r,i]]=M[[i,r]]
        M[r,j:]=M[r,j:]*pow(int(M[r,j]),P-2,P)%P
        rows=r+1+np.nonzero(M[r+1:,j])[0]
        if len(rows): M[rows,j:]=(M[rows,j:]-np.outer(M[rows,j],M[r,j:]))%P
        r+=1
        if r==n: break
    return r
rng=np.random.default_rng(1)
nb=lambda y:sum(np.roll(y,s,a) for a in range(1,y.ndim) for s in(1,-1))
def feats(p,y,win,q,stag):
    idx=np.zeros(p.shape,int)
    for w,sh in win:
        f=p if w=='p' else y
        for a,s in enumerate(sh): f=np.roll(f,-s,a+1)
        idx=idx*q+f
    n=p.shape[0]; sg=(-1)**(np.indices(p.shape[1:]).sum(0)) if stag else np.ones(p.shape[1:],int)
    R=np.zeros((n,q**len(win)),int); np.add.at(R,(np.repeat(np.arange(n),idx[0].size),idx.reshape(n,-1).ravel()),np.tile(sg.ravel(),n)); return R
def test(G,win,q,N,mod,extra=60):
    out=[]
    for stag in(0,1):
        K=q**len(win)+extra; p,y=rng.integers(0,q,(K,)+N),rng.integers(0,q,(K,)+N)
        s=nb(y); s=s%q if mod else s; y2=(G[s]-p)%q
        M=feats(p,y,win,q,stag); D=feats(y,y2,win,q,stag)-M
        M0=np.concatenate([M-M[:1]]) ; out.append(rank(M0)-rank(D))   # dimension of non-constant conserved totals
    return out
L2=[('p',(0,0)),('p',(1,0)),('p',(0,1)),('y',(0,0)),('y',(1,0)),('y',(0,1))]
L1=[('p',(0,)),('p',(1,)),('p',(2,)),('y',(0,)),('y',(1,)),('y',(2,))]
which=sys.argv[1]
if which=='a':
    for g in((0,0,0),(0,1,2),(1,0,0),(0,1,1),(0,2,1),(0,0,1)):
        t=time.process_time(); print("Z/3 G",g,"d=2 [uniform, staggered] extra:",test(np.array(g),L2,3,(4,4),True)," d=1:",test(np.array(g),L1,3,(8,),True),"%.1fs"%(time.process_time()-t),flush=True)
else:
    for q in(4,5):
        G=(np.arange(4*q)+1)//3
        for win in([('p',(0,0)),('y',(1,0)),('y',(0,1)),('p',(1,1))],[('p',(1,0)),('y',(0,1)),('y',(1,1)),('p',(0,0))]):
            t=time.process_time(); print("rounded rule q",q,"d=2 extra",test(G,win,q,(4,4),False),"%.1fs"%(time.process_time()-t),flush=True)
