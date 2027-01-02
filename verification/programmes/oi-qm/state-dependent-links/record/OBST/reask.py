# Region of radius R around W with unknown start digits, everything else known, additive law, infinite lattice (box large enough).
# w(t) = digit of W at tick t = sum of a fixed set of unknown start digits. Exact linear algebra over GF(2).
# Question: from which tick on is w(T) a sum of digits w(t) at OTHER ticks (all delivered by B's own link)?
import numpy as np, sys
def patterns(R,tm):
    P=(tm+R)//2+3; n=2*P+1; c=P
    g=np.indices((n,)*3).astype(np.int16)-P; ball=np.abs(g).sum(0)<=R; del g
    def nb(a):
        r=np.zeros_like(a)
        r[1:]^=a[:-1]; r[:-1]^=a[1:]; r[:,1:]^=a[:,:-1]; r[:,:-1]^=a[:,1:]; r[:,:,1:]^=a[:,:,:-1]; r[:,:,:-1]^=a[:,:,1:]; return r
    # G_t: influence of a digit 'now at tick 0 (slice x)' on W after t ticks; of slice o (tick -1): G_{t-1}
    G=[np.zeros((n,)*3,np.uint8)]; a=G[0].copy(); a[c,c,c]=1; o=G[0]; out=[]; diag=[]
    bits=lambda z:int.from_bytes(np.packbits(z[ball]).tobytes(),'big'); nbit=8*((int(ball.sum())+7)//8)
    prev=0; cur=bits(a)
    for t in range(tm+1):
        out.append((cur<<nbit)|prev); diag.append(int(a[c,c,c]))
        a,o=nb(a)^o,a; prev=cur; cur=bits(a)
    return out,diag
if __name__=='__main__':
    for T,tm in((1,30),(2,40),(3,50),(4,60),(6,80),(8,110)):
        R=T+1; p,diag=patterns(R,tm)
        piv={}; found=None
        def red(v,tag):
            while v:
                h=v.bit_length()
                if h not in piv: return v,tag
                v^=piv[h][0]; tag^=piv[h][1]
            return 0,tag
        rank=0; dep=[]
        for t in range(tm+1):
            v,tag=red(p[t],1<<t)
            if v: piv[v.bit_length()]=(v,tag); rank+=1
            else:
                dep.append(tag)
                if tag>>T&1: found=(t,[s for s in range(tm+1) if tag>>s&1]); break
        print(f'T={T} R={R}: rank of w(0..): {rank}; first sum that frees w(T):',found,'| dependencies seen',len(dep),flush=True)
