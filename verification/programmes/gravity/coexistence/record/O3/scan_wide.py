# O3: ALL single flips in a window around the carrier during period 3 of 5 (no sampling), raw rule; chain and bare mover, both bits
# usage: scan3.py W step ; saves scan_W.npz : rows (x,y,dz,tick, chain wrong at end of p3,p4,p5 [bit0,bit1], tolerant.., marks), same for bare
from w import *
import sys,time
Wz=int(sys.argv[1]);K=dict(NX=12,NY=32,NW=8,o=(7,28,130));K2=dict(NX=12,NY=20,NW=8,o=(5,10,130))
n=5;J=2;c0,r0,T0=carrier(J);t0=time.time()
ends=[carrier(j) for j in(3,4,5)]
base=[world(b,n,**K).run(T0) for b in(0,1)]
bare=[]
for b in(0,1):
    w=W(**K2)
    if b:w.mover((0,0),0,1)
    w.run(T0);bare.append(w)
def seen(w,c,r): # bit 0..: exact, tolerant (late by 0,2,4,6)
    return w.has(c,r),any(w.has(c,r-2*i) for i in range(4))
rows=[]
for tk in range(26):
    now=[w.copy().run(tk) for w in base];bn=[w.copy().run(tk) for w in bare]
    for x in range(-5,5):
        for y in range(-13,6):
            for dz in range(-Wz,Wz+1):
                cx,cy,z=c0[0]+x,c0[1]+y,r0+T0+tk+dz
                if (cx+cy+z+T0+tk)%2:continue
                e=[];g=0;be=[]
                for b in(0,1):
                    w=now[b].copy();w.flip((cx,cy,z))
                    for c,r,T in ends:
                        w.run(T-w.t);a,s=seen(w,c,r);e+=[a!=bool(b),s!=bool(b)]
                    if b:g=int(np.bitwise_count(w.C^w.bg(w.t)).sum())
                    w=bn[b].copy();w.flip((x,y,z-r0))   # same place relative to the mover: bare carrier stays in column (0,0)
                    q=0
                    for c,r,T in ends:
                        w.run(T-w.t);a,s=seen(w,(0,0),0);be+=[a!=bool(b),s!=bool(b)]
                    if b:h=int(np.bitwise_count(w.C^w.bg(w.t)).sum())
                rows.append((x,y,dz,tk,*e,g,*be,h))
    print(tk,len(rows),'%.0f s'%(time.time()-t0),flush=True)
np.savez_compressed('scan_%d.npz'%Wz,r=np.array(rows,dtype=np.int16))
