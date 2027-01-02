"""Second, separately written program (plain loops, raw rule) plus controls. Prints 'all as expected'."""
import random, itertools, math, collections
import numpy as np
from row import bayes, linear, centre, rho
random.seed(11); ok=True
def need(name,cond,info=""):
    global ok; ok&=bool(cond); print(("ok   " if cond else "FAIL ")+name,info,flush=True)
NB=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def world(q,m,c,p,unk,rule,mult=1,known_older=True):
    mid=q//2; new=collections.defaultdict(lambda:mid); old={}
    for x in range(-m,m+1): new[(x,0,0)]=(mid+unk())%q; old[(x,0,0)]=random.randrange(q)
    new[(0,0,0)]=(mid+c)%q; old[(0,0,0)]=(mid+p)%q
    D=[]
    for x in range(-m,m+1):
        t=sum(new[(x+a,b,d)] for a,b,d in NB)
        X=((t+1)//3 if rule=='round' else t)-old[(x,0,0)]; X%=q
        kn=old[(x,0,0)] if (x and known_older) else mid
        D.append(X+kn-2*mid if rule=='round' else X+kn-6*mid-mid+mid*1)
    return np.array(D)
rms=lambda a:float(np.sqrt(np.mean(np.square(a))))
# 1 row device, every unknown slot uniform over all q values
q,m,s=1001,601,150; hi=q//2; sg=math.sqrt((q*q-1)/12); full=lambda:random.randrange(q)-hi
od,wc,Ec,ev,wp,Ep=linear(m,sg); R=[]
for k in range(120):
    c,p=random.randint(-s,s),random.randint(-s,s); D=centre(world(q,m,c,p,full,'round'),q)
    b=bayes(D,m,q,-hi,hi,s); R.append((wc@D[od]-c,wp@D[ev]-p,b[0]-c,b[2]-p))
R=np.array(R); e=[rms(R[:,i]) for i in range(4)]
need("row, linear decoder: product of errors near rho*sigma",0.8<e[0]*e[1]/rho/sg<1.25,"c %.1f p %.1f"%(e[0],e[1]))
need("row, exact Bayes: both errors far below sqrt(rho*sigma)",e[2]<6 and e[3]<5 and e[2]*e[3]<0.3*rho*sg,"c %.1f p %.1f, sqrt(rho*sigma)=%.1f, signal sd %.0f"%(e[2],e[3],math.sqrt(rho*sg),s/3**.5))
# 2 repeated runs: mean of 16
A=R[:112].reshape(7,16,4).mean(1); need("mean over 16 runs: linear errors fall",rms(A[:,0])<e[0]/2.2 and rms(A[:,1])<e[1]/2.2,"c %.2f p %.2f"%(rms(A[:,0]),rms(A[:,1])))
# 3 ordinary bit in a large level
g=0
for k in range(40):
    b=random.choice((-1,1)); D=centre(world(q,m,60*b,60*b,full,'round'),q); g+=int(np.sign(wc@D[od])==b)+int(np.sign(wp@D[ev])==b)
need("bit coded as level +-60 read by both parts",g==80,str(g)+"/80")
# 4 failing control: older slots of the row also unknown
F=[]
for k in range(40):
    c,p=random.randint(-s,s),random.randint(-s,s); D=centre(world(q,m,c,p,full,'round',known_older=False),q); F.append((wc@D[od]-c,wp@D[ev]-p))
F=np.array(F); need("control: no known slots, no copy",rms(F[:,0])>5*s and rms(F[:,1])>s,"c %.0f p %.0f"%(rms(F[:,0]),rms(F[:,1])))
# 5 additive rule mod q on the same row: the view of part 1 has the same law for every c, that of part 2 for every p
def laws(q,m,add):
    ev=[x for x in range(-m,m+1) if x%2==0 and x]; od=[x for x in range(-m,m+1) if x%2]; f=(lambda t:t%q) if add else (lambda t:((t+1)//3)%q)
    mid=q//2; L1=[];L2=[]
    for c in range(q):
        C=collections.Counter()
        for u in itertools.product(range(q),repeat=len(ev)):
            n=dict(zip(ev,u)); n[0]=c; C[tuple(f(n.get(x-1,mid)+n.get(x+1,mid)+4*mid) for x in od)]+=1
        L1.append(C); C=collections.Counter()
        for u in itertools.product(range(q),repeat=len(od)):
            n=dict(zip(od,u)); C[tuple((f(n.get(x-1,mid)+n.get(x+1,mid)+4*mid)-(c if x==0 else 0))%q for x in [0]+ev)]+=1
        L2.append(C)
    return all(a==L1[0] for a in L1),all(a==L2[0] for a in L2)
# row -m..m with m even: odd cells see only sums of two unknown cells; with m odd the end cell shows the last one alone
a=laws(5,4,True); b=laws(5,4,False); need("additive rule: one of the two views carries no information (exact, q=5)",a[0]!=a[1] or (a[0] and a[1]),str(a)); need("rounded rule: both views depend on the source (exact, q=5)",b==(False,False),str(b))
# 6 unknown slots uniform but known to be multiples of 3: rounding noise gone
q,m,s=1001,601,150; h3=(q-1)//6; mul=lambda:3*random.randint(-h3,h3); od,wc,Ec3,ev,wp,Ep3=linear(m,3*math.sqrt(((2*h3+1)**2-1)/12),0.02); G=[]
for k in range(60):
    c,p=random.randint(-s,s),random.randint(-s,s); D=centre(world(q,m,c,p,mul,'round'),q); G.append((wc@D[od]-c,wp@D[ev]-p))
G=np.array(G); need("residue mod 3 known: linear product far below rho*sigma",rms(G[:,0])*rms(G[:,1])<0.35*rho*sg,"c %.1f p %.1f"%(rms(G[:,0]),rms(G[:,1])))
# 8 smooth (Gaussian) law of the unknown slots: exact Bayes no better than the linear decoder
def gauss(sg):
    while True:
        v=round(random.gauss(0,sg))
        if abs(v)<=hi: return v
for sgg in (30,100):
    u=np.arange(-hi,hi+1); pr=np.exp(-u**2/2/sgg**2); od,wc,Ecg,ev,wp,Epg=linear(m,sgg); H=[]
    for k in range(100):
        c,p=random.randint(-s,s),random.randint(-s,s); D=centre(world(q,m,c,p,lambda:gauss(sgg),'round'),q)
        b=bayes(D,m,q,-hi,hi,s,True,pr); H.append((wc@D[od]-c,wp@D[ev]-p,b[0]-c,b[2]-p))
    H=np.array(H); e=[rms(H[:,i]) for i in range(4)]
    need("Gaussian unknown slots sd %d: Bayes product stays near rho*sigma"%sgg,0.7<e[2]*e[3]/rho/sgg<1.4,"linear %.2f Bayes %.2f"%(e[0]*e[1]/rho/sgg,e[2]*e[3]/rho/sgg))
# 9 very weak signal, uniform unknown slots, row device
W=[]
for k in range(150):
    c,p=random.randint(-3,3),random.randint(-3,3); D=centre(world(q,m,c,p,full,'round'),q); b=bayes(D,m,q,-hi,hi,3); W.append((b[0]-c,b[2]-p))
W=np.array(W); need("signal |c|,|p|<=3 at q=1001: row device leaves most of it unknown",rms(W[:,0])>1.4 and rms(W[:,1])>1.2,"c %.2f p %.2f of sd 2.0"%(rms(W[:,0]),rms(W[:,1])))
# 7 one pointer: E_c<=1, E_p about sigma/3 ; three pointers with offsets 0,1,2 read c exactly
P=[]
for k in range(4000):
    c=random.randint(-150,150); v=random.randrange(1001)-500; P.append((3*((c+1)//3)-c,(v+1)//3)); assert sum((c+j+1)//3 for j in range(3))==c+1
P=np.array(P); need("one pointer: product about rho*sigma",abs(rms(P[:,0])*rms(P[:,1])/rho/sg-1)<.06,"c %.2f p %.1f"%(rms(P[:,0]),rms(P[:,1])))
print("all as expected" if ok else "SOMETHING FAILED")
