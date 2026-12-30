"""How many start digits enter one digit after T ticks? Additive law, two-valued, cubic lattice (exact). Then the rounded law by simulation."""
import numpy as np, sys
R=26; n=2*R+1
def nb(a): return sum(np.roll(a,s,ax) for ax in range(3) for s in (1,-1))
a=np.zeros((n,n,n),np.uint8); a[R,R,R]=1; o=np.zeros_like(a)   # influence of 'now' digit after T ticks; of 'before' digit = same pattern one tick earlier
prev=o; cur=a; out=[]
for T in range(1,25):
    out.append((T,int(cur.sum())+0)); new=(nb(cur)+prev)&1; prev,cur=cur,new.astype(np.uint8)
    N=int(cur.sum()+prev.sum()); out[-1]=(T,N)
print('digits entering after T ticks:',out)
for e in (.99,.9,.5): print('each start digit known to',e,'-> parity known to', {T:float('%.2g'%(e**N)) for T,N in out if T in(1,2,4,8,16,24)})
rng=np.random.default_rng(1); L=40
def sim(g,p,T=64):
    now=(rng.random((L,)*3)<p).astype(np.int8); old=(rng.random((L,)*3)<p).astype(np.int8); s=[]
    for t in range(1,T+1):
        now,old=((g(nb(now))+old)&1).astype(np.int8),now
        if t in(1,2,4,8,16,32,64): s.append(round(float(1-2*now.mean()),3))
    return s
for name,g in(('additive',lambda k:k&1),('rounded',lambda k:(k+1)//3)):
    for p in(.01,.05,.2): print(name,'share of ones at the start',p,'; remaining bias at ticks 1,2,4,...,64:',sim(g,p))
