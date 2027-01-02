# C10: own exact check of the balance equations and the coupled tensor rule; own staggered bookkeeping
import numpy as np,itertools
from fractions import Fraction as Fr
r=np.random.default_rng(77);S=(3,4,5)
sh=lambda f,v:np.roll(f,tuple(-c for c in v),(0,1,2));u=np.eye(3,dtype=int)
def D(f,pl,i): # pl = set of half directions, place stored at its lower corner
    g=(f-sh(f,-u[i])) if i in pl else (sh(f,u[i])-f)
    return g,pl^{i}
rnd=lambda m:np.vectorize(lambda v:Fr(int(v)),otypes=[object])(r.integers(-m,m+1,S))
nb=lambda f:sum(sh(f,u[i])+sh(f,-u[i]) for i in range(3))
pl=lambda i,j:frozenset() if i==j else frozenset((i,j))
eps=lambda i,j,k:(i-j)*(j-k)*(k-i)//2
def inc(h):
    o={}
    for i in range(3):
        for j in range(i,3):
            t=0
            for k,l,m,n in itertools.product(range(3),repeat=4):
                c=eps(i,k,l)*eps(j,m,n)
                if c:
                    f,p=D(h[l,n],pl(l,n),k);f,p=D(f,p,m);assert p==pl(i,j);t=t+c*f
            o[i,j]=o[j,i]=t
    return o
def V(p,j=None):
    o=[]
    for j in range(3):
        t=0
        for i in range(3):f,q=D(p[i,j],pl(i,j),i);assert q=={j};t=t+f
        o.append(t)
    return o
div=lambda P:sum(D(P[i],frozenset([i]),i)[0] for i in range(3))
def lap(f):return nb(f)-6*f
s=lambda h:div(V(h))-lap(h[0,0]+h[1,1]+h[2,2])
def src(x0,x1,step,a):
    xm=step(x0,x1);  # earlier state from (x0 now, x1 later)
    return x0*x0-x1*xm,[a*(x1*sh(x0,u[i])-sh(x1,u[i])*x0) for i in range(3)]
def T(x,a,bad=0):
    t={}
    for i in range(3):
        t[i,i]=a*a*(x*x-sh(x,u[i])*sh(x,-u[i]))
        for j in range(i+1,3):t[i,j]=t[j,i]=a*a*(sh(x,u[i])*sh(x,u[j])-x*sh(x,u[i]+u[j]))
    if bad:t={k:sh(v,u[0]) if k in((0,1),(1,0)) else v for k,v in t.items()}
    return t
def run(nm,a,b,rounded=0,bad=0):
    step=(lambda x,y:np.vectorize(lambda v:Fr((int(v)+1)//3),otypes=[object])(nb(x))-y) if rounded else (lambda x,y:a*nb(x)+b*x-y)
    x0,x1=rnd(7),rnd(7);R,P=src(x0,x1,step,a)
    h={};p={}
    for i in range(3):
        for j in range(i,3):h[i,j]=h[j,i]=rnd(5);p[i,j]=p[j,i]=rnd(5)
    w=V(p);v0=[w[i]-P[i] for i in range(3)];c=s(h)-2*R;ok=[1,1,1,1]
    for t in range(4):
        x2=step(x1,x0);t1=T(x1,a,bad);R1,P1=src(x1,x2,step,a)
        ok[0]&=bool((R1-R==div(P)).all());w=V(t1);ok[1]&=all((P1[i]-P[i]==w[i]).all() for i in range(3))
        tr=p[0,0]+p[1,1]+p[2,2]
        h={k:h[k]+2*p[k]-(tr if k[0]==k[1] else 0) for k in h};q=inc({k:h[k]/6 for k in h});p={k:p[k]-q[k]+t1[k] for k in p}
        x0,x1,R,P=x1,x2,R1,P1;c=c+2*div(v0);w=V(p)
        ok[2]&=all((w[i]-P[i]==v0[i]).all() for i in range(3));ok[3]&=bool((s(h)-2*R==c).all())
    print(nm,"energy balance, flow balance, vector, scalar:",[bool(z) for z in ok])
run("OI unrounded",Fr(1,3),Fr(0));run("a=2/7,b=-3/5",Fr(2,7),Fr(-3,5));run("control rounded",Fr(1,3),Fr(0),1);run("control T_xy one place off",Fr(1,3),Fr(0),0,1)
# packets: action N conserves omega,k; source energy per action sin w, flow a sin k (from the local source). Change under general deflection
for l in(8,16,32,64):
    k1=2*np.pi/l*np.array([1,.3,.2]);k2=2*np.pi/l*np.array([-.2,.8,.5])
    w=lambda k:np.arccos(np.cos(k).sum()/3);v=lambda k:np.sin(k)/3/np.sin(w(k))
    q=np.cross(v(k1)-v(k2),[.3,-.5,.8]);q/=np.linalg.norm(q)
    print("wavelength",l,"energy misfit/|v.q| %.5f"%((np.cos(w(k1))-np.cos(w(k2)))*(v(k1)@q)/abs(v(k1)@q)),"flow misfit %.5f"%np.linalg.norm(q*(np.cos(k1)-np.cos(k2))))
