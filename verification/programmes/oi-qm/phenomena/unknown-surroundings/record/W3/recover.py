"""recovery on request, second program (law of the wrong cells): reader at 0, AND gate at height h, helpers from above; long random words"""
from lab import *
import itertools,sys
def dev2(X, s, L, h, T, rec, p=1, W=None, extra=0):
    """logical bits X (B,K): bit j = one signal, at nominal slot p+jL (value 1) or p+jL+s (value 0).  rec: list of bits to be returned (two helpers each)"""
    X=np.asarray(X,np.uint8); c=T+4; Z=2*T+h+12; S=blank(len(X),Z,9,7); reader(S,c,0,o=(1,1)); gate(S,c+h,0,o=(1,1))
    for j in range(X.shape[1]):
        for v,d in ((1,0),(0,s)):
            z=c-2*(p+j*L+d)
            if z>=0: signal(S,X[:,j]==v,z,3,3)
    for j in rec:
        for d in (0,s):
            t=2*(p+j*L+d+j)+h            # j signals came before
            if c+h+t<Z-1: signal(S,np.ones(len(X)),c+h+t,4,4,up=False)
    f=(lambda b:b[:,:,:,c-W:c+W+1].copy()) if W else (lambda b:np.stack([b[:,2,3,c],b[:,4,3,c+h],b[:,3,3,c]],-1).copy())
    return run(S,T,f)
if __name__=="__main__":
    rng=np.random.default_rng(1); X=rng.integers(0,2,(100,13)).astype(np.uint8); K=13
    for h in (28,36):
        for rec in ([],[1],[1,2],[1,3]):
            r,_=dev2(X,2,8,h,2*(1+K*8+K)+10,rec); A=r[:,:,0]
            print("h",h,"asked back",rec,"ticks at which the contact shows bit 0,1,..:",[[t for t in range(len(A)) if (A[t]==X[:,j]).all()] for j in range(K)],flush=True)
