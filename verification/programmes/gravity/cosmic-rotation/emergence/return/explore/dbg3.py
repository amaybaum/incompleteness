from r0 import offs
from dev import *
for D,C in(([2634],[2278]),([2658],[2674])):
    for H in(5200,6400,6800):
        ser,sn,z=simulate([310]+D,[310]+C,[],H,Z0=2400,probes=(150,),snap=(H,)); a,b=sn[H]; nz=np.flatnonzero(b); print(D,C,H,[(int(z[i]),int(b[i])) for i in nz if abs(z[i])<=100])
def refphase(t):
    ser,sn,z=simulate([],[],[],t,Z0=300,probes=(150,),snap=(t,)); a,b=sn[t]; nz=np.flatnonzero(b); return [(int(z[i]),int(b[i])) for i in nz]
print(refphase(6400-156-1628*3),refphase((6800-156)%1628))
