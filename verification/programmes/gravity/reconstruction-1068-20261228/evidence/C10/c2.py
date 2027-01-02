import sys,numpy as np
from fractions import Fraction as F
src=open('../D15/s.py').read().split("r=np.random")[0]
exec(src)
e=lambda f,*sh:np.roll(f,[-c for c in sh],(0,1,2))
E=[(1,0,0),(0,1,0),(0,0,1)];add=lambda p,q,s=1:tuple(a+s*b for a,b in zip(p,q))
nb=lambda f:sum(e(f,*u)+e(f,*[-c for c in u]) for u in E)
A=lambda f,a,b:a*nb(f)+b*f
rho=lambda z,x,y:x*x-z*y     # z later, y earlier
flow=lambda z,x,a:np.array([a*(z*e(x,*u)-e(z,*u)*x) for u in E])
def stress(x,a):
    o=[]
    for i,j in pairs:
        o.append(a*a*(x*x-e(x,*E[i])*e(x,*[-c for c in E[i]])) if i==j else a*a*(e(x,*E[i])*e(x,*E[j])-x*e(x,*add(E[i],E[j]))))
    return np.array(o)
eflag=lambda j:tuple(int(c==j) for c in range(3))
div=lambda P:sum(D(P[j],eflag(j),j)[0] for j in range(3))
r=np.random.default_rng(5);L=4;S=(L,)*3
rnd=lambda sh,m:np.vectorize(lambda v:F(int(v)),otypes=[object])(r.integers(-m,m+1,sh))
def frac_inc(h):
    o=np.array([0*c for c in h],dtype=object)
    for n,(i,j) in enumerate(pairs):
        for k in range(3):
            for l in range(3):
                if eps[i,k,l]:
                    for m in range(3):
                        for q in range(3):
                            if eps[j,m,q]:
                                f,fl=D(h[ix[l,q]],flag(l,q),k);f,fl=D(f,fl,m);o[n]=o[n]+int(eps[i,k,l]*eps[j,m,q])*f
    return o
for name,kinds in(("OI unrounded",[(F(1,3),F(0))]),("two kinds",[(F(1,3),F(0)),(F(1,5),F(1,7))]),("rounded control",None)):
    ks=kinds or [(F(1,3),F(0))]
    step=(lambda x,y,a,b:A(x,a,b)-y) if kinds else (lambda x,y,a,b:np.vectorize(lambda v:F((int(v)+1)//3),otypes=[object])(nb(x))-y)
    X=[(rnd(S,9),rnd(S,9)) for _ in ks] # (x_{t}, x_{t+1})
    h=rnd((6,)+S,5);p=rnd((6,)+S,5);h0,p0,X0=h.copy(),p.copy(),X
    def tot(X):
        R=0;P=0
        for (x,z),(a,b) in zip(X,ks):
            y=step(x,z,a,b);R=R+rho(z,x,y);P=P+flow(z,x,a)
        return R,P
    R,P=tot(X);c0,v0=s(h)-2*R,V(p)-P;okid=okc=okerr=True;mx=0
    for t in range(6):
        Y=[(z,step(z,x,a,b)) for (x,z),(a,b) in zip(X,ks)]
        T=sum(stress(z,a) for (_,z),(a,b) in zip(X,ks));R1,P1=tot(Y)
        h=h+K(p);p=p-frac_inc(h/6)+T
        d1=R1-R-div(P);d2=P1-P-V(T);okid&=bool((d1==0).all() and (d2==0).all())
        if not kinds:
            x,z=X[0];w=Y[0][1];y=step(x,z,0,0);et=z+y-A(x,F(1,3),0);e1=w+x-A(z,F(1,3),0);okerr&=bool((d1==z*et-x*e1).all())
        X,R,P=Y,R1,P1;okc&=bool((s(h)-2*R==c0+2*(t+1)*div(v0)).all() and (V(p)-P==v0).all());mx=max(mx,float(abs(d1).max()))
    print(name,"local identities",okid,"constraints kept",okc,"max err %.2f"%mx,"" if kinds else "error formula exact %s"%okerr,end=" ")
    for t in range(6):
        T=sum(stress(x,a) for (x,_),(a,b) in zip(X,ks)) ;p=p+frac_inc(h/6)-T;h=h-K(p);X=[(step(x,z,a,b),x) for (x,z),(a,b) in zip(X,ks)]
    print("undone",(h==h0).all() and (p==p0).all() and all((u==v).all() for m,n in zip(X,X0) for u,v in zip(m,n)))
psi=rnd(S,20);rh=nb(psi)-6*psi;f=np.array([rh*e(psi,*u)-e(rh,*u)*psi for u in E]);print("field side exact",(f==V(stress(psi,1))).all())
# B
n=256;xx,yy=np.meshgrid(np.arange(n)-n/2.,np.arange(n)-n/2.,indexing='ij');g=1e-3
for l in(8,16,32):
    k=2*np.pi/l;w=np.arccos((2+np.cos(k))/3);v=np.sin(k)/3/np.sin(w)
    for ax in(0,1):
        psi=np.sin(2*np.pi*(xx,yy)[ax]/n)
        G=lambda t:np.exp(-((xx-v*t)**2+yy**2)/2/24**2)*np.cos(k*xx-w*t)
        y,x=G(-1),G(0);nn=lambda f:sum(np.roll(f,c,q) for c in(1,-1) for q in(0,1))+2*f
        fm=fs=0
        PP=lambda z,x:(z*np.roll(x,-1,ax)-np.roll(z,-1,ax)*x).sum()/3
        q0=PP(x,y)
        for t in range(60):
            fs+=g/3*(x*x*(np.roll(psi,-1,ax)-np.roll(psi,1,ax))/2).sum()
            z=nn(x)/3-y-g*psi*x;y,x=x,z
        print("length",l,"slope along","xy"[ax],"ratio %.4f"%((PP(x,y)-q0)/fs),"cos k_i %.4f"%(np.cos(k) if ax==0 else 1))
