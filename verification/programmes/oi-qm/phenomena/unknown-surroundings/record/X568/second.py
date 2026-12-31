"""Second message through the burnt region (zeros, rho = 0.004, first front has passed).  Twin worlds: at tick T1 block of side s in the burnt region
is set to calm zeros (message) or left alone.  What arrives at distance d?  (i) difference of twins, (ii) share of ones in a reading block."""
import numpy as np
g=np.random.default_rng(7);N=96
def step(o,X):
    m=np.zeros(X.shape,np.uint8)
    for a in(0,1,2): m+=np.roll(X,1,a)+np.roll(X,-1,a)
    return X,o^((m>=2)&(m<=4))
s,d=24,30; c=slice(12,12+s); rd=(slice(12+s+d,12+s+d+10),slice(19,29),slice(19,29)); near=(slice(12+s+2,12+s+8),c,c)
D=[];A=[];B=[];bar=[];In=[]
for w in range(8):
    o,n=[(g.random((N,)*3)<.004).astype(np.uint8) for _ in(0,1)]
    for q in(o,n): q[:14]=g.integers(0,2,(14,N,N))          # first message: wide seed
    for t in range(420): o,n=step(o,n)
    base=(o.mean()+n.mean())/2
    o2,n2=o.copy(),n.copy(); o2[c,c,c]=0; n2[c,c,c]=0       # second message
    ra=[];rb=[];di=[];ins=[]
    for t in range(160):
        o,n=step(o,n);o2,n2=step(o2,n2)
        di.append((n!=n2)[rd].mean());ra.append(n[rd].mean());rb.append(n2[rd].mean());ins.append(n2[c,c,c].mean())
    D.append(di);A.append(ra);B.append(rb);bar.append(base);In.append(ins)
D,A,B,In=map(np.array,(D,A,B,In))
print('ones in the burnt world %.3f'%np.mean(bar))
f=[int(np.argmax(x>0)) for x in D]; print('difference reaches the reader at distance',d,'after ticks',f,'; share of differing cells later %.2f'%D[:,120:].mean())
M=A[:,60:].mean(1)-B[:,60:].mean(1); print('mean ones at the reader, ticks 60-160: without %.4f with %.4f; difference per world, spread %.4f'%(A[:,60:].mean(),B[:,60:].mean(),M.std()))
print('ones inside the calm block at ticks 0,10,20,40,80:',[round(float(In[:,t].mean()),3) for t in(0,10,20,40,80)])
