import itertools,sys
import numpy as np
sys.path.insert(0,'REUSE')
from life import ring,torus,Us,best
def left(R,q):
    """R rows mod q: rows of combinations killing R"""
    R=R.copy()%q;n=len(R);C=np.eye(n,dtype=int);r=0
    for c in range(R.shape[1]):
        nz=np.nonzero(R[r:,c])[0]
        if not len(nz):continue
        p=r+nz[0];R[[r,p]]=R[[p,r]];C[[r,p]]=C[[p,r]]
        v=pow(int(R[r,c]),-1,q);R[r]=R[r]*v%q;C[r]=C[r]*v%q
        for k in np.nonzero(R[r+1:,c])[0]+r+1:
            f=R[k,c];R[k]=(R[k]-f*R[r])%q;C[k]=(C[k]-f*C[r])%q
        r+=1
        if r==n:break
    return C[r:]
# A: carriers of x_r(0) on even lattices, product start: number of cells holding it at every tick over a whole period
print('A: known at the start: value now of even cells, value before of odd cells')
for nm,M,qs in(('ring 12',ring(12),(2,3,5)),('ring 24',ring(24),(3,5)),('torus 4^3',torus(4,3)[0],(2,3,5)),('torus 6^3',torus(6,3)[0],(2,3,5)),('torus 8^3',torus(8,3)[0],(3,5))):
    for q in qs:
        a=np.eye(len(M),dtype=int)[0]*1;b=np.zeros(len(M),int);c=[];col0=a.copy()
        for t in range(1,3000):
            a,b=(M@a-b)%q,a
            c.append(int(((a!=0)|(b!=0)).sum()))   # cell holds it through either of its two digits
            if (a==col0).all() and not b.any():break
        print(' ',nm,'q',q,'period',t,'cells holding it: least',min(c),'mean %.1f'%np.mean(c),'ticks with fewer than 2:',sum(x<2 for x in c),flush=True)
# B: fixed cells, 3D
M,I=torus(8,3)
cells=[I[v] for v in((0,0,0),(1,0,0),(1,1,0),(2,0,0))]
for s in(0,1):
    print('B torus 8^3 self-term',s,'q 5, longest run in 2 fixed cells, window 16:',best((M+s*np.eye(len(M),dtype=int))%5,5,0,cells,16),flush=True)
# C: only a neighbourhood known (generous: BOTH digits of all cells within rho known). last tick at which some block still fixes a digit
def last(M,q,dist,rho,blocks,T):
    U=Us(M,q,T+1);n=len(M);unk=[k for k in range(n) if dist[k]>rho];la=0
    for t in range(1,T+1):
        full=np.vstack([np.hstack([U[t],-U[t-1]]),np.hstack([U[t-1],-U[t-2]])])%q
        cu=unk+[k+n for k in unk];N=0
        for B in blocks:
            rows=full[list(B)+[k+n for k in B]];C=left(rows[:,cu],q)
            if len(C) and ((C@rows[:,[0,n]])%q).any():N+=1
        if N>=2:la=t
    return la
L=41;d=[min(i,L-i) for i in range(L)]
for a,q in((1,5),(2,5),(1,3)):
    for b in(1,2,4):
        bl=[[(i+k)%L for k in range(b)] for i in range(L)]
        print('C ring 41 a',a,'q',q,'block',b,'last tick, rho=0..4 (window 18):',[last(a*ring(L),q,d,rho,bl,18) for rho in range(5)],flush=True)
L=17;M,I=torus(L,2);V=list(I);d=[max(min(c,L-c) for c in v) for v in V]
for b in(1,2,3):
    bl=[[I[((i+x)%L,(j+y)%L)] for x in range(b) for y in range(b)] for i in range(-6,7) for j in range(-6,7)]
    print('C torus 17^2 a 1 q 3 block',b,'x',b,'last tick, rho=0..2 (window 7):',[last(M,3,d,rho,bl,7) for rho in range(3)],flush=True)
