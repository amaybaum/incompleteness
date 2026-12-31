import numpy as np, subprocess, os, itertools, sys, math
os.chdir(os.path.dirname(os.path.abspath(__file__))); bad=[]
def ck(n,ok,*i): print('ok  ' if ok else 'BAD ',n,*i,flush=True); bad.extend([] if ok else [n])
# 1. the price formula on responses that do and do not obey the wave law
def SS(k,r): return np.where(r==0,k,np.sin(k*r)/np.where(r==0,1,r))
def lattice(t,kick):
    n=2*t+5;h=n//2;p=np.zeros((n,)*3);q=p.copy();q[h,h,h]=1
    if not kick:p[h,h,h]=1
    for _ in range(1,t):
        s=sum(np.roll(q,e,a) for a in range(3) for e in(1,-1))/3-p;p,q=q,s
    x=np.arange(n)-h;r=np.sqrt(x[:,None,None]**2+x[None,:,None]**2+x[None,None,:]**2);return r[q!=0],q[q!=0]
ok=True;info=[]
for t in(20,30,40):
    r,m=lattice(t,False);T=(t-.5)/math.sqrt(3);kap=0.6;ks=np.linspace(1e-3,kap,60)
    eps=max(abs((m*SS(k,r)).sum()-k*math.cos(k*T))/k for k in ks);n=kap*T;low=n*(1-2*eps)/8-1/8-1/(8*n);w=abs(m).sum();ok&=w>=low and eps<.35;info.append((t,round(eps,3),round(low,2),round(w,1)))
ck('displacement on the exact lattice wave: (tick, error eps, lower bound, true weight)',ok,info)
info=[(t,round(m.sum(),3)) for t in(10,30) for r,m in[lattice(t,True)]];ck('kick: total weight equals t',all(abs(a-b)<1e-9 for a,b in info),info)
T=10.;ks=np.linspace(.01,2,400);two=max(abs(SS(k,np.array(T))-k*math.cos(k*T))/k for k in ks);line=max(abs(math.cos(k*T)-math.cos(k*T)) for k in ks)
ck('control: two runners (stripes) fail the hypothesis in 3-D (eps>=1/2), but are an exact wave in 1-D',two>.5 and line==0,round(two,2))
# 2. crossed tracks, raw rule, both parity classes
import cross
L=cross.L
ck('crossed background solves the raw rule on all cells, period 4',all(np.array_equal(cross.step(cross.bg(t),cross.bg(t+1)),cross.bg(t+2)) for t in range(8)))
mx=0;M=np.zeros((3,3));n=0;kinds={}
for ph in range(4):
    for cl in(0,1):
        seen=set()
        for r in itertools.product(range(20,30),range(20,30),range(20,22)):
            if (sum(r)+ph+1)%2!=cl: continue
            f=(3*(r[1] if cl==0 else r[0])+5*r[2])%10
            if f in seen: continue
            seen.add(f);b0=int(cross.bg(ph+1)[r])
            for t,d in cross.run([(1,r)],17,ph): mx=max(mx,int(d.sum()))
            c=(np.argwhere(d)-np.array(r)+20)%L-20;v=cross.bg(ph+17)[d];n+=1
            M+=sum((1-2*int(a))*(1-2*b0)*np.outer(e,e) for a,e in zip(v,c))
            k=tuple(sorted(map(tuple,c.tolist())));kinds[k]=kinds.get(k,0)+1
M/=n*256
ck('all %d classes of one-cell errors: at most 2 cells; runners along x, y, z'%n,mx==2 and len(kinds)==4 and n==80,list(kinds.values()))
ck('second moments of the mean response are 0.4 times the unit matrix',np.allclose(M,.4*np.eye(3)),M.diagonal())
s=np.linspace(0,3,301);ax=abs((2+np.cos(s))/3-np.cos(s/3**.5));i=np.argmax(ax>.1);ck('moving part (cos kx t+cos ky t+cos kz t)/3 leaves cos(kt/sqrt3) by 0.1 on an axis at kt=',1<s[i]<2.5,s[i],'on the diagonal it never leaves')
# 3. pairs
from pairs import go
o=subprocess.run([sys.executable,'pairs.py','60'],capture_output=True,text=True).stdout;ck('4960 close pairs, none grows',"4960" in o and 'grows' not in o,o.strip())
import random;random.seed(1);a=0
for _ in range(60):   # same rule as groups.py: larger at tick 240 than at tick 120
    t0=random.randrange(4);o=(0,random.randrange(10),random.randrange(2));P=set();C=set()
    while len(P)+len(C)<10:
        d=[random.randrange(3) for _ in range(3)];(C if sum(d)%2==0 else P).add(tuple(x+y for x,y in zip(o,d)))
    u=go(t0,P,C,120,400);v=u and go(t0,u[0],u[1],120,400);a+=not v or len(v[0]|v[1])>max(40,len(u[0]|u[1])+4)
ck('control: groups of ten in a 3x3x3 box mostly grow',a>30,a,'of 60')
# 4. no three track directions in one class
import tracks
ck('no one-class pattern with tracks along x, y and z, periods dividing 6 (SAT)',tracks.solve(6,0,0)=='UNSAT')
r=tracks.solve(10,0,0,need=0,extra=lambda idx,tau,cells:[[tau[(0,y,z),0] for y in range(10) for z in range(10)],[tau[(x,y,0),2] for x in range(10) for y in range(10)]])
ck('control: the same program finds x- and z-tracks together',isinstance(r,tuple),[sum(v==a for v in r[1].values()) for a in(0,1,2,None)] if isinstance(r,tuple) else r)
# 5. scan, gliders, memory
def cc(n):
    if not os.path.exists(n): subprocess.run(['g++','-O2','-o',n,n+'.cpp'],check=True)
for n in('scan','gas','memory'): cc(n)
o=subprocess.run(['./scan','2','6','60','60'],capture_output=True,text=True).stdout
al=[l for l in o.splitlines() if 'ALL-LEAVE' in l];ck('scan q=2, six phases: in every background where all single errors leave there is one axis only',len(al)>0 and all(l.count('(')==3 for l in al),len(al))
o=subprocess.run(['./gas','1500','1'],capture_output=True,text=True).stdout
b=sum(int(l.split()[-1]) for l in o.splitlines() if 'more than' in l);t=sum(int(l.split()[-1]) for l in o.splitlines() if l.startswith('   '))-sum(int(l.split()[-1]) for l in o.splitlines() if 'no contact' in l)
ck('two gliders in contact: share that ends in more than 150 cells',b/t>.9 and 'yes' in o,b,'of',t)
o=subprocess.run(['./memory','2','12','2000','30'],capture_output=True,text=True).stdout
v,w=[list(map(float,x.split())) for x in o.split('4,..:')[1].split('| k=0:')];ck('q=2 random state forgets at the same rate for wavelength 12 and for k=0 (no conserved density)',abs(v[7]-w[7])<.07 and v[14]<.16 and w[14]<.16,v[0],v[7],v[14],w[0],w[7],w[14])
print('all as expected' if not bad else 'FAILED '+str(bad))
