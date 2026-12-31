# own replay of A row 4 (raw 3-D, bit-sliced, own preparation code). waves on both parity worlds, 1x3x4 box cells (0,y,z)
import numpy as np, raw3d
full=np.uint64(2**64-1)
def go(R,words,appl,T=30):
    ax=np.arange(-R,R+1); x,y,z=np.meshgrid(ax,ax,ax,indexing='ij'); l=x+y+z
    u={}
    for w in(0,1):
        S=5+((5^w)&1)
        for j,ch in enumerate(words[w]): u[S+2*(j+1)]=int(ch)
    f=lambda s: np.vectorize(lambda v:u.get(int(v),0))(s).astype(bool)
    X=[np.where(f(l-1)[...,None],full,np.uint64(0))*np.ones(1,np.uint64),np.where(f(l)[...,None],full,np.uint64(0))*np.ones(1,np.uint64)]
    pat=[np.uint64(sum(1<<i for i in range(64) if (i%16)>>b&1)) for b in range(4)] # p0 p1 c0 c1
    for s in(0,1):
        for zz in range(4):
            for yy in range(3):
                w=(yy+zz+(s-1))&1; v=full if appl and appl[w]>>(yy+3*zz)&1 else np.uint64(0)
                if yy==0 and zz<2: v=pat[2*s+zz]
                X[s][R,R+yy,R+zz,0]=v
    P,C=X
    for _ in range(T): P,C=raw3d.step(P,C)
    good=full
    for (yy,zz) in ((0,0),(2,0),(1,1)):
        for b in(0,1): good&=~(P[R,R+yy,R+zz+b,0]^pat[b])&~(C[R,R+yy,R+zz+b,0]^pat[2+b])
    return bin(int(good)&0xffff).count('1')
if __name__=="__main__":
    print(go(36,('101000111000000','111111001110000'),(2816,3136)),go(36,('101000111000000','111111001110000'),None),go(36,('100000111000000','111111001110000'),(2816,3136)))
