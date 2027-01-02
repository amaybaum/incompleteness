import numpy as np, itertools, math
# K1
def tab(f): 
    P=np.zeros((2,2,2,2))
    for a in(0,1):
        for b in(0,1):
            for (x,y),p in f(a,b).items(): P[a,b,x,y]+=p
    return P
def SM(P):
    s=[1,-1]; E=[[sum(P[a,b,x,y]*s[x]*s[y] for x in(0,1) for y in(0,1)) for b in(0,1)] for a in(0,1)]
    Smax=max(abs(sum(E[a][b]*(-1 if (a,b)==t else 1) for a in(0,1) for b in(0,1))) for t in itertools.product((0,1),repeat=2))
    m=max([abs(sum(P[a,b,x,y]*s[x] for x in(0,1) for y in(0,1))) for a in(0,1) for b in(0,1)]+[abs(sum(P[a,b,x,y]*s[y] for x in(0,1) for y in(0,1))) for a in(0,1) for b in(0,1)])
    return Smax,m
V=[tab(lambda a,b,k=k:{((k[0]*a)^k[1],(k[2]*b)^k[3]):1}) for k in itertools.product((0,1),repeat=4)]
V+=[tab(lambda a,b,k=k:{(x,x^(a*b)^(k[0]*a)^(k[1]*b)^k[2]):.5 for x in(0,1)}) for k in itertools.product((0,1),repeat=3)]
print("K1 corners",len(V),"max S+2|mean| =",max(SM(P)[0]+2*SM(P)[1] for P in V),"; signalling control:",sum(np.array(SM(tab(lambda a,b:{(0,a*b):1})))*[1,2]))
# K2
def post(phi,a,c,o): # o=+1/-1
    t=phi-a; C=o*c; d=1+C*math.cos(t)
    return a+math.atan2(math.sqrt(1-c*c)*math.sin(t),math.cos(t)+C), d/2
def M(a,c,o):
    n=np.array([[math.cos(a),math.sin(a)],[math.sin(a),-math.cos(a)]]); I=np.eye(2)
    return math.sqrt((1+o*c)/2)*(I+n)/2+math.sqrt((1-o*c)/2)*(I-n)/2
rng=np.random.default_rng(4); dm=0;ctl=0
for t in range(300):
    phi0=rng.uniform(0,2*math.pi); L=[(rng.uniform(0,2*math.pi),rng.uniform(0,.999)) for _ in range(4)]
    for os in itertools.product((1,-1),repeat=4):
        v=np.array([math.cos(phi0/2),math.sin(phi0/2)]); f=phi0;p=1;g=phi0;q=1
        for (a,c),o in zip(L,os):
            v=M(a,c,o)@v; f,r=post(f,a,c,o);p*=r
            r2=post(g,a,c,o)[1];g=post(g,a,c/2,o)[0];q*=r2
        dm=max(dm,abs(p-v@v));ctl=max(ctl,abs(q-v@v))
mono=min(np.diff(np.unwrap([post(x,0.3,c,o)[0] for x in np.linspace(0,2*math.pi,4001)])).min() for c in(.1,.5,.9,.99) for o in(1,-1))
print("K2 largest difference %.1e ; control %.3f ; smallest step of map %.1e (>0)"%(dm,ctl,mono))
# K3
U=[((0,0),math.pi/4),((1,0),3*math.pi/4),((1,1),5*math.pi/4),((0,1),7*math.pi/4)] # u0: sign cos, u1: sign sin
best=0;G=[(a*math.pi/8,c) for a in range(8) for c in(.3,.6,.9,.999999)]
for l1 in G:
    tot=0
    for o1 in(1,-1):
        bb=0
        for l2 in G:
            s=0
            for o2 in(1,-1):
                w=[]
                for u,ph in U:
                    f,p=post(ph,*l1,o1);_,p2=post(f,*l2,o2);w.append(p*p2/4)
                s+=sum(max(sum(x for x,(u,_) in zip(w,U) if u[k]==0),sum(x for x,(u,_) in zip(w,U) if u[k]==1)) for k in(0,1))/2
            bb=max(bb,s)
        tot+=bb
    best=max(best,tot)
print("K3 late %.4f ; best early %.6f"%(.5+.5/math.sqrt(2),best))
# K4: start X-definite (phi=pi/2 w.r.t. Z at 0), looks Z strength c twice
c=.6;v=math.sqrt(1-c*c)
for os in((1,1),(1,-1)):
    f=math.pi/2;p=1
    for o in os: f,r=post(f,0,c,o);p*=r
    print("K4 outcomes",os,"X still right: circle/quantum %.4f, independent kicks %.4f"%((1+math.sin(f))/2,(1+v*v)/2))
print("   average over outcomes: %.4f vs %.4f"%(sum(np.prod([1])*post(post(math.pi/2,0,c,a)[0],0,c,b)[1]*.5*(1+math.sin(post(post(math.pi/2,0,c,a)[0],0,c,b)[0]))/2 for a in(1,-1) for b in(1,-1)),(1+v*v)/2))
