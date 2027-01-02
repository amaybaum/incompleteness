import itertools,math,random
from collections import Counter
F=99
def test(L,phi,shapes,push=False):
    # path of 3 in half units: phi(before,now); state before y, now z: stretches b, s; E = sum w^2 + phi+phi (half units)
    ok=True;full=True
    for s in shapes:
        z=(0,s[0],s[0]+s[1]);A=Counter()
        for b in shapes:
            e=phi[b[0]][s[0]]+phi[b[1]][s[1]]
            if e>=F: continue
            for y0 in range(-4,5):
                y=(y0,y0+b[0],y0+b[0]+b[1]);w=[z[i]-y[i] for i in range(3)];M=sum(w)
                if abs(M)<=3: A[(M,sum(q*q for q in w)+e)]+=1
        if any(A[(-m,e)]!=n for (m,e),n in A.items()): ok=False
        if not any(m==1 for m,e in A): full=False
    return ok,full
for L,V in((2,40),(3,3)):
    idx=[(i,j) for i in range(L) for j in range(i,L)];sh=list(itertools.product(range(L),repeat=2));n=p=q=0
    for v in itertools.product(list(range(V+1))+[F],repeat=len(idx)):
        if min(v)>0: continue
        phi=[[0]*L for _ in range(L)]
        for (i,j),x in zip(idx,v): phi[i][j]=phi[j][i]=x
        n+=1
        a,b=test(L,phi,sh);p+=a;q+=a and b
    print("count test path 3, L",L,"values 0..",V,"tables",n,"pass",p,"pass and always a state at M=1",q)
# 3 bonds, equal masses: cold star, one unit arriving at centre, energy sum u^2=1, momentum sum w=1
R=range(-2,3);sol=0
for w in range(-3,4):
    out=(w-1,w,w)
    sol+=sum(x*x for x in out)<=1 and w==1
print("cold 3-branch, unit in, equal masses: successors",sol,"; with 1 unit of heat:",[(w,(w-1,w,w)) for w in(1,) if (w-1)**2+2*w*w<=2])
# Theorem 6 at corners: 16 fixed + 8 correlated, and signalling control
def S(E): return E[0][0]+E[0][1]+E[1][0]-E[1][1]
w1=-9
for a in itertools.product((1,-1),repeat=2):
    for b in itertools.product((1,-1),repeat=2):
        E=[[a[i]*b[j] for j in(0,1)] for i in(0,1)];w1=max(w1,S(E)+2)
for s in itertools.product((1,-1),repeat=3): E=[[(s[0]*(s[1] if i else 1)*(s[2] if j else 1))*(-1 if i&j else 1) for j in(0,1)] for i in(0,1)];w1=max(w1,S(E))
print("max S+2|A| at 24 corners",w1,"; control signalling (A=1 always, B=sign):",4+2)
# tightness: B4 (each table drops its losing setting pair with weight D); B3 mix
D=(2**.5-1)/4;print("B4 tight: S at shift D=0.1036:",4*(1-2*(.25-D)),"B3 mix p=.4142:",2*(1-.41421356)+4*.41421356)
print("S=2.42: p>=",.42/2,"D>=",.42/8,"chance <=",1.5-2.42/4)
# circle law with ONE seed for all looks; measure of u-interval of each outcome string = product rule
def look(f,a,c,sg):
    t=f-a;n=1+sg*c*math.cos(t);p=n/2
    return p,a+math.atan2(math.sqrt(1-c*c)*math.sin(t)/n,(math.cos(t)+sg*c)/n)
rng=random.Random(2);dev=0
def chance(f,seq,out): # quantum, 2x2 real matrices
    v=[math.cos(f/2),math.sin(f/2)]
    for (a,c),s in zip(seq,out):
        q=[[(1+math.cos(a))/2,math.sin(a)/2],[math.sin(a)/2,(1-math.cos(a))/2]]
        hi,lo=math.sqrt((1+s*c)/2),math.sqrt((1-s*c)/2)
        K=[[hi*q[i][j]+lo*((i==j)-q[i][j]) for j in(0,1)] for i in(0,1)];v=[K[0][0]*v[0]+K[0][1]*v[1],K[1][0]*v[0]+K[1][1]*v[1]]
    return v[0]**2+v[1]**2
def run(f,u,seq,bad=False):
    o=[]
    for a,c in seq:
        p,_=look(f,a,c,1)
        if u<p: o.append(1);f=look(f,a,c,1)[1];u=u if bad else u/p
        else: o.append(-1);f=look(f,a,c,-1)[1];u=u if bad else (u-p)/(1-p)
    return tuple(o)
def exact(f,seq,bad=False,N=20000):
    c=Counter(run(f,(k+.5)/N,seq,bad) for k in range(N));return max(abs(c[o]/N-chance(f,seq,o)) for o in itertools.product((1,-1),repeat=len(seq)))
g=b=0
for _ in range(25):
    f=rng.uniform(0,6.28);seq=[(rng.uniform(0,6.28),rng.uniform(.1,.95)) for _ in range(4)];g=max(g,exact(f,seq));b=max(b,exact(f,seq,True))
print("ONE seed for 4 looks: worst deviation from quantum on a grid of 20000 seeds",g,"control u not updated",b)
# one-to-one: strictly increasing and inverse
m=0
for _ in range(20000):
    f,a,c,u=rng.uniform(-3,3),rng.uniform(-3,3),rng.uniform(.05,.95),rng.random();p,_x=look(f,a,c,1);s=1 if u<p else -1;f2=look(f,a,c,s)[1];u2=u/p if s==1 else (u-p)/(1-p)
    f0=look(f2,a,c,-s)[1];p0=look(f0,a,c,1)[0];u0=u2*p0 if s==1 else p0+u2*(1-p0);m=max(m,abs(math.sin((f0-f)/2)),abs(u0-u))
print("circle law undone, worst error",m)
