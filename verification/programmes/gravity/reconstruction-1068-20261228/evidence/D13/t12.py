import numpy as np
rng=np.random.default_rng(0)
nb=lambda y:sum(np.roll(y,s,a) for a in range(y.ndim) for s in(1,-1))
def F(c,G): p,y=c; return y,G(nb(y))-p
clip=lambda B,sg:(lambda s:sg*np.clip(s,-B,B))
def Ecl(c,K):
    p,y=c; A=nb(y); C=np.roll(nb(p),-1,0); return np.maximum(abs(A-C),abs(A+C)+K).sum()
for d,N in((1,(12,)),(2,(6,6))):
  for sg in(1,-1):
    bad=0;vals=set()
    for t in range(3000):
        B=int(rng.integers(1,6)); c=(rng.integers(-9,10,N),rng.integers(-9,10,N)); e0=Ecl(c,-2*B*sg); vals.add(int(e0))
        for _ in range(5):
            c=F(c,clip(B,sg)); 
            if Ecl(c,-2*B*sg)!=e0: bad+=1;break
    print("clip d",d,"sign",sg,"violations",bad,"/3000, distinct values",len(vals))
P,Q=1.3,.6
def Gs(A): return -np.log((P*np.exp(A/2)+Q*np.exp(-A/2))/(Q*np.exp(A/2)+P*np.exp(-A/2)))
c=(rng.normal(size=12),rng.normal(size=12)); 
def Es(c): A=nb(c[1]);C=np.roll(nb(c[0]),-1);return np.log(Q*np.cosh((A-C)/2)+P*np.cosh((A+C)/2)).sum()
e=[Es(c)]
for _ in range(200): c=F(c,Gs); e.append(Es(c))
print("sinh-Gordon form, drift in 200 ticks",max(e)-min(e),"value",e[0])
def Ed(c,a):
    p,y=c;d=y.ndim;sgn=(-1)**(np.indices(y.shape).sum(0)); return (sgn*(y*nb(p)-d*a*(y-p))).sum()
for d,N in((1,(8,)),(2,(4,6)),(3,(4,4,4))):
  for off in(0,1):
    bad=0;hit=0;vals=set()
    for t in range(1500):
        a=int(rng.integers(-2,3)); g=int(rng.choice([1,-1,2])); s0=d*a+off
        G=lambda s:a+g*(s==s0)
        c=(rng.integers(-2,3,N),rng.integers(-2,3,N)); e0=Ed(c,a);vals.add(int(e0)); ok=True
        for _ in range(4):
            hit+=int((nb(c[1])==s0).sum()); c=F(c,G); ok&=(Ed(c,a)==e0)
        bad+=not ok
    print("defect law d",d,"place shifted by",off,"violations",bad,"/1500, defect used",hit,"distinct values",len(vals))
