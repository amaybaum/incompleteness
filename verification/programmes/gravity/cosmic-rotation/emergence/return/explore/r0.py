from dev import *
import random
zr=np.arange(-300,301); m=abs(zr)<=100
ra,rb=[(clock(t)*(abs(zr)==72)+pulse(zr,t,0)).astype(np.int16) for t in(-1,0)]; ref={}
for t in range(1,T+1):
    ra,rb=step(ra,rb); ref[(ra[m].tobytes(),rb[m].tobytes())]=t
def offs(D,A=310,B=310,H=6000,Z0=2100,pr=(700,-701)):
    ser,sn,z=simulate([A]+D,[B],[],H,Z0=Z0,probes=pr,snap=(H,)); a,b=sn[H]; mm=abs(z)<=100
    k=ref.get((a[mm].tobytes(),b[mm].tobytes()))
    return None if k is None else (H-k)%T,[x[1] for x in decode(ser[pr[0]],pr[0]) if x[0]=='R'],[x[1] for x in decode(ser[pr[1]],pr[1]) if x[0]=='L']
if __name__=="__main__":
    random.seed(3)
    for D in [[x] for x in range(1700,1712,2)]+[[1700+2*random.randrange(300),2400+2*random.randrange(300)] for _ in range(130)]:
        o,r,l=offs(D)
        if o is not None and len(r)==2: print(D,o,r,[x%6 for x in r],l,'<<<' if r[1]%6==0 else '',flush=True)
