#!/usr/bin/env python3
"""Re-verifies the computational claims of REPORT.md (needs g++, numpy). Under a minute."""
import subprocess as sp, numpy as np, time, sys, os
os.chdir(os.path.dirname(os.path.abspath(__file__)))
T0=time.time()
for s in('wave','single','nucleus2','find3d','rod'):
    if not os.path.exists(s): sp.run(['g++','-O3','-march=native','-o',s,s+'.cpp'],check=True)
from fit import run,fit
from wire import step,wire
from wire3 import s1
bad=[]
def ck(name,ok,info=''):
    print(('ok   ' if ok else 'FAIL ')+name,info,'[%.0fs]'%(time.time()-T0),flush=True)
    if not ok: bad.append(name)
om=lambda L,m:np.arccos(sum(np.cos(2*np.pi*x/L) for x in m)/3)
rng=np.random.default_rng(0)
# 1 code vacuum: perfect code, exact 4-periodicity, three values
x,y,z=np.indices((24,)*3);D=((x+3*y+5*z)%12<2)
nb=lambda A:sum(np.roll(A,s,a) for a in range(3) for s in(1,-1))
ck('perfect code: exactly one neighbour in D',(nb(D.astype(int))==1).all())
okk=True
for q in(5,8,16):
    c=q//2;u,w=(rng.integers(-1,2,D.shape)*D for _ in range(2));B,A=c+u,c+w;X=[c+u,c+w,c-u,c-w]
    for t in range(2,30):
        A,B=step(A,B,q),A;okk&=(A==X[t%4]).all()
ck('code vacuum is exact with period 4 at q=5,8,16',okk)
# annealed vacuum
o=sp.run('./find3d 4 16 1 1 5 1000 8',shell=True,capture_output=True,text=True)
ck('annealed 16^3 vacuum found, no violated site',o.returncode==0,o.stderr.strip()[-70:])
# 2 wave law in several directions
for L,m,ns in((60,(1,0,0),12),(72,(1,1,0),7),(96,(1,1,1),3),(84,(2,1,0),4),(96,(2,2,1),3)):
    w0=om(L,m);d=run((L,)*3,32,'code',0,1,m,100,1,'d',3,ns);b=fit(d,w0)
    ck('wave speed in code vacuum, direction %s'%(m,),abs(b[1]-1)<.03 and abs(b[2])<.004 and abs(b[3]-1)<.08,'w/w0=%.3f damping %.4f A=%.2f B=%.2f'%b[1:5])
# 3 controls
d=run((32,)*3,8,'uni',0,1,(1,0,0),16,1,'d',4,20);ck('uniform random state carries nothing',np.abs(d[2:,2]).max()<.03)
d=run((32,)*3,0,'flat',0,.001,(1,0,0),8,1,'d',2,5);ck('very dilute wave on flat: blinks with period 4, frozen',abs(d[1,2]+1)<.05 and abs(d[2,2]-1)<.05,str(d[:,2]))
d=run((48,)*3,32,'flat',0,.3,(1,0,0),160,1,'d',4,4);b=fit(d[d[:,0]>=60],om(48,(1,0,0)));ck('denser wave melts flat, then right frequency',abs(b[1]-1)<.03,'w/w0=%.3f'%b[1])
# 4 lifetime
r=[]
for q,T,lam in((8,40,32),(12,60,64),(16,90,64),(24,180,64)):
    ns={32:60,64:25}[lam];a,c=(run((lam,32,32),Q,'iid',1,1,(1,0,0),T,1,'d',2,ns)[:, :] for Q in(q,0));dev=np.abs(a[:,2]-c[:,2]);r.append(a[np.argmax(dev>.25),0]/q**2)
ck('wrap-around ends the wave at about 0.2 q^2 ticks',all(.15<v<.33 for v in r[1:]),'t/q^2 = '+str(np.round(r,3)))
v={}
for lam in(12,24,48,96):
    w0=om(lam,(1,0,0));w0=np.arccos((np.cos(2*np.pi/lam)+2)/3);h=int(np.pi/w0);d=run((lam,36,36),12,'code',0,1,(1,0,0),h+1,1,'d',1,15);v[lam]=round(d[h,2],2)
ck('fixed q=12: half-period response dies with wavelength',v[12]<-.95 and v[24]<-.9 and abs(v[96])<.1,str(v))
nz=[]
for lam,ns in((24,80),(36,40),(48,24)):
    w0=om(lam,(1,0,0));T=int(2*np.pi/w0);d=run((lam,)*3,0,'code',0,1,(1,0,0),T,1,'d',T,ns);nz.append(d[-1,3]*ns**.5)
ck('rounding noise of a mode in a box lambda^3 does not depend on lambda',max(nz)<.16 and min(nz)>.06,str(np.round(nz,3)))
d=run((48,)*3,0,'iid',1,1,(1,0,0),120,1,'d',12,3);s=(d[-1,7]**2-d[1,7]**2)/108;ck('heating rate per tick against W/27=0.0562',abs(s/.0562-1)<.12,'%.4f'%s)
# 5 one-cell error, nuclei
o=sp.run('./single bg4_16m1.txt 16 40 8 d 40',shell=True,capture_output=True,text=True).stdout.split('\n')[2];cells=float(o.split('|')[2].split()[0]);ck('one-cell error in dithered vacuum spreads',cells>5000,o)
o=sp.run('./nucleus2',capture_output=True,text=True).stdout;ck('flat: two unit edits two apart grow','first 2 neighbours of a site +1: 706 cells' in o)
# 6 theorem A sanity: torsion points on 3cos w = sum cos k that are not diagonal
best=9
for N in range(3,61):
    c=np.cos(2*np.pi*np.arange(N//2+1)/N);k=np.arange(N//2+1);a=c[:,None,None]+c[None,:,None]+c[None,None,:]
    for w in k:
        i=np.argwhere(np.abs(a-3*c[w])<1e-9)
        for t in i:
            if not (t==w).all(): best=min(best,2*np.pi*max(w,*t)/N)
ck('orders <=60: smallest non-diagonal torsion point has max|theta| well above pi/210',best>np.pi/210,'%.3f rad'%best)
# 7 wires at q=2
ok=True
for off,want in(((3,0),1),((2,1),1),((2,2),1),((2,0),0),((1,1),0)):
    Z=24;p=[rng.integers(0,2,Z) for _ in range(2)];pos=[(3,3),(3+off[0],3+off[1])]
    def slab(t):
        X=np.zeros((9,9,Z),int)
        for a,b in zip(pos,p):X[a]=wire(t,Z,b)
        return X
    B,A=slab(0),slab(1);e=True
    for t in range(1,2*Z):
        A,B=step(A,B,2),A;e&=bool((A==slab(t+1)).all())
    ok&=(e==bool(want))
ck('q=2 wires with arbitrary bits: exact in 3-D; two wires independent unless a cell touches both',ok)
Z=48;p=rng.integers(0,2,Z);A=np.zeros((9,9,Z),int);B=A.copy();A[4,4]=rng.integers(0,2,Z);B[4,4]=rng.integers(0,2,Z)
for t in range(200):A,B=step(A,B,2),A
o=A.copy();o[4,4]=0;ck('q=2: arbitrary junk in the wire never leaves it (200 ticks)',o.sum()==0)
Z=160;p0=np.zeros(Z,int);A,B=wire(0,Z,p0).copy(),wire(-1,Z,p0).copy()
for z0,dd in((40,1),(84,-1)):A[z0]^=1;B[z0-dd]^=1
for t in range(60):A,B=s1(A,B)
df=sorted(np.nonzero(A!=wire(60,Z,p0))[0].tolist());ck('opposite pulses cross and come out four ticks late',df==[28,96],str(df))
# q>=3 one-cell wire, speed 1/3
R=8;b=4;L=60;A=np.full((7,7,L),b);B=A.copy();A[3,3]+=np.tile([-1,-1,1],L//3);B[3,3]+=np.tile([-1,1,-1],L//3);A2,B2=A.copy(),B.copy();A2[3,3,10]+=1;pos=[];lo=9;hi=0
for t in range(1,73):
    A,B=step(A,B,8),A;A2,B2=step(A2,B2,8),A2;q=np.argwhere(A2!=A);lo=min(lo,A2.min());hi=max(hi,A2.max());good=(len(q)<=1) and (t%3!=0 or [list(map(int,i)) for i in q]==[[3,3,10+t//3]]);pos.append(good)
ck('q=8: one-cell wire in flat medium, pulse moves 24 cells in 72 ticks, levels 3..5 only',all(pos) and lo==3 and hi==5)
print('\nall as expected' if not bad else '\nFAILED: '+', '.join(bad),'(%.0f s)'%(time.time()-T0));sys.exit(bool(bad))
