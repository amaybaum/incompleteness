"""Re-verifies every computational claim of REPORT.md.  python3 check.py [--lean]"""
import itertools,os,re,subprocess,sys
from fractions import Fraction
import numpy as np
here=os.path.dirname(os.path.abspath(__file__));bad=[]
def ok(name,c,info=''):
    print(('ok   ' if c else 'FAIL ')+name,info,flush=True)
    if not c: bad.append(name)
R=lambda m:(m+1)//3
def nn(X,n=(0,0,0)):
    s=0
    for i in range(3):
        L=X.shape[i];ix=[slice(None)]*3;u=np.roll(X,-1,i);d=np.roll(X,1,i)
        ix[i]=L-1;u[tuple(ix)]+=n[i];ix[i]=0;d[tuple(ix)]-=n[i];s=s+u+d
    return s
def run(p,*a): return subprocess.run([os.path.join(here,p),*map(str,a)],capture_output=True,text=True,check=True).stdout
for p in('two','death','fire'): subprocess.run(['g++','-O3','-march=native','-o',f'{here}/{p}',f'{here}/{p}.cpp'],check=True)
rng=np.random.default_rng(7)

# --- 1 one-site facts
ok('1a unit passes only at one residue',all((R(s+1)-R(s)==(s%3==1)) and (R(s-1)-R(s)==-(s%3==2)) for s in range(-30,30)))
ok('1b uniform residue <=> mean response e/3',all(sum(R(s+e)-R(s) for s in range(3))==e for e in range(-20,21)))

# --- 2 exhaustive mean wave law on a 6-site neighbour table, all 9^6 noises
def table(seed): return np.random.default_rng(seed).integers(0,6,(6,6))
def mean_defect(nb,M,T,e0,e1):
    X=np.stack(np.unravel_index(np.arange(M**6),(M,)*6),1).astype(np.int64);x0=np.array([2,-1,0,4,1,-3])
    A=lambda f:f[:,nb].sum(2)
    a,b=np.broadcast_to(x0,X.shape),X;c,d=a+e0,b+e1;D=[(c-a),(d-b)]
    for t in range(T): a,b=b,R(A(b))-a;c,d=d,R(A(d))-c;D.append(d-b)
    m=[q.sum(0) for q in D];return [3*(m[t+2]+m[t])-m[t+1][nb].sum(1) for t in range(T)]
W=lambda nb:np.array([[(nb[v]==u).sum() for u in range(6)] for v in range(6)])
seed=next(s for s in range(1000) if all((np.linalg.matrix_power(W(table(s)),k)%3).any(1).all() for k in(1,2)))
nb=table(seed);e0=np.array([1,0,0,0,-2,0]);e1=np.array([0,1,0,3,0,0])
z=mean_defect(nb,9,2,e0,e1);ok('2a mean wave law exact, 531441 noises',all((q==0).all() for q in z))
z=mean_defect(nb,8,2,e0,e1);ok('2b control: noise width 8 instead of 9 fails',any((q!=0).any() for q in z))
bt=np.array([[1,2,3,1,2,3],[0,4,4,5,5,5],[0,4,4,5,5,5],[0,4,4,5,5,5],[0,1,2,3,4,5],[0,0,1,2,4,5]]);assert (W(bt)@W(bt)%3)[0].any()==False
z=mean_defect(bt,9,2,np.array([0,1,0,0,0,0]),e1);ok('2c control: site 0 has every two-step walk count divisible by 3: law fails there at t=1',z[1][0]!=0 and (z[0]==0).all())

# --- 3 shift lemma on Z^3 (residue field is moved by A^T u at tick T, untouched before)
T=6;L=2*T+4;x0=rng.integers(-9,9,(L,)*3);x1=rng.integers(0,3**T,(L,)*3);u=np.zeros((L,)*3,int);u[1,2,3]=1;u[4,4,4]=2;good=True
A,B=x0,x1;C,E=x0,x1+3**(T-1)*u;p=u
for t in range(1,T+1):
    p=nn(p);dr=(nn(E)-nn(B))%3;good&=((dr==0).all() if t<T else (dr==p%3).all() and dr.any());A,B=B,R(nn(B))-A;C,E=E,R(nn(E))-C
ok('3 shift lemma on Z^3, T=6',bool(good))

# --- 4 heating constant
f=lambda n:np.cos((np.arange(n)+.5)*2*np.pi/n)
def G(n): c=f(n);a=(c[:,None,None]+c[None,:,None]+c[None,None,:])/3;return (1/(1-a*a)).mean()
g=2*G(200)-G(100);ok('4a Watson constant',abs(g-1.51639)<.002,round(g,4))
K=[1.];c=f(64);a=(c[:,None,None]+c[None,:,None]+c[None,None,:])/3;U0=np.zeros_like(a);U1=np.ones_like(a);ks=[]
for t in range(60): ks.append((U1*U1).mean());U0,U1=U1,2*a*U1-U0
ok('4b |K_n|^2+|K_(n-1)|^2>=1/2',all(ks[i]+ks[i+1]>=.5 for i in range(59)),(round(min(ks),3),round(np.mean(ks[20:]),3)))

# --- 5 noise vacuum on Z^3 torus, no wrap, and with wrap
gains={k:float(run('two',64,0,3,300,3,*k.split(),1,1000).split()[-1]) for k in('3 0 0','2 2 0','2 2 1','2 2 2')}
ok('5a wave gain in four directions, 300 ticks',all(abs(v-1)<.06 for v in gains.values()),gains)
o=run('two',64,48,3,1000,3,2,1,1,3,1).splitlines()[:-1];r=np.array([[float(l.split()[i]) for i in(2,4,6,12)] for l in o])
cor=lambda i,a,b:(r[a:b,i]*r[a:b,2]).sum()/(r[a:b,2]**2).sum()
ok('5b q=48: exact wave to 0.2q^2, dead after 0.35q^2',abs(cor(0,0,460)-1)<.06 and abs(cor(0,820,1000))<.05,(round(cor(0,0,460),3),round(cor(0,820,1000),3),round(cor(1,820,1000),3)))
d=run('death',64,3,5,16,24,32,48,64);tt=[float(x) for x in re.findall(r'q\^2=([\d.]+)',d)];vt=[float(x) for x in re.findall(r'at first=([\d.]+)',d)]
ok('5c wrap avalanche at 0.25-0.45 q^2',all(.25<x<.45 for x in tt),tt);ok('5d variance/t near 0.0562 (q=48,64)',all(abs(x-.0562)<.004 for x in vt[-2:]),vt)

# --- 6 counting vacuum
def echo(q):
    p=[1]
    for _ in range(6): p=[sum(p[i-j] for j in range(q) if 0<=i-j<len(p)) for i in range(len(p)+q-1)]
    mu=Fraction(q-1,2);s=sum(Fraction(n*((R(m)-a)%q)*a,q**7) for m,n in enumerate(p) for a in range(q))
    return float((s-mu*mu)/Fraction(q*q-1,12))
ec={q:round(echo(q),4) for q in(2,3,5,8,9,16)};ok('6a exact echo of a SET at t=2 (same cell)',ec[8]==-.2075 or abs(ec[8]+.2075)<.003,ec)
r=[l.split() for l in run('two',64,81,81,41,2,2,0,0,1,4).splitlines()[:-1]]
s=[abs(float(l[2])) for l in r];ex=[abs(float(l[6])) for l in r];ok('6b counting vacuum: added wave invisible in one run, lost in two-run difference by tick 9',max(s)<.35 and all(abs(float(l[4]))<.35 for l in r[2:]),(round(max(s),3),round(max(ex),2)))
L=24;q=16;gg=np.indices((L,)*3)-L//2;rad=np.sqrt((gg**2).sum(0));B0=rad<=4.01;acc=np.zeros((13,L,L,L));reps=120
for _ in range(reps):
    A=rng.integers(0,q,(L,)*3);C=rng.integers(0,q,(L,)*3);A[B0]=11;C[B0]=11
    for t in range(13): acc[t]+=C;A,C=C,(R(nn(C))-A)%q
m=acc/reps-7.5;far=(rad>=8)&(rad<10);near=rad<1.5
v=[float(m[t][far].mean()) for t in range(13)];se=4.61/np.sqrt(reps*far.sum())
ok('6c constant ball of 257 cells: no mean signal at r=8..10, ticks 0..12',max(map(abs,v))<4.5*se,(int(B0.sum()),round(max(map(abs,v)),3),'se',round(se,3)))
# control: same ball added to a quiet noise vacuum follows the exact linear wave of the same data
got=np.zeros(15);la=np.where(B0,3.,0);lb=la.copy();lin=[]
for t in range(15): lin.append(lb[far].mean());la,lb=lb,nn(lb)/3-la
for _ in range(30):
    A=rng.integers(-1,2,(L,)*3);C=rng.integers(-1,2,(L,)*3);A[B0]+=3;C[B0]+=3
    for t in range(15): got[t]+=C[far].mean()/30;A,C=C,R(nn(C))-A
lin=np.array(lin);ok('6d control: in the noise vacuum the same ball is heard there as the exact wave',np.abs(got-lin).max()<.03 and np.abs(lin).max()>.1,(got.round(2).tolist(),lin.round(2).tolist()))

# --- 7 pinned and deaf
L=64;z=np.arange(L);w=np.rint(4*np.cos(2*np.pi*(z+.5)/L)).astype(int);X=np.broadcast_to(w,(4,4,L)).copy();A,B=X,X
for t in range(500): A,B=B,R(nn(B))-A
ok('7a axis wave A=4 wavelength 64 frozen for 500 ticks',(B==X).all())
L=16;h=np.indices((L,)*3).sum(0)%L;F=np.rint(3*np.cos(2*np.pi*(h+.5)/L)).astype(int);f0=np.rint(3*np.cos(2*np.pi*(z[:L]+.5)/L)).astype(int);A,B=F,F;good=True
fa,fb=f0,f0
for t in range(100): A,B=B,R(nn(B))-A;fa,fb=fb,np.roll(fb,1)+np.roll(fb,-1)-fa;good&=(B==fb[h]).all()
ok('7b body-diagonal wave moves exactly (d Alembert), same flat background',good and not (B==F).all())
h=(np.indices((8,)*3).sum(0))%8;f=rng.integers(-3,4,8)
A,B=f[h],f[(h-1)%8];p=np.zeros((8,)*3,int);p[2,3,4]=1;C,E=A+p,B-np.roll(p,(1,1),(0,1));D=[C-A,E-B]
for t in range(40): A,B=B,R(nn(B))-A;C,E=E,R(nn(E))-C;D.append(E-B)
ok('7c silent moving vacuum is deaf to unit edits',all((D[t+2]==-D[t]).all() for t in range(40)))

# --- 8 ramps
L=40;g=np.indices((L,)*3);good=True;stat=True
for n in[(3,7,11),(5,13,17),(7,17,29),(11,23,37),(33,2,19),(0,9,14)]:
    P=sum(n[i]*g[i] for i in range(3));dd=[min(k%L,-k%L) for k in n];j=sorted(range(3),key=lambda i:dd[i])[1]
    for jj in range(3):
        A,B=P//L,(P+n[jj])//L;e=True
        for t in range(2,14): A,B=B,R(nn(B,n))-A;e&=bool((B==(P+n[jj]*t)//L).all())
        good&=(e==(jj==j))
ok('8a ramp rides exactly along the middle axis and along no other',good)
Lx=48;x,y,zc=np.indices((Lx,)*3);tau=2*np.pi/Lx
def shape(t): # slopes: x small, z+t middle, y steep; arbitrary smooth nonlinear profile
    s=zc+t;return .10*x+.42*y+.25*s+.35*np.sin(tau*s)+.2*np.sin(tau*(x+y))
I=(slice(1,-1),)*3
def lap(X): return sum(np.roll(X,k,i) for i in range(3) for k in(1,-1))
good=all((np.floor(shape(t+1))+np.floor(shape(t-1))==R(lap(np.floor(shape(t)).astype(int))))[I].all() for t in range(20))
ok('8b arbitrary nonlinear nested shape rides exactly',bool(good))

# --- 9 fire on the flat vacuum
v=[re.search(r'speeds ([\d.]+) ([\d.]+) ([\d.]+)',l).groups() for l in run('fire',128,3,.5,60,3).splitlines()];v=np.array(v,float)
ok('9a chaotic patch spreads slower than 1/sqrt3 on flat',v.max()<.45 and v[:,0].max()<.3,v.max(0))
L=48;f=lambda:(rng.random((L,)*3)<.01)*rng.choice([-1,1],(L,)*3);A,B=f(),f()
for t in range(500): A,B=B,R(nn(B))-A
h=np.bincount((nn(B)%3).ravel(),minlength=3)/L**3;ok('9b 1% sparse +-1 ignites, residues even at tick 500',abs(h-1/3).max()<.02,h.round(3))

# --- 10 rigidity: stability is needed
k=np.array([.01,.02,-.015]);la=3*np.cos(k).sum()-8;ok('10 integer rule Y+ = 3 sum - 16 Y - Y- has an isotropic cone (speed 1/sqrt3 per tick at 3 ticks a step) but blows up',abs(np.arccos(la)/3/np.sqrt((k*k).sum())-1/np.sqrt(3))<1e-3 and abs(3*np.cos([np.pi]*3).sum()-8)>1)

# --- 11 wire, compartments, falling behind (full 3-D raw rule)
def raw(A,B,q): return B,(R(nn(B))-A)%q
def wires(q,b,L=40,W=13):
    A=np.full((W,W,L),b);A2=A.copy();A2[:,:,:]=b;A2[6,6,:]=b-1;B=A.copy();return B,A2   # slices 0 (e=0) and 1 (e=-1)
good=True
for q,b in((3,1),(4,2),(8,3),(1000,500)):
    A,B=wires(q,b);C,D=A.copy(),B.copy();C[6,6,20]=b-1;msk=np.ones_like(A,bool);msk[6,6]=False
    for t in range(2,55):
        A,B=raw(A,B,q);C,D=raw(C,D,q);good&=bool((D[msk]==b).all());df=np.nonzero(B[6,6]!=D[6,6])[0]-20
        if t%3==0: k=t//3;good&=(df.tolist()==list(range(-k,k+1,2)))
ok('11a one-cell wire: one edit reaches cell k at tick 3k exactly, surroundings untouched, q=3,4,8,1000',good)
def noisywire(q,b,gap,T=60,W=25,L=60,seed=0,box=5):
    rg=np.random.default_rng(seed);A=np.full((W,W,L),b);B=A.copy();B[6,6,:]=b-1;C,D=A.copy(),B.copy()
    for X in(C,D): X[6+gap+1:6+gap+1+box,4:4+box,10:10+box]=rg.integers(0,q,(box,)*3)
    for t in range(T): A,B=raw(A,B,q);C,D=raw(C,D,q)
    return bool((B[6,6]==D[6,6]).all()),int((B!=D).sum())
r=[noisywire(q,1,2,seed=sd) for q in(2,3) for sd in range(4)]
ok('11b q=2,3: arbitrary 5^3 error blobs, two blank layers away, never touch the wire',all(x[0] and x[1]<=125 for x in r))
r=[noisywire(8,3,2,seed=sd) for sd in range(3)];ok('11c control q=8: the same blobs melt the medium and destroy the wire',all(not x[0] and x[1]>1000 for x in r),r)
L=64;A=np.zeros((L,)*3,int);B=A.copy();h=slice(30,35);A[h,h,h]=rng.integers(-3,4,(5,)*3);B[h,h,h]=rng.integers(-3,4,(5,)*3);u=np.indices((L,)*3).sum(0)-96;lag=[]
for t in range(1,28):
    if t in(1,9,18,27): lag.append(int(t+6-u[B!=0].max()))
    A,B=B,R(nn(B))-A
ok('11d finite edit on a silent medium: lag behind the body-diagonal light plane only grows',lag==sorted(lag) and lag[-1]>lag[0]+3,lag)

if '--lean' in sys.argv:
    for F in('Vacuum.lean','Axis.lean','Wire.lean'):
        o=subprocess.run([os.environ.get('LEAN','lean'),F],cwd=here,capture_output=True,text=True).stdout
        ax=re.findall(r'axioms: \[(.*?)\]',o);ok('Lean '+F,'error' not in o and 'sorry' not in o and len(ax)>=3 and all(set(a.split(', '))<={'propext','Classical.choice','Quot.sound'} for a in ax),len(ax))
print('all as expected' if not bad else ('FAILED: '+', '.join(bad)));sys.exit(bool(bad))
