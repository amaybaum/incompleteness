"""U4 checks: raw rule in full 3-D (raw3d.py), small exact laws, the cooled closed device (cool.py).  < 60 s."""
import numpy as np, itertools
from raw3d import *
import cool
bad=[]
def ok(name,c):
    print(('ok   ' if c else 'FAIL ')+name,flush=True)
    if not c:bad.append(name)
# 1. phase bit in stripes, one arbitrary fault per 11 ticks in |z|<=3, raw rule
rng=np.random.default_rng(7);R=3;T=260;gap=2*R+5
L=faultlist(rng,R,8,gap,T-20);W=[World(8,T+R+3,b) for b in(0,1)]
g=r=same=True;most=0
while W[0].t<T:
    for w in W:w.go(L.get(w.t+1,()))
    g&=all(np.array_equal(w.wrong(),predicted(L,w)) for w in W)
    r&=all(w.read()==w.bit for w in W)
    same&=np.array_equal(W[0].b^W[1].b,np.ones_like(W[0].b))
    most=max(most,int(W[0].wrong()[:,:,W[0].Z].sum()))
ok(f'phase: {len(L)} faults, formula = raw rule at all cells and ticks, both phases',g)
ok('phase: majority of three cells right at every tick, both phases',r)
ok('phase: the two histories differ by one common flip, so all relations between cells agree',same)
ok('phase: at most one wrong cell in the plane z=0',most==1)
w=W[0].wrong();ok('phase: number of outgoing signals = 2 per fault',int(w.sum())==2*len(L))
# the exported signals determine the fault list
sig={(x-W[0].c,y-W[0].c) for x,y,_ in np.argwhere(w)};rec=[]
up=sorted((int(z)-W[0].Z,int(x)-W[0].c,int(y)-W[0].c) for x,y,z in np.argwhere(w) if z>W[0].Z)
dn=sorted((W[0].Z-int(z),int(x)-W[0].c,int(y)-W[0].c) for x,y,z in np.argwhere(w) if z<W[0].Z)
for u,d in zip(up,dn):rec.append((T-(u[0]+d[0])//2,(u[1],u[2],(u[0]-d[0])//2)))
ok('phase: fault list read back from the signals alone',sorted(rec)==sorted((t,l[0]) for t,l in L.items()))
# failing controls
fails=0;wr=0
for rep in range(6):
    L2=faultlist(rng,R,8,1,60);V=World(8,90,0)
    while V.t<80:V.go(L2.get(V.t+1,()));wr+=V.read()!=0
    fails+=int(V.wrong()[:,:,V.Z-8:V.Z+9].sum())
ok(f'control: a fault at every tick spoils it (wrong cells left near: {fails}, wrong readings: {wr})',fails>50 and wr>0)
first=[]
for H in(10,20,30):
    V=World(8,H+60,1,H)
    while V.t<3*H and V.read()==1:V.go()
    first.append(V.t)
ok(f'control: stripes only in |z|<=H, H=10,20,30: bit lost at ticks {first}, no faults needed',all(h<f<=h+6 for h,f in zip((10,20,30),first)))
import rod
r=[rod.rod([(x,y) for x in(-1,0,1) for y in(-1,0,1)],b,s) for b in(0,1) for s in(0,1)];f=[rod.rod([(2,0),(0,-2)],b,0) for b in(0,1)]
ok('phase: also in a 5x5 rod in empty space for faults in the inner 9 columns (formula exact)',all(g and q for g,q in r))
ok('control: faults on the faces of the rod do not simply leave',not any(g for g,_ in f))
# 2. mirror: S1 reader at height 20 beside the column; and S1: used bit leaves
def lane(h,t0,fault,T,src=True):
    V=World(12,T+h+4,0)
    if src:V.flipa((0,0,h));V.flip((0,2,h-1));V.flip((1,1,h+1))
    log={}
    while V.t<T:
        V.go([(2,2,0)] if fault and V.t+1==t0 else ());log[V.t]=V.wrong()[2+V.c,2+V.c].copy()
    return log,V
l1,V=lane(20,6,1,70);z=V.Z
back=[t for t in l1 if l1[t][z]]
ok(f'mirror: signal of a fault at tick 6 is back at its birth place at tick {back[1:]}',back==[6,48])
ok('mirror: nothing comes back without the mirror, nor without a fault',[t for t in lane(20,6,1,70,False)[0] if lane(20,6,1,70,False)[0][t][z]]==[6] and not any(v[z] for v in lane(20,6,0,70)[0].values()))
ok('mirror: a fault one tick later (other half of the lattice) is not returned',[t for t,v in lane(20,7,1,70)[0].items() if v[z]]==[7])
a,Va=lane(20,6,1,70);b,Vb=lane(20,6,0,70)
near=(slice(Va.c-2,Va.c+4),slice(Va.c-2,Va.c+4),slice(Va.Z+16,Va.Z+25))
ok('reader: after use its own surroundings are the same for bit 1 and 0, the lane outside is not',np.array_equal(Va.b[near],Vb.b[near]) and not np.array_equal(Va.b,Vb.b))
# 3. small exact law: 3 data + 2 helper cells, every cell randomised with prob d each round, reversible repair, fresh helpers from outside
S=[(0,0),(1,0),(1,1),(0,1)];cell={(1,0):0,(1,1):1,(0,1):2}
def rep(m):
    d=[m>>i&1 for i in range(3)];h=(m>>3&1,m>>4&1);h=(h[0]^d[0]^d[1],h[1]^d[1]^d[2])
    if h in cell:d[cell[h]]^=1
    return sum(d[i]<<i for i in range(3))|h[0]<<3|h[1]<<4
def Hh(p):p=p[p>1e-300];return float(-(p*np.log(p)).sum())
def noise(P,d):                                   # P[m,out]
    for i in range(5):
        Q=P[np.arange(32)^(1<<i)];P=(1-d/2)*P+d/2*Q
    return P
pm=np.array([rep(m) for m in range(32)]);assert len(set(pm))==32
for d in(.02,.2):
    P=[np.zeros((32,1)) for _ in(0,1)];P[0][0,0]=1;P[1][7,0]=1;good=True;leak=0;tot=0;rows=[]
    for t in range(6):
        HM=[Hh(p.sum(1)) for p in P];mix=(P[0]+P[1])/2;I=Hh(mix.sum(1))-sum(HM)/2;tot+=d*I
        for k in(0,1):
            H0=Hh(P[k]);J=5*np.log(2)-(H0-Hh(P[k].sum(0)));P[k]=noise(P[k],d);good&=Hh(P[k])-H0>=d*J-1e-12
            Q=np.zeros_like(P[k]);Q[pm]=P[k]
            N=np.zeros((32,Q.shape[1]*4))              # exchange helpers with a clean pair outside
            for m in range(32):N[m&7,(m>>3)::4]+=Q[m]
            P[k]=N
        leak=max(leak,float(abs(P[0].sum(0)-P[1].sum(0)).max()))
        out=(Hh(P[0].sum(0))+Hh(P[1].sum(0)))/2
        good&=out>=tot-5*np.log(2)
    print(f'     d={d}: after 6 rounds I(bit;observer)={I:.3f} nat, H(outside|bit)={out:.3f}, lower bound sum d*I={tot:.3f} (minus size)')
    ok(f'law d={d}: disorder grows by at least d*(order of observer) each round',good)
    ok(f'law d={d}: outside carries exactly nothing about the bit (difference {leak:.1e})',leak<1e-15 and I>.05)
# 4. closed one-to-one device, errors that push to 0
n=6007
c1=cool.run(7,1000,.01,3000,200,'cold',1,1,[3000])[0];f1=cool.run(7,1000,.01,3000,200,'fair',1,1,[3000])[0]
ok(f'cooled closed device, 1 % errors, tick 3000 (bound for unbiased errors: 1115): right {c1:.3f}; same device, unbiased: {f1:.3f}',c1>.98 and f1<.65)
print('all as expected' if not bad else 'NOT as expected: '+str(bad))
