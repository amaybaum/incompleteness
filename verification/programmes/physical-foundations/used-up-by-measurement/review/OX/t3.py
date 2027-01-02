"""Two devices: (a) equal supply spacings, what is lost; (b) question put in by a hand near device 1, plan by a hand near device 2, fixed clock times;
(c) a third reader above device 2 without knowledge of the plan; (d) 120 cycles on the lanes, own code."""
import itertools, numpy as np
from t2 import *
rng=np.random.default_rng(5); R=lambda n,N:[[one[i] for i in rng.integers(0,128,N)] for _ in range(n)]
hs=R(512,3)
for sp in ((240,240,240),(240,240,242)):
    r=run(world(720,H,[sched(h,sp) for h in hs]),720,H,[(-1,1,0),(-3,1,H)])
    n=lambda i,j:sum(any(B0+244*j-12<=t-i*H<B0+244*j+232 for t in ticks(r,i,k)) for k in range(512))
    print('equal supply',sp,': histories with any answer in cycles 0,1,2:',[n(0,j) for j in range(3)],' any act:',[n(1,j) for j in range(3)])
# (b) hands: question flips at height -5 and plan flips at height H+5, both at clock times fixed in advance (independent of answers)
hand={}; hh=[]; T=720
for k,h in enumerate(hs):
    q,f,p=sched(h); hh.append(([],f,p))
    for j,(c,a,b,F) in enumerate(h):
        for d in (0,1):
            for i in (0,1): hand.setdefault((B0+244*j+4*Q*d+2*d+Q*(2*c+i)-5,-5),[]).append(k)
r=run(world(T,H,hh,hand=hand),T,H,[(-1,1,0),(-3,1,H)])
print('question by a hand near device 1, two devices, three cycles: bad',sum(not good(h,ticks(r,0,k),ticks(r,1,k)) for k,h in enumerate(hs)),'of 512')
# (b2) one world up to the choice: two histories that differ only in the hand's question of cycle 1; slices compared everywhere at the last tick before
a=(0,1,0,(0,1,1,0)); pr=[[a,(0,0,1,(0,1,1,0))],[a,(1,0,1,(0,1,1,0))]]; h2={}; hh=[]
for k,h in enumerate(pr):
    q,f,p=sched(h); hh.append(([],f,p))
    for j,(c,x,y,F) in enumerate(h):
        for d in (0,1):
            for i in (0,1): h2.setdefault((B0+244*j+4*Q*d+2*d+Q*(2*c+i)-5,-5),[]).append(k)
first=min(t for (t,z),v in h2.items() if len(v)==1); w=world(460,H,hh,hand=h2); cells=[(x,y,z) for x,y in ((-2,1),(-1,2),(-3,0),(-1,1),(-3,1),(0,1),(1,1)) for z in range(-150,H+151,1)]
r=run(w,460,H,cells); d=np.nonzero((r[:,:,0]!=r[:,:,1]).any(1))[0]; print('late choice: first flip that differs at slice',first,'; first slice at which the two worlds differ',d[0],'; answers',[[t for t in ticks(r,cells.index((-1,1,0)),k)] for k in (0,1)],'acts',[ticks(r,cells.index((-3,1,H)),k) for k in (0,1)])
# (c) third reader 20 cells above device 2, in lane (-2,1)
hs=[[x] for x in one]; T=330; r=run(world(T,H,[sched(h) for h in hs],top=H+20),T,H,[(-2,1,H+20)]); table={}
for k,h in enumerate(hs):
    c,a,b,F=h[0]; t=[u-B0-H-20 for u in ticks(r,0,k)]; table.setdefault(tuple(t),set()).add((c,(a,b)[c]))
print('third reader: patterns in the lane',len(table),'; patterns that leave question or answer open',sum(len(v)>1 for v in table.values())); print(sorted((k,sorted(v)) for k,v in table.items()))
half={}
for k,h in enumerate(hs):
    c,a,b,F=h[0]; t=tuple(u-B0-H-20 for u in ticks(r,0,k))[:2]; half.setdefault(t,set()).add((c,(a,b)[c]))
print('   first half only: open patterns',sorted((k,sorted(v)) for k,v in half.items() if len(v)>1))
# (d) lanes
import ctypes
N=120; hs=R(512,N); T=B0+244*N+80; L=2*T+H+40; z0=T+20; A=[alig((L,W)) for _ in range(6)]
for k,h in enumerate(hs):
    q,f,p=sched(h); b=bit(k)
    for s in q: A[0][z0-s]|=b; A[1][z0-s+1]|=b
    for s in f: A[2][z0+s]|=b; A[3][z0+s-1]|=b
    for s in p: A[4][z0+H+s]|=b; A[5][z0+H+s-1]|=b
of,og,sh=alig((T,W)),alig((T,W)),alig((1,W)); p_=lambda a:a.ctypes.data_as(ctypes.c_void_p)
lib.lanes(*[p_(a) for a in A],L,z0,H,T,p_(of),p_(og),p_(sh))
u=lambda a:np.unpackbits(a.view(np.uint8).reshape(T,W*8),axis=1,bitorder='little').astype(bool)
f,g=u(of),u(og); print('120 cycles, 512 random histories, lanes: bad',sum(not good(h,np.nonzero(f[:,k])[0].tolist(),np.nonzero(g[:,k])[0].tolist()) for k,h in enumerate(hs)),'; shield broken',bool(sh.any()))
