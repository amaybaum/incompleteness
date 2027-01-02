"""First order in rho: N(c,t) = number of single start marks that make cell c wrong at slice t.  Search for cells with N(c,t)+N(c,t+1) < 2 (cleaner than at the start).
Torus 6^3 and random periodic backgrounds; also: reversed history of melted stripes cleans the whole box."""
import numpy as np
def step(P,C):
    S=sum(np.roll(C,d,a) for a in(1,2,3) for d in(1,-1)); return C,P^((S>=2)&(S<=4)).astype(np.uint8)
g=np.random.default_rng(1); L=6; V=L**3; best=(9,)
for trial in range(6):
    p=g.choice([.5,.3,.1]); B=[(g.random((L,)*3)<p).astype(np.uint8) for _ in(0,1)]
    P=np.repeat(B[0][None],2*V+1,0);C=np.repeat(B[1][None],2*V+1,0)
    for i in range(V): P[i].flat[i]^=1; C[V+i].flat[i]^=1
    prev=None
    for t in range(1,16):
        N=(C^C[-1:]).sum(0).astype(int)
        if prev is not None:
            q=(prev+N); m=q.min()
            if m<best[0]: best=(int(m),trial,t,np.argwhere(q==m)[0].tolist(),round(q.mean(),2)); keep=[b.copy() for b in B]
        prev=N; P,C=step(P,C)
print('smallest N(t)+N(t+1), trial, slice t, cell, mean over all cells:',best)
# Monte Carlo at rho=0.01 for that cell, own marks averaged over 200000 worlds
_,_,t0,c,_=best; rho=.01; tot=np.zeros(2); all_=0; R=40
for r in range(R):
    n=1500; P=np.repeat(keep[0][None],n+1,0);C=np.repeat(keep[1][None],n+1,0)
    P[:n]^=(g.random((n,L,L,L))<rho);C[:n]^=(g.random((n,L,L,L))<rho)
    for t in range(1,t0): P,C=step(P,C)
    d0=P^P[-1:];d1=C^C[-1:]; tot+=[d0[(slice(None),)+tuple(c)].sum(),d1[(slice(None),)+tuple(c)].sum()]; all_+=d0.mean()+d1.mean()
n=1500*R; print('rho 0.01: that cell wrong with chance',tot/n,'mean of the two slices / rho',round(tot.mean()/n/rho,3),'+-',round(np.sqrt(tot.sum())/2/n/rho,3),'; mean over all cells / rho',round(all_/2/R/rho,2))
# reversed melted stripes
N=48; x,y,z=np.indices((N,)*3,sparse=True); bg=lambda s:((s//2+x+y)%2*np.ones((1,1,N),int)).astype(np.uint8)
P=(bg(0)^(g.random((N,)*3)<.01))[None];C=(bg(1)^(g.random((N,)*3)<.01))[None]; h=[]
for t in range(1,121): h.append((C[0]^bg(t)).mean()); P,C=step(P,C)
a=h[-1]; P,C=C,P
for t in range(119): P,C=step(P,C)
print('stripes rho 0.01: wrong share after 120 ticks %.3f; read backwards the same rule leads back to %.4f'%(a,min((C[0]^bg(1)).mean(),(C[0]^bg(0)).mean())))
