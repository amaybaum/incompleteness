# raw rounded rule on a 3-D torus, snapshot law: all older slots known, all newer slots unknown (uniform, width w)
# source cell S=origin with unknown (c newer, p older). Tick 1. Part 1 = odd cells -> c. Part 2 = even cells (with S) -> p.
import numpy as np, sys
from spec import lam,rho
def step(new,old,q):
    m=sum(np.roll(new,d,a) for a in range(3) for d in(1,-1)); return ((m+1)//3-old)%q
def run(L,q,w,s,n,rng,kn='rand',mult=1,mode='round'):
    l=lam(L); sg=np.sqrt((w*w-1)/12)*mult; r=rho if mult==1 else 1e-3*0+ (rho if mult==1 else 0.02)
    mid=q//2; par=np.indices((L,)*3).sum(0)%2
    Fc=np.fft.ifftn(l*sg**2/(r*r+l*l*sg**2)).real; V=np.mean(sg**2*r*r/(r*r+l*l*sg**2)); Fc/=1-V/sg**2
    Qf=np.fft.ifftn(1/(r*r+l*l*sg**2)).real; Qf/=Qf[0,0,0]
    assert abs(Fc[par==0]).max()<1e-9*abs(Fc).max() and abs(Qf[par==1]).max()<1e-9
    out=[]
    for _ in range(n):
        u=(rng.integers(0,w,(L,)*3)-(w-1)//2)*mult; 
        c,p=rng.integers(-s,s+1,2); u[0,0,0]=c
        old=rng.integers(-(q//8),q//8+1,(L,)*3) if kn=='rand' else np.zeros((L,)*3,int)
        known=old.copy(); known[0,0,0]=0; old[0,0,0]=p
        if mode=='round': X=step((u+mid)%q,(old+mid)%q,q)
        else: X=None
        if mode=='round':
            y=(X-mid+known)                    # x' + known older, wrap to centre
            y=(y+q//2)%q-q//2
        else: y=sum(np.roll(u,d,a) for a in range(3) for d in(1,-1))/3-old+known
        mb=(w-1)/2-(w-1)//2                    # mean of unknown slots (they are centred up to 1/2)
        y1=np.where(par==1,y-2*mb*mult,0); y2=np.where(par==0,y-2*mb*mult,0)
        ch=(Fc*y1).sum(); corr=mb*mult*0
        # Fc must act on data with the source's own mean removed: source has mean 0, not mb
        ch+= mb*mult*(1/(1)-0)*0
        ph=-(Qf*y2).sum()
        out.append((ch-c,ph-p,c,p))
    return np.array(out),V,sg,r
if __name__=="__main__":
    rng=np.random.default_rng(1); L=34
    for q,w,s in ((100003,31,300),(100003,301,1000),(100003,3001,3000),(100003,50001,5000),(1001,501,50),(1001,1001,50),(100003,100003,5000)):
        o,V,sg,r=run(L,q,w,s,300,rng)
        pc=np.sqrt(V/(1-V/sg**2)); pp=sg*r/np.sqrt(V)
        print(q,w,s,"rms c %.2f (pred %.2f) p %.2f (pred %.2f) prod/(rho sg) %.3f | rel to signal sd %.3f %.3f"%(o[:,0].std(),pc,o[:,1].std(),pp,o[:,0].std()*o[:,1].std()/rho/sg,o[:,0].std()/o[:,2].std(),o[:,1].std()/o[:,3].std()), "med|err| %.2f %.2f"%(np.median(abs(o[:,0])),np.median(abs(o[:,1]))))
