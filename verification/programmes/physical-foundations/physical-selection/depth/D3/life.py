"""Life of a record against size.  Matter at rest (H=0) near the ordering temperature: mean number of ticks between reversals of the sign of the mean spin (levels +-.5 of the resting value)."""
from dev import *
import time
def life(R,n,T,seed,bg=.1):
    D=one(R,n,0.,seed,1,pad=4,vap=0.,bg=bg);D.n=n;D.W.H=0;l=(D.W.sh[0]-R)//2;D.W.m[:]=0;D.W.m[D.k[0]]=1;s=1;rev=0;a=[]
    for _ in range(T//50):
        D.go(50);m=D.mag();a.append(abs(m))
        if m*s<-.3: s=-s;rev+=1
    return rev,T/max(rev,1),float(np.mean(a))
if __name__=='__main__':
    t0=time.time()
    for n in(.38,.36,.34):
        for R,T in((4,400000),(6,400000),(8,400000),(10,400000)):
            print('gas',n,'side',R,'ticks',T,'reversals, ticks per reversal, mean |m|',life(R,n,T,R),round(time.time()-t0),flush=True)
