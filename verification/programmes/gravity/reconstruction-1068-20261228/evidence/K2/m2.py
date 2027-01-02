"""Free waves of OI's unrounded rule (d=2: c^2 from factor 1/2; and d=3 factor 1/3) as exact source. Exact fractions, finite lump, no wrap.
rho_n=x^2+xb^2-1/2[x M xb+xb M x]; flow on link (n,n+e_i): J=-(g/2)[d(n)x(n+e)-x(n)d(n+e)], d=x'-xb. Predict: total, total flow kept; angular sum Sum(r_a J_b - r_b J_a): test.
Control: rounded rule must fail."""
from fractions import Fraction as F
import random,itertools
def run(d,ticks,rounded,seed):
    rn=random.Random(seed);g=F(1,d);es=[tuple(int(i==a) for i in range(d)) for a in range(d)]
    add=lambda n,e,s=1:tuple(u+s*v for u,v in zip(n,e))
    x={n:F(rn.randint(-9,9)) for n in itertools.product(range(2),repeat=d)};xb={n:F(rn.randint(-9,9)) for n in itertools.product(range(2),repeat=d)}
    G=lambda f,n:f.get(n,0)
    def M(f):
        o={}
        for n,v in f.items():
            for e in es:
                for s in(1,-1):m=add(n,e,s);o[m]=o.get(m,0)+g*v
        return o
    out=[]
    for t in range(ticks):
        mx=M(x);mb=M(xb);ks=set(x)|set(xb)|set(mx)
        xn={n:(F((G(mx,n)+F(1,2)).__floor__()) if rounded else G(mx,n))-G(xb,n) for n in ks}
        rho={n:G(x,n)**2+G(xb,n)**2-(G(x,n)*G(mb,n)+G(xb,n)*G(mx,n))/2 for n in ks|set(mb)}
        tot=sum(rho.values());cen=[sum(n[a]*v for n,v in rho.items()) for a in range(d)]
        dd={n:G(xn,n)-G(xb,n) for n in ks};J=[0]*d;A=0
        for n in ks|{add(n,e,-1) for n in ks for e in es}:
            for a in range(d):
                m=add(n,es[a]);j=-(g/2)*(G(dd,n)*G(x,m)-G(x,n)*G(dd,m));J[a]+=j
                if a==1:A+=n[0]*j
                if a==0:A-=n[1]*j
        out.append((tot,cen,J,A));xb,x=x,xn
    return out
for d,t in((2,7),(3,4)):
    for rd in(False,True):
        o=run(d,t,rd,3);print("d",d,"rounded",rd,"energy kept",len({q[0] for q in o})==1,"centre step=flow",all([v-u for u,v in zip(o[i][1],o[i+1][1])]==o[i][2] for i in range(t-1)),"flow kept",len({tuple(q[2]) for q in o})==1,"angular",[str(round(float(q[3]),4)) for q in o])
