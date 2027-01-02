import subprocess,os,re,numpy as np,random
os.chdir(os.path.dirname(os.path.abspath(__file__)));bad=[]
def ck(n,ok,*i): print('ok  ' if ok else 'BAD ',n,*i,flush=True);bad.extend([] if ok else [n])
# Lean
o=subprocess.run(['lean','Damped.lean'],capture_output=True,text=True).stdout  # lean 4.33.0 on the PATH, Mathlib on LEAN_PATH
ck('Damped.lean: 4 theorems, standard axioms only',o.count('depends on axioms: [propext, Classical.choice, Quot.sound]')==4 and 'error' not in o and 'sorry' not in o)
# damped sound in the continuum, radial: transform h exp(-D k^2 t)+b exp(-G k^2 t) cos(ckt)
trap=lambda y,x:float(((y[1:]+y[:-1])/2*np.diff(x)).sum())
def damped(t,c,G,D,b):
    s=np.sqrt(2*G*t);r=np.linspace(1e-6,c*t+12*max(s,np.sqrt(2*D*t)),400001)
    N=lambda x,v:np.exp(-x*x/(2*v))/np.sqrt(2*np.pi*v)
    dN=lambda x,v:-x/v*N(x,v)
    g=b/2*(dN(r-c*t,2*G*t)+dN(r+c*t,2*G*t))+(1-b)*dN(r,2*D*t)
    return r,-2*r*g                                  # weight per dr
c,G,D,b=.577,.3,.2,.6;info=[];ok=True
for t in(100,1000,10000,100000):
    r,m=damped(t,c,G,D,b);W=trap(abs(m),r);kap=1/np.sqrt(2*G*t);eps=0
    for k in np.linspace(kap/20,kap,8): eps=max(eps,abs(trap(m*np.sinc(k*r/np.pi),r)-((1-b)*np.exp(-D*k*k*t)+b*np.exp(-G*k*k*t)*np.cos(c*k*t))))
    low=c*np.sqrt(t/(2*G))*(b*np.exp(-.5)-2*eps)/8-b/4-(1-b);asy=b*c*np.sqrt(t/(np.pi*G))
    ok&=eps<1e-3 and low<=W;info.append((t,round(low,1),round(W,1),round(asy,1)))
ck('damped sound + heat: (tick, Lean bound, true weight, b c sqrt(t/pi G))',ok and abs(info[-1][2]/info[-1][3]-1)<.05,info)
# k-suppressed (neutral) error: moved source = x-derivative; weight stays bounded
v=[]
for t in(1000,10000,100000):
    r,m=damped(t,c,G,D,1.);g=m/(4*np.pi*r*r);v.append(2*np.pi*trap(r*r*abs(np.gradient(g,r)),r))
ck('neutral error (a source moved by one cell) needs only a bounded weight',max(v)/min(v)<1.1,[round(x,2) for x in v])
# damping proportional to k: every wavelength lives for the same number of periods; bounded weight
def cq(T,ga):
    r=np.linspace(0,60*T,600001);s=T*(ga+1j);return trap(4*np.pi*r*r*abs((s/(np.pi**2*(s*s+r*r)**2)).real),r)
ck('damping ~k (fixed number of periods): weight does not depend on time',all(abs(cq(10,x)/cq(1000,x)-1)<1e-3 for x in(.1,.03)),{x:round(cq(100,x),1) for x in(.3,.1,.03)})
# toy rule
import toy,toy_law
ck('toy automaton: reversible; 25 errors, at tick t exactly t+1 plus and t minus cells',toy.test())
rng=np.random.default_rng(3);res=[];worst=0
for T in(50,200):
    ks=np.array([.03,.06,.1,.15,.2]);acc=0
    for _ in range(4):
        f,r,A=toy_law.sample(T,1500000//T//4,rng);S=lambda x,k:np.sinc(k*np.linalg.norm(x,axis=-1)/np.pi)
        acc=acc+np.array([S(A,k).mean()+(S(f,k)-S(r,k)).sum(1).mean() for k in ks])/4
    e=abs(acc-np.cos(toy_law.c*ks*T)).max();worst=max(worst,e);res.append((T,2*T+1,round(e,2)))
ck('toy response is cos(kT/sqrt3) for k<=0.2: (ticks, changed cells, largest error)',worst<.25,res)
T=60;f,r,A=toy_law.sample(T,120000,rng);sg=rng.choice([-1,1],size=(len(f),1,3));out=[]
for d in((1,0,0),(1,1,0),(1,1,1)):
    k=.1*np.array(d)/np.linalg.norm(d);C=lambda x:np.cos((x*sg)@k);out.append(round(float(C(A[:,None]).mean()+(C(f)-C(r)).sum(1).mean()),2))
ck('toy, k=0.1, T=60, three directions of k, against',max(abs(x-np.cos(toy_law.c*6)) for x in out)<.1,round(float(np.cos(toy_law.c*6)),2),out)
# crossed tracks, own replay
from ind import *
ck('crossed background solves the raw rule',solves(crossed,2,4,(10,10,10),range(1,5)))
mx,tot,mom,four=singles(12)
ck('single errors: at most 2 cells',mx==2,mx)
ck('second moments at tick 4,8,12: 0.4 t^2 times unit matrix',all(np.allclose(mom[t],.4*t*t*np.eye(3)) for t in(4,8,12)))
ck('but the mean response is zero at every odd tick and has the opposite sign at ticks 2,6,10',all(abs(tot[t])<1e-9 and abs(mom[t]).max()<1e-9 for t in(1,3,5,7,9,11)) and np.allclose(tot[[2,6,10]],-1.6) and np.allclose(tot[[4,8,12]],1.6))
random.seed(4);m=0
for _ in range(150):
    t0=random.randrange(4);r0=[random.randrange(10) for _ in range(3)];d=[random.randint(-2,2) for _ in range(3)]
    if d==[0,0,0]: continue
    r1=tuple(a+b for a,b in zip(r0,d));r0=tuple(r0)
    if sum(d)%2==0: st=({},{r0:1-crossed(t0,r0),r1:1-crossed(t0,r1)},t0)
    else:
        *_,(t,p,cc)=evolve(crossed,2,t0,{},{r0:1-crossed(t0,r0)},1);cc=dict(cc)
        if r1 in cc: del cc[r1]
        else: cc[r1]=1-crossed(t,r1)
        st=(p,cc,t)
    *_,(t,p,cc)=evolve(crossed,2,st[2],st[0],st[1],80);m=max(m,len(set(p)|set(cc)))
ck('150 random close pairs: at most 8 places on two slices after 80 ticks',m<=8,m)
L=[l for l in open('../K1/scan.log') if 'ALL-LEAVE' in l and 'dirs' in l];random.shuffle(L);ok=True
for l in L[:12]:
    a=tuple(map(int,re.search(r'a=\((\d+),(\d+),(\d+)\)',l).groups()));g0,g1=re.search(r'g0=(\d+) g1=(\d+)',l).groups();P,bg=table(a,g0,g1,2);ends=set()
    for t0 in range(P):
        for n0 in itertools.product(range(len(g0)),repeat=3):
            if n0[2]>1 or n0[1]>1: continue
            *_,(t,p,cc)=evolve(bg,2,t0,{},{n0:1-bg(t0,n0)},14)
            ends|={tuple(np.sign(np.array(s)-n0)*(abs(np.array(s)-n0)>5)) for s in cc}
    ok&=len(ends)==2 and np.linalg.matrix_rank(np.array(list(ends)))==1
ck('12 of the 49 all-leave backgrounds replayed: two opposite directions only',ok and len(L)==49,len(L))
P,bg=table((1,2,3),'11010010','11000000',2);h={}
for t0 in range(P):
    for n0 in range(8):
        for t,p,cc in evolve(bg,2,t0,{},{(n0,0,0):1-bg(t0,(n0,0,0))},120): h[t-t0]=max(h.get(t-t0,0),len(cc))
ck('linear example: worst error 120 cells at tick 119, 61 at tick 120',h[119]==120 and h[120]==61,h[119],h[120])
print('all as expected' if not bad else 'FAILED '+str(bad))
