# own check: vertex of the mirror quartet from the law itself (d=2), then the three-fold identity of KB's Theorem 3'
from fractions import Fraction as F
import cmath,math,random
random.seed(1)
C=lambda q:sum(map(math.cos,q))/len(q)
def V(q,k):          # B's vertex formula for wave k
    o=[i for i in range(4) if i!=k]; add=lambda a,b:tuple(x+y for x,y in zip(a,b))
    r=C(q[k])
    for i in o:
        j,l=[m for m in o if m!=i]; r-=C(q[i])*C(add(q[j],q[l]))
    return r+2*C(q[o[0]])*C(q[o[1]])*C(q[o[2]])
def direct(q,k):     # coefficient of the product of the other three amplitudes in arg(sum e^{ix}), nilpotent algebra
    # x_m = sum_i a_i e^{i q_i.r_m}; a_i^2=0; polynomials as dict bitmask->complex
    def mul(p,s):
        r={}
        for a,x in p.items():
            for b,y in s.items():
                if a&b==0: r[a|b]=r.get(a|b,0)+x*y
        return r
    def add(p,s,c=1):
        r=dict(p)
        for a,x in s.items(): r[a]=r.get(a,0)+c*x
        return r
    d=len(q[0]); o=[i for i in range(4) if i!=k]
    ex={0:0};
    for ax in range(d):
        for sg in(1,-1):
            x={1<<i:cmath.exp(1j*sg*q[i][ax]) for i in o}; e={0:1};t={0:1}
            for n in(1,2,3):
                t=mul(t,x); t={a:v*1j/n for a,v in t.items()}; e=add(e,t)
            ex=add(ex,e)
    u={a:v/(2*d) for a,v in ex.items()}; u[0]=0; u2=mul(u,u);u3=mul(u2,u)
    L=add(add(u,u2,-.5),u3,1/3); m=sum(1<<i for i in o); return (L.get(m,0)/1j)   # log = i*arg + log|.|, odd order part
for d in(2,3):
    for _ in range(3):
        b=random.uniform(-2,2);a=[random.uniform(-2,2) for _ in range(d-1)];c=[random.uniform(-2,2) for _ in range(d-1)]
        q=[(*a,b),(*c,-b),tuple(-x for x in a)+(b,),tuple(-x for x in c)+(-b,)]
        r=[direct(q,k)/V(q,k) for k in range(4)]; print(d,'ratio direct/formula',[f'{x:.6f}' for x in r], 'sum q',max(abs(sum(p[i] for p in q)) for i in range(d)))
        print('   energy',abs(sum((1 if k<2 else -1)*math.sin(math.acos(C(q[k])))*V(q,k) for k in range(4))),'momentum',sum(math.sin(q[k][-1])*V(q,k) for k in range(4)))
f=lambda X,Y,m:m*(X*Y+1)+X-3*Y
for d in(2,3,4):
    m=d-1;h=1e-2;b=h
    def v1(X,Y): 
        a=math.sqrt(X)*h;c=math.sqrt(Y)*h; z=[0]*(d-2); q=[(a,*z,b),(c,*z,-b),(-a,*z,b),(-c,*z,-b)]; return V(q,0)/h**4
    print(d,'V1/f',[round(v1(X,Y)/f(X,Y,m),5) for X,Y in((.5,2.),(3.,.2),(1.7,.9))],'identity gap',[f(X,Y,m)*f(Y,Z,m)*f(Z,X,m)-f(Y,X,m)*f(Z,Y,m)*f(X,Z,m) for X,Y,Z in((F(1),F(2),F(0)),(F(1),F(3),F(0)))])
