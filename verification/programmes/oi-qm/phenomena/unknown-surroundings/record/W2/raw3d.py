"""Second program, raw rule in full 3-D, own code, no marks.  Rod of 4 x 3 columns (stripes): columns A=(0,0), B=(0,1) inside, a ring of 10
exact columns around them.  Everything outside the rod, and everything beyond |z|>H, is random with density 1/2 on both slices.
Inside: source E and content of A, B.  Returns the height of the core of E."""
import numpy as np
def rnd_step(o,n):
    P=np.zeros(tuple(k+2 for k in n.shape),np.int16); P[1:-1,1:-1,1:-1]=n; i=slice(1,-1)
    S=P[2:,i,i]+P[:-2,i,i]+P[i,2:,i]+P[i,:-2,i]+P[i,i,2:]+P[i,i,:-2]; return (((S+1)//3-o)%2).astype(np.int8)
def world(H,T,pad,rng,A0,B0,A1,B1,skin_exact=True,E=True,ring_err=0.0):
    """A0.. : dict height->1 wrong cells of the columns on slices 0 and 1"""
    nx,ny=3+2*pad,4+2*pad; nz=2*(H+T//1+4)+1; c=nz//2; x0,y0=pad+1,pad+1       # A at (x0,y0), B at (x0,y0+1)
    X,Y=np.meshgrid(np.arange(nx)-x0,np.arange(ny)-y0,indexing='ij'); X=X[:,:,None]; Y=Y[:,:,None]; z=(np.arange(nz)-c)[None,None,:]
    bg=lambda t:((t//2+X+Y)%2*np.ones_like(z)).astype(np.int8)
    rod=(abs(X)<=1)&(Y>=-1)&(Y<=2)&(abs(z)<=H)
    w=[np.where(rod,bg(t),rng.integers(0,2,(nx,ny,nz))).astype(np.int8) for t in (0,1)]
    for a,l,col in((w[0],A0,0),(w[0],B0,1),(w[1],A1,0),(w[1],B1,1)):
        for h in l: a[x0,y0+col,c+h]^=1
    if E: w[0][x0,y0,c]^=1; w[1][x0,y0,c+1]^=1; w[1][x0,y0+1,c]^=1
    if ring_err:
        ring=rod&~((X==0)&(Y>=0)&(Y<=1)); 
        for t in(0,1): w[t]^=(ring&(rng.random(ring.shape)<ring_err)&(abs(z)>3)).astype(np.int8)
    ringidx=(rod&~((X==0)&(Y>=0)&(Y<=1)))
    hist=[]; o,n=w; first=None
    for t in range(2,T+1):
        o,n=n,rnd_step(o,n); d=n^bg(t)
        hist.append(np.stack([d[x0,y0],d[x0,y0+1]]))
        if first is None and d[ringidx&(abs(z)<=3)].any(): first=t
    return np.array(hist),c,first      # hist[k] = slice k+2, marks of A and B
def refcore():
    o={0:{0},1:set()}; L=121;q=60; a=np.zeros((2,L),int);b=a.copy(); a[0,q]=1;b[0,q+1]=1;b[1,q]=1;H=[a,b]
    for t in range(2,60):
        n=H[-1];v=np.zeros((2,L),int);v[:,1:]+=n[:,:-1];v[:,:-1]+=n[:,1:];H.append(H[-2]^(v>n[::-1]))
    return H,q
REF=refcore()
def core(hist,c,s,R=60):
    """heights p (with orientation) at which slices s, s+1 show the core of E within |z|<=2"""
    H,q=REF; out=set(); k=s-2
    for p in range(-R,R+1):
        for ph in range(6):
            for ori in(0,1):
                ok=all((hist[k+j][::(-1 if ori else 1),c+p-2:c+p+3]==H[48+ph+j][:,q-2:q+3]).all() for j in(0,1))
                if ok: out.add(p)
    return sorted(out)
if __name__=='__main__':
    rng=np.random.default_rng(1)
    for trial in range(6):
        N=6;Q=4; up=rng.integers(0,2,N);dn=rng.integers(0,2,N); T=100;H=112
        A0=[4+Q*j for j in range(N) if dn[j]];A1=[z-1 for z in A0];B0=[-(5+Q*j) for j in range(N) if up[j]];B1=[z+1 for z in B0]
        h,c,f=world(H,T,3,rng,A0,B0,A1,B1); print(up.sum(),dn.sum(),'core at',core(h,c,T-1),'ring first wrong',f)
    for H in (20,40,60): print('H',H,'ring wrong near device first at',[world(H,H+30,3,rng,[],[],[],[])[2] for _ in range(3)])
    print('one ring cell in 100 wrong:',[world(112,100,3,rng,[],[],[],[],ring_err=.01)[2] for _ in range(3)])
