"""Which settings can people inside choose, and where does the limit then lie? Exact in v: S = s0 + s1*v (s1 in units sqrt3 allowed).
Angles are measured from the contact direction; body readings: ca*Sz + sa*Sx. Correlations after contact and loss: <Sz Z>=1, <Sx X>=-(r3/2)v, <Sz>=<Z>=1/2, all others 0."""
from fractions import Fraction as F
from itertools import product
from math import sqrt
from circuit import K,O,I,mul,add,sc,kron,tr,P,Q,C,D,pair,X,Z,e2,N
h=F(1,2); cosd={0:K(1),60:K(h),120:K(-h),180:K(-1),240:K(-h),300:K(h)}; sind={0:O,60:K(0,h),120:K(0,h),180:O,240:K(0,-h),300:K(0,-h)}
G=list(cosd); fl=lambda k:float(k.a)+float(k.b)*sqrt(3)
# device readings o + x X + z Z
def helper(al,be): return (cosd[al]*cosd[be],sind[al]*sind[be],O)          # first helper: prepared al, asked be
def table(f):   # all +-1 functions of (answer, pointer afterwards); checked against matrices below
    return f
def joint(al,be):
    o,x,_=helper(al,be); res=set()
    for s in product((1,-1),repeat=4):     # s(answer,pointer)
        f0=F(sum(s),4); f1=F(s[0]+s[1]-s[2]-s[3],4); f2=F(s[0]-s[1]+s[2]-s[3],4); f3=F(s[0]-s[1]-s[2]+s[3],4)
        t=(K(f0)+K(f1)*o, K(f1)*x, K(f2)*cosd[al]+K(f3)*cosd[be]); res.add(tuple((k.a,k.b) for k in t))
    return res
def check():
    # pointer and answer after the helper's contact, by matrices: D prepared al along (contact+al)
    for al,be in product((0,60,120,300),(60,120,240)):
        pa=(60+al)%360; pb=(60+be)%360
        for (A,B,want) in ((Q[pb],e2,helper(al,be)),(e2,Z,(O,O,cosd[al])),(Q[pb],Z,(O,O,cosd[be]))):
            D2=add(kron(e2,P[60]),kron(X,N(P[60]))); M=mul(mul(D2,kron(B,A)),D2)
            red=[[O,O],[O,O]]
            for i,j,k,l in product((0,1),repeat=4): red[i][j]=red[i][j]+M[2*i+k][2*j+l]*P[pa][l][k]
            o,x,z=want; W=add(add([[o,O],[O,o]],[[O,x],[x,O]]),[[z,O],[O,K(0)-z]])
            assert red==W,(al,be,red,W)
    print("device readings through one helper checked against matrices (36 cases)")
def turn(r,k): # turn the device by k first: Z->cZ+sX, X->cX-sZ
    o,x,z=r; c,s=cosd[k],sind[k]; return (o,c*x+s*z,c*z-s*x)
def best(dev,body,name):
    bestv=(9,None); top=(0,None); dev=list(dev); hf=K(h)
    val=[[(0,0)]*len(dev) for _ in body]
    for i,a in enumerate(body):
        for j,(o,x,z) in enumerate(dev):
            val[i][j]=(fl(cosd[a]*(z+o*hf)),fl(sind[a]*x*K(0,-h)))
    n=len(dev)
    for i,i2 in product(range(len(body)),repeat=2):
        u=[(val[i][j][0]+val[i2][j][0],val[i][j][1]+val[i2][j][1]) for j in range(n)]; w=[(val[i][j][0]-val[i2][j][0],val[i][j][1]-val[i2][j][1]) for j in range(n)]
        for p,q in product(set(u),set(w)):
            s0,s1=p[0]+q[0],p[1]+q[1]
            if s0+s1>top[0]+1e-9: top=(s0+s1,(body[i],body[i2],u.index(p),w.index(q)))
            if s1>1e-12 and (2-s0)/s1<bestv[0]-1e-9: bestv=((2-s0)/s1,(body[i],body[i2],dev[u.index(p)],dev[w.index(q)]))
    print(f"{name}: {n} device readings; above 2 for v > {bestv[0]:.6f} ; largest S at v=1: {top[0]:.6f} ; settings {bestv[1]}")
if __name__=="__main__":
    check(); print("directions below are counted FROM THE CONTACT (0 = 60 degrees, 60 = 120 degrees), except in the lines with n helpers")
    Zs=[(O,O,I),(O,O,K(-1))]; one=[helper(a,b) for a in G for b in G]; J=set()
    for a in G:
        for b in G: J|=joint(a,b)
    J=[tuple(K(*k) for k in t) for t in J]
    uniq=lambda L:[tuple(K(*k) for k in t) for t in {tuple((k.a,k.b) for k in t) for t in L}]
    best(uniq(Zs+one),G,"pointer, or one helper body            ")
    best(uniq(Zs+J),G,  "the same, answer and pointer together    ")
    best(uniq([turn(r,k) for r in Zs+J for k in G]),G,"the device may also be turned by 60 degrees")
    for n in (1,2,3,6):
        q=F(1,4)**n; print("n helpers",n,"body along 0 and 120: v >",F(2,3)/(1-q)," body along 60 and 120: v >",(2-q)/(3*(1-q)))
    print("body directions +-t about the contact, same pointer and H: v > tan(t/2)/(3 sqrt3/8):",{t:round(__import__('math').tan(__import__('math').radians(t/2))/(3*sqrt(3)/8),4) for t in (60,40,20,10,2)})
