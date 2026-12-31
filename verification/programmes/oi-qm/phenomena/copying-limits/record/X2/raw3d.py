# raw rule on a finite cube of Z^3 (exact zeros outside), no surfaces. fixed finite apparatus: sheet pulses cut out of a cube. box region with ALL contents.
import numpy as np, random
def step(P,C):
    """bit-sliced: last axis = words of 64 contents"""
    a=np.zeros_like(C);b=np.zeros_like(C);c=np.zeros_like(C)
    for ax in range(3):
        for d in (0,1):
            q=np.zeros_like(C); s=[slice(None)]*4;t=[slice(None)]*4
            s[ax]=slice(1,None);t[ax]=slice(None,-1)
            if d: q[tuple(t)]=C[tuple(s)]
            else: q[tuple(s)]=C[tuple(t)]
            r=a&q; a=a^q; e=b&r; b=b^r; c=c|e
    return C, P^((b&~c)|(c&~a&~b))
def world(dims,word,w,R,s0):
    """word: list of (axis, set of plane coordinates carrying the pulse), pulses 4 surfaces apart, both parity worlds (w=0,1) get the same pulses on neighbouring surfaces.
    contents: all 2^k patterns of the slots of parity world w in the box; the other world has an empty box"""
    n=2*R+1; ax=np.arange(-R,R+1); g=np.meshgrid(ax,ax,ax,indexing='ij'); l=sum(g)
    def prep(shift):
        X=np.zeros((n,n,n),bool)
        for k,(a,f) in enumerate(word):
            for par in (0,1): X|=((l+shift)==s0+4*k+par)&np.isin(g[a],list(f))
        return X
    P=prep(-1);C=prep(0); cells=[(x,y,z) for x in range(dims[0]) for y in range(dims[1]) for z in range(dims[2])]; k=len(cells); W=max(1,(1<<k)//64)
    P=np.repeat((P*np.uint64(2**64-1))[...,None],W,3).astype(np.uint64) if False else np.where(P[...,None],np.uint64(0xFFFFFFFFFFFFFFFF),np.uint64(0))*np.ones(W,np.uint64)
    C=np.where(C[...,None],np.uint64(0xFFFFFFFFFFFFFFFF),np.uint64(0))*np.ones(W,np.uint64)
    for j,(x,y,z) in enumerate(cells):
        v=np.zeros(W,np.uint64)
        for i in range(max(64*W if k>=6 else 1<<k,1)):
            if i>>j&1: v[i//64]|=np.uint64(1<<(i%64))
        i3=(x+R,y+R,z+R); par=(x+y+z)&1
        assert not C[i3].any() and not P[i3].any()   # the apparatus does not touch the box
        if par==w: C[i3]=v
        else: P[i3]=v
    return P,C,l,k
def classes(sl,k):
    """number of different patterns among the 2^k contents on the selected cells"""
    M=sl.reshape(-1,sl.shape[-1]); M=M[(M!=0).any(1)&(M!=np.uint64(2**64-1)).any(1)] if k>=6 else M
    if len(M)==0: return 1
    rows=np.unpackbits(M.view(np.uint8).reshape(len(M),-1),axis=1,bitorder='little')[:,:1<<k]
    return len(np.unique(np.packbits(rows,axis=0).T,axis=0))
def classes2(M,m):
    M=M[(M!=M[:,:1]).any(1)|((M[:,0]!=0)&(M[:,0]!=np.uint64(2**64-1)))]
    if len(M)==0: return 1
    rows=np.unpackbits(M.astype(np.uint64).view(np.uint8).reshape(len(M),-1),axis=1,bitorder='little')[:,:m]
    return len(np.unique(np.packbits(rows,axis=0).T,axis=0))
def report(dims,word,R,s0,Ts,quiet=False):
    out=[]
    for w in (0,1):
        P,C,l,k=world(dims,word,w,R,s0); box=np.zeros(l.shape,bool); box[tuple(slice(R,R+d) for d in dims)]=True
        for t in range(1,max(Ts)+1):
            P,C=step(P,C)
            if t in Ts:
                e=[]
                for q in (0,1):
                    m=(l%2==q)&~box; e.append(classes(np.concatenate([P[m],C[m]],0),k))
                near=tuple(slice(R-1,R+d+1) for d in dims); e.append(int((P[near]|C[near]).any(axis=(0,1,2)).sum()) and int(sum(bin(int(v)).count('1') for v in np.bitwise_or.reduce((P[near]|C[near]).reshape(-1,P.shape[-1]),0))))
                out.append((w,t,1<<k,*e))
                if not quiet: print("world",w,"tick",t,"contents",1<<k,"| different patterns on even cells / odd cells outside the box:",e[0],e[1],"| contents still visible in box+1:",e[2])
    return out
if __name__=="__main__":
    # one cell, one pulse on planes -1 and 0
    report((1,1,1),[(0,{-1,0})],16,2,[4,8,12])
    LO=2; bits=lambda f:{j-LO for j in range(8) if f>>j&1}
