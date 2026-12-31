"""R2: finite preparations. batch simulation, 7 bits batch in uint8 arrays."""
import numpy as np, sys
def bstep(o,n):
    P=np.pad(n,((0,0),(1,1),(1,1),(1,1))); p=P[:,1:-1,1:-1,2:]+P[:,1:-1,1:-1,:-2]
    a=P[:,2:,1:-1,1:-1]+P[:,:-2,1:-1,1:-1]+P[:,1:-1,2:,1:-1]+P[:,1:-1,:-2,1:-1]
    return o^((p>a)|(a>=p+3)).astype(np.int8)
def classify(D0,D1,T,L=8):
    """D*: [B,X,Y,Z] centred; returns True where the slab |z|<=L is clean at the last 40 ticks and count is constant at the end"""
    o,n=D0,D1; zc=D0.shape[3]//2; busy=np.zeros(len(D0),bool); 
    for t in range(2,T+1):
        o,n=n,bstep(o,n)
        if t>T-40: busy|=n[:,:,:,zc-L:zc+L+1].any((1,2,3))
    return ~busy
def prep(rng,B,k,Z,box=(5,5,6)):
    a=np.zeros((2,B,box[0],box[1],Z),np.int8); zc=Z//2; M=[]
    cells=[(s,x,y,z) for s in(0,1) for x in range(box[0]) for y in range(box[1]) for z in range(-(box[2]//2),box[2]-box[2]//2) if (s+x+y+z)%2==0]
    for b in range(B):
        c=[cells[i] for i in rng.choice(len(cells),k,replace=False)]; M.append(c)
        for s,x,y,z in c:a[s,b,x,y,z+zc]=1
    return a[0],a[1],M
if __name__=="__main__":
    rng=np.random.default_rng(1); 
    for T in (150,300):
        for k in (1,2,3,4,6,8,12,20):
            N=400 if T==150 else 120
            d0,d1,M=prep(rng,N,k,2*T+20); f=classify(d0,d1,T); print("T",T,"k",k,"slab clean",f.sum(),"of",N, "first dirty:",[M[i] for i in np.where(~f)[0][:2]] if k<4 else "",flush=True)
