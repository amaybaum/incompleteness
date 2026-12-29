import numpy as np, itertools
from c1lib import *
g=np.random.default_rng(7);N=28
def den(a):
    x=np.zeros((N,)*3,int)
    for p,v in a.items(): x[tuple((np.array(p)+16)%N)]+=v
    return x
def st(x,y): return (sum(np.roll(x,s,i) for i in range(3) for s in(1,-1))+1)//3-y,x
h,ha,hb=load('h0_1'); I=np.indices((N,)*3)
for nm,(a,b),(d,T) in(('diag',diag,((-2,-2,-2),10)),('h0_1',(ha,hb),((1,0,0),5))):
  for p in(1.0,0.1,0.01,0.003):
    life=[];ov=np.zeros(4);R=40
    for r in range(R):
        def ns():
            u=g.integers(-1,2,(N,)*3) if p==1.0 else (g.random((N,)*3)<p)*g.choice([-1,1],(N,)*3)
            return u
        n0,n1=ns(),ns(); x,y=n0+den(a),n1+den(b);X,Y=n0,n1;f,fb=den(a),den(b);l=None
        for t in range(1,31):
            x,y=st(x,y);X,Y=st(X,Y);f,fb=st(f,fb)
            if l is None and ((x-X)*(f!=0)!=f).any(): l=t
            if t in(5,10,20,30): ov[(5,10,20,30).index(t)]+=((x-X)*f).sum()/(f*f).sum()
        life.append(l or 31)
    print(nm,"share of cells +-1:",("2/3" if p==1 else p),"first tick at which the added part isn't the free mover: median",np.median(life),"max",max(life),"unharmed 30 ticks",sum(l==31 for l in life),"of",R,"| overlap of added part with free mover at 5,10,20,30:",np.round(ov/R,2))
# reflection by one flipping cell, checked with the dictionary program
a0,b0=diag;done=0
for ph in range(10):
    if ph: a0,b0=step(a0,b0)
    for off in itertools.product(range(5,9),repeat=3):
        if (sum(off)+sum(next(iter(a0)))+1)%2!=1 and 0: continue
        for tar in(({(0,0,0):1},{}),({(0,0,0):-1},{}),({},{(0,0,0):1}),({},{(0,0,0):-1})):
            a={**mv(a0,off),**tar[0]};b={**mv(b0,off),**tar[1]};x,y=a,b;u,v=tar
            for t in range(60):
                x,y=step(x,y);u,v=step(u,v)
                if len(x)>40: break
            if len(x)>40 or len(x)<2: continue
            r={p:q for p,q in x.items() if u.get(p)!=q}
            if min(sum(p) for p in r)>9 and all(x.get(p)==q for p,q in u.items()) and done<3:
                done+=1; print("REFLECTED by one flipping cell: mover phase",ph,"offset",off,"target slices",tar,"after 60 ticks:",sorted(x.items()),"| before:",sorted(y.items()))
print("reflections shown",done)
