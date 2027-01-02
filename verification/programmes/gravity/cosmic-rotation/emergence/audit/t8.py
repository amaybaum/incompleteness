from core import *
# scanner, N=6,R=4,H=8,q=48.   one lattice sum: layer l=x+y+z; own derivation
C=np.array([2,1,1,0])
def raw(s,b,t):  # t relative launch, both trains on, l=0
    return (-t-8*s+2*t-(t%4)+8*(C[t%4]+b))%48
# (a) full 3-D run on a periodic cube, side 24*2=48 overlapping infinite waves; and separated trains by layers
def cube(s,b,t,n=48):
    g=np.arange(n);l=(g[:,None,None]+g[None,:,None]+g[None,None,:])
    u=t-l;v=t+l
    return (-u-8*s+2*v-(v%4)+8*(C[v%4]+b))%48
for s_,b_ in ((0,0),(1,0),(3,2),(5,4)):
    S=Sim(48,cube(s_,b_,0),cube(s_,b_,1),1)
    for t in range(2,60):
        S.to(t); assert S.b[0,0,0]==raw(s_,b_,t)
    assert (S.b==cube(s_,b_,59)).all()
print('3-D scanner = formula')
click=lambda s,b,t:int(raw(s,b,t)<24)
# one-setting table
print('p_d:',[sum(click(d,0,t) for t in range(48,56))/8 for d in range(6)])
A={0:.5,2:.5};B={1:.75,4:.25}
from fractions import Fraction as Fr
A={0:Fr(1,2),2:Fr(1,2)};B={1:Fr(3,4),4:Fr(1,4)}
for name,M in(('A',A),('B',B)):
    # settings along frames: frame j is setting j
    print(name,'hit rate per frame',[str(sum(p*Fr(click(s,0,48+8*j+r),8) for s,p in M.items() for r in range(8))) for j in range(6)],
      'disagree(0,2)',str(sum(p*Fr(int(click(s,0,48+r)!=click(s,0,64+r)),8) for s,p in M.items() for r in range(8))))
ok=all((click(s,0,48+r)==click(s,0,48+r+13) and click(s,0,48+r+3)==click(s,0,48+r+16))==(s in(1,4)) for s in range(6) for r in range(8))
print('four clicks',ok)
W=lambda n:len({tuple(click(s,0,48+r+j) for j in range(n)) for s in range(6) for r in range(8)})
print('distinct 11,12:',W(11),W(12))
print('raw 3-tick distinct', len({tuple(raw(s,0,48+r+j) for j in range(3)) for s in range(6) for r in range(8)}))
# identity: signal of source s at time t equals source s+1 at t+8 minus analyzer: periodic overlap
print('shift identity raw_s+1(t+8)-raw_s(t) const?', {(raw(s+1,0,t+8)-raw(s,0,t))%48 for s in range(6) for t in range(48)})
