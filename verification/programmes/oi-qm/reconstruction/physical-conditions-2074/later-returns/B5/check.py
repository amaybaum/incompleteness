from fractions import Fraction as F
from itertools import product
import math,random
ok=lambda n,c:print(("PASS " if c else "FAIL ")+n)
random.seed(1)
# exact: closed loop, one-to-one contact with order N undone by N-1 repeats (Z_5 shear on x1,p1,x2,p2)
d=5;phi=lambda v:(v[0],(v[1]-v[3])%d,(v[2]+v[0])%d,v[3])
def rep(v,n):
    for _ in range(n): v=phi(v)
    return v
ok("Z5 contact: 4 further contacts undo it",all(rep(phi(v),4)==v for v in product(range(d),repeat=4)))
# exact: pad. inside gets a+k, outside keeps k: outside learns nothing, inside can restore nothing
out={a:sorted(k for k in product((0,1),repeat=2)) for a in product((0,1),repeat=2)}
ins={a:sorted((a[0]^k[0],a[1]^k[1]) for k in product((0,1),repeat=2)) for a in out}
ok("pad: outside and inside each independent of the input",len(set(map(str,out.values())))==1==len(set(map(str,ins.values()))))
# exact: switched contact on bit cells is one-to-one but not affine
G=lambda v:(v[0],v[1]^(v[2]&v[5]),v[2],v[3]^(v[0]&v[5]),v[4]^(v[0]&v[2]),v[5]) # xc,pc,x1,p1,x2,p2
W=list(product((0,1),repeat=6)); X=lambda a,b:tuple(i^j for i,j in zip(a,b)); z=(0,)*6
ok("switched contact one-to-one",len(set(map(G,W)))==64)
ok("switched contact NOT affine",any(X(X(G(a),G(b)),X(G(X(a,b)),G(z)))!=z for a in W for b in W))
# exact rational check of ellipse lemma: |v+|<=w+,|v-|<=w- => tau in ellipse; Pythagorean vectors
bad=0
for _ in range(3000):
    def pv():
        a,b=random.randint(-9,9),random.randint(1,9);n=a*a+b*b;r=F(random.randint(0,6),6);w=F(random.randint(1,12),12)
        x,y=F(a*a-b*b,n),F(2*a*b,n);
        return w,w*r*x,w*r*y
    w1,x1,y1=pv();w2,x2,y2=pv();m=w1+w2;vx,vy=x1+x2,y1+y2;tx,ty=x1-x2,y1-y2;l2=vx*vx+vy*vy
    # m^2 tau^2 - (tau.v)^2 <= m^2(m^2-l^2)
    if m*m*(tx*tx+ty*ty)-(tx*vx+ty*vy)**2>m*m*(m*m-l2): bad+=1
ok("ellipse lemma, 3000 exact rational cases",bad==0)
# floating attack on S^2+4D^2<=8 : random states of A given (k,f) sharing marginals per k
worst=0
for _ in range(40000):
    K=random.choice((1,2,3));S=[0,0,0,0];zc=0;T=[[0,0],[0,0]]
    ms=[random.random() for _ in range(K)];s=sum(ms)
    for m in ms:
        m/=s;l=m*random.random()**.5*random.choice((0,1,1));th=random.uniform(0,6.283);v=(l*math.cos(th),l*math.sin(th));zc+=abs(v[0]);b=math.sqrt(m*m-l*l)
        g=random.uniform(0,6.283)
        for j,sgn in((0,1),(1,-1)):
            e=random.uniform(0,6.283) if random.random()<.5 else sgn*math.atan2(b,m)+random.gauss(0,.05)
            p,q=m*math.cos(e),b*math.sin(e);c,sn=math.cos(th),math.sin(th)
            T[j][0]+=p*c-q*sn;T[j][1]+=p*sn+q*c
    val=math.hypot(T[0][0]+T[1][0],T[0][1]+T[1][1])+math.hypot(T[0][0]-T[1][0],T[0][1]-T[1][1])
    worst=max(worst,val*val+4*zc*zc)
ok("S^2+4D^2<=8 in 40000 random trials, largest %.4f"%worst,worst<=8+1e-9)
for n,eta in((1,.2),(5,.2),(20,.2),(100,.2),(3,.9)): print("copies",n,"strength",eta,"V<=%.4f"%((1-eta**2)**(n/2)))
