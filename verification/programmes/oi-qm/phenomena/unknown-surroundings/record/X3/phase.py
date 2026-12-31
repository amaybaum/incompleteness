"""The endless reader with ONE wrong cell ahead: is a past word written for good into the timing (phase) of the later readings, while every later bit is read?
usage: phase.py NF NFUT ; for every place in 6x6 columns, heights 3..20 : 8 pasts of 3 bits x NFUT random later words of NF bits. raw rule, margin 5"""
import sys
from eng import *
from r5 import P
from collections import Counter
from math import log2
def go(sites,NF,futs,NP=3,M=5,T=None):
    K=NP+NF; T=T or 18*K+33; L=T+12; o=M; pasts=[[(p>>i)&1 for i in range(NP)] for p in range(2**NP)]; per=len(pasts)*len(futs); n=len(sites)*per
    w=World(n,4+2*M,4+2*M,2*L+1); wd=np.array([np.r_[p,f] for p in pasts for f in futs]); al=np.tile(wd,(len(sites),1))
    for t in (0,1):
        if t==0: w.flip(0,o,o,L)
        for z in range(-3,4):
            if P(t,z): w.flip(t,o,o+2,L+z)
            if P(t,-z): w.flip(t,o+1,o+1,L+z)
        for j in range(K):
            for v,e in ((1,0),(0,2)):
                z=t-2*(1+j*8+e)
                if z>-L: w.flip(t,o+2,o+2,z+L,al[:,j]==v)
    for i,ps in enumerate(sites):
        for (s,x,y,z) in ps:
            r=np.zeros(n,np.uint8); r[i*per:(i+1)*per]=1; w.flip(s,o+x,o+y,z+L,r)
    out=[]; side=np.zeros(1,np.uint64)
    def see(t,W):
        out.append(bits(W(o+1,o+2,L),n).copy()); b=W(slice(None),slice(None),slice(L-4,L+5))
        side[0]|=np.bitwise_or.reduce(np.concatenate([b[1].ravel(),b[-2].ravel(),b[:,1].ravel(),b[:,-2].ravel()]))
    w.run(T,see,focus=(L-5,L+5)); C=np.array(out); tt=np.arange(NP,K)*18+3; sh=np.full(n,99)
    for q in range(-8,28):
        g=(C[tt+q]==al[:,NP:].T).all(0); sh[g&(sh==99)]=q
    return sh.reshape(len(sites),len(pasts),len(futs)),int(side[0])
if __name__=="__main__":
    NF,NU=int(sys.argv[1]),int(sys.argv[2]); rng=np.random.default_rng(7); futs=rng.integers(0,2,(NU,NF))
    sites=[((s,x,y,z),) for s in (0,1) for x in range(-1,5) for y in range(-1,5) for z in range(3,21) if (x+y+z+s)%2==0]
    sh,sd=[],0
    for i in range(0,len(sites),108): a,b=go(sites[i:i+108],NF,futs); sh.append(a); sd|=b
    sh=np.concatenate(sh); allr=(sh!=99).all((1,2)); fun=(sh==sh[:,:,:1]).all((1,2)); var=(sh[:,:,0]!=sh[:,:1,0]).any(1)
    print("side margin touched",bool(sd)); print("places",len(sites),"| later bits all read, every past, every later word:",int(allr.sum()),"| of these the shift is a function of the past alone:",int((allr&fun).sum()),"| and it differs between pasts:",int((allr&fun&var).sum()))
    ent=[(lambda c:-sum(v/8*log2(v/8) for v in c.values()))(Counter(s[:,0].tolist())) for s in sh[allr&fun&var]]
    for i,e in zip(np.nonzero(allr&fun&var)[0],ent): print(sites[i][0],"shift for pasts 000,100,010,110,001,..:",sh[i,:,0].tolist(),"bits kept in the phase %.2f"%e)
