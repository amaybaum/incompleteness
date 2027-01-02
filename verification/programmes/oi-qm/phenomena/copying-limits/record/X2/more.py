import numpy as np, raw3d, itertools, sys
sys.path.insert(0,'../A')
W8=[(0,{0,1}),(1,{0,1}),(1,{1}),(2,{0,1}),(1,{0})]
def parts(dims,word,R,T):
    s0=sum(dims)-1; r={}
    for w in (0,1):
        P,C,l,k=raw3d.world(dims,word,w,R,s0); box=np.zeros(l.shape,bool); box[tuple(slice(R,R+d) for d in dims)]=True
        ones=int((P[...,0]&np.uint64(1)).astype(bool)[~box].sum()+(C[...,0]&np.uint64(1)).astype(bool)[~box].sum())
        for _ in range(T): P,C=raw3d.step(P,C)
        n=2*R+1; ax=np.arange(-R,R+1); x,y,z=np.meshgrid(ax,ax,ax,indexing='ij')
        for nme,m in {'even':(l%2==0)&~box,'odd':(l%2==1)&~box,'y<z':(y<z)&~box,'y>z':(y>z)&~box,'x<-3':x<-3,'x>=dx':x>=dims[0]}.items():
            r.setdefault(nme,[]).append(raw3d.classes(np.concatenate([P[m],C[m]],0),k))
    return ones,r
if __name__=="__main__":
    for R in (6,8,10,14,20):
        for T in (20,28,36): print(R,T,parts((2,2,2),W8,R,T),flush=True)
