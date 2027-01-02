import numpy as np
def nb(x):
    y=np.zeros_like(x); y[...,1:,:]+=x[...,:-1,:]; y[...,:-1,:]+=x[...,1:,:]; y[...,:,1:]+=x[...,:,:-1]; y[...,:,:-1]+=x[...,:,1:]; return y
def rank(M,p):
    M=M.copy()%p; r=0
    for c in range(M.shape[1]):
        k=np.nonzero(M[r:,c])[0]
        if len(k)==0: continue
        k=k[0]+r; M[[r,k]]=M[[k,r]]; M[r]=M[r]*pow(int(M[r,c]),-1,p)%p
        o=np.nonzero(M[:,c])[0]; o=o[o!=r]; M[o]=(M[o]-np.outer(M[o,c],M[r]))%p; r+=1
        if r==M.shape[0]: break
    return r
def dyn(gens,T,q,L):  # gens: arrays (n,2,L,L) prev,cur
    a,b=gens[:,0].copy(),gens[:,1].copy()
    for _ in range(T): a,b=b,(nb(b)-a)%q
    return a,b
q=3;L=41;c=20
g=np.zeros((2,2,L,L),np.int64); g[0,0,c,c]=1; g[1,1,c,c]=1
print('one cell: max contents',[q**max(rank(np.stack([a[:,c+i,c+j],a[:,c+i+1,c+j],b[:,c+i,c+j],b[:,c+i+1,c+j]],1),q) for i in range(-3,4) for j in range(-3,4)) for T in (1,3,9,14) for a,b in [dyn(g,T,q,L)]],'of 81')
g=np.zeros((72,2,L,L),np.int64); k=0
for s in(0,1):
    for i in range(6):
        for j in range(6): g[k,s,c-3+i,c-3+j]=1;k+=1
print('block control',[q**rank(np.stack([a[:,c,c],a[:,c+1,c],b[:,c,c],b[:,c+1,c]],1),q) for T in(1,2) for a,b in [dyn(g,T,q,L)]])
for q in(2,3):
  for W in(2,3,4):
    out=[]
    for T in range(1,3*W//2+2):
        L=W+2*T+4; n=2*W*W; g=np.zeros((n,2,L,L),np.int64); k=0; o=T+2
        for s in(0,1):
            for i in range(W):
                for j in range(W): g[k,s,o+i,o+j]=1;k+=1
        a,b=dyn(g,T,q,L); M=np.stack([a,b],1); best=0
        for x in range(0,L-W+1):
            for y in range(0,L-W+1):
                m=np.ones((2,L,L),bool); m[:,x:x+W,y:y+W]=False
                R=M[:,m]; R=R[:,R.any(0)]
                best=max(best,n-(rank(R,q) if R.size else 0))
        out.append((T,best))
    print('D q',q,'W',W,'(T, largest dimension of shared characters)',out,flush=True)
