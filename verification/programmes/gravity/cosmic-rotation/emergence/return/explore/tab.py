from dev import *
z=np.arange(-900,901); mm=abs(z)<=90
G=np.arange(202,620,4)
AA,BB=[x.ravel()[:,None] for x in np.meshgrid(G,G,indexing='ij')]
def st(t): return (clock(t)*(abs(z)==72)+pulse(z,t,0)+pulse(z,t,AA)+pulse(-z,t,BB)).astype(np.int8)
a,b=st(-1),st(0)
for t in range(1,T+1):
    a,b=step(a,b)
    if t==660: rd=b[:,972].copy()
ok=(a[:,mm]==(clock(-1)*(abs(z)==72)+pulse(z,-1,0))[mm]).all(1)&(b[:,mm]==(clock(0)*(abs(z)==72)+pulse(z,0,0))[mm]).all(1)
n=len(G); ok=ok.reshape(n,n); rd=rd.reshape(n,n)
print('reset count',ok.sum())
from collections import Counter
print(Counter((int(x),int(y)) for x,y in zip((AA.ravel()%12)[ok.ravel()],(BB.ravel()%12)[ok.ravel()])))
for i,x in enumerate(G):
    if ok[i].any(): print(x,x%12,'reset with B:',[(int(G[j]),int(rd[i,j])) for j in np.flatnonzero(ok[i])][:40])
np.save('tab_ok.npy',ok);np.save('tab_rd.npy',rd)
