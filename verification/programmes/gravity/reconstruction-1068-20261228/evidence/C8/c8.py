import numpy as np, itertools
def idx(ds,q):
    r=0
    for d in ds:r=r*q+d
    return r
def T1(q,w,kaps,ctrl=False):
    # cells: h at n reads p_n..p_{n+w-1}, y_n..; image at 0 reads y_{-1..w}, p_0..p_{w-1}
    D=q**(2*w);out=[]
    acc=[np.zeros((D,D)) for _ in range(-w+1,w)];gr=[np.zeros((D,D)) for _ in range(-w+1,w)]
    for j,n in enumerate(range(-w+1,w)):
        P=sorted(set(range(0,w))|set(range(n,n+w)));Y=sorted(set(range(-1,w+1))|set(range(n,n+w)))
        g=np.indices((q,)*(len(P)+len(Y))).reshape(len(P)+len(Y),-1);p=dict(zip(P,g));y=dict(zip(Y,g[len(P):]))
        a=idx([p[n+i] for i in range(w)]+[y[n+i] for i in range(w)],q)
        x=[(p[i] if ctrl else ((y[i-1]+y[i+1]+1)//3-p[i])%q) for i in range(w)]
        b=idx([y[i] for i in range(w)]+x,q);b0=idx([p[i] for i in range(w)]+[y[i] for i in range(w)],q);N=g.shape[1]
        acc[j]+=np.bincount(a*D+b,minlength=D*D).reshape(D,D)/N;gr[j]+=np.bincount(a*D+b0,minlength=D*D).reshape(D,D)/N
    C=np.full((D,D),1/D**2)
    for k in kaps:
        T=sum((A-C)*np.exp(-1j*k*n) for A,n in zip(acc,range(-w+1,w)));G=sum((A-C)*np.exp(-1j*k*n) for A,n in zip(gr,range(-w+1,w)))
        l,V=np.linalg.eigh((G+G.conj().T)/2);m=l>1e-9*l[-1];B=V[:,m]/np.sqrt(l[m]);t=B.conj().T@T@B
        M=24 if D>300 else 48
        rad=max(np.linalg.eigvalsh((np.exp(1j*h)*t+np.exp(-1j*h)*t.conj().T)/2)[-1] for h in np.arange(M)*2*np.pi/M)
        out.append((round(k,3),int(m.sum()),'radius>=',round(rad,6),'<=',round(rad/np.cos(np.pi/M),6),'norm',round(np.linalg.norm(t,2),6),'spec.radius',round(max(abs(np.linalg.eigvals(t))),6)))
    print('T1',q,w,'control' if ctrl else '',*out,sep='\n   ',flush=True)
for q in(4,5,6,8):T1(q,1,[0.])
T1(4,2,[0.,np.pi,1.]);T1(5,2,[0.,np.pi,1.])
q=5;y,p=np.indices((q,q));print('swap law: overlap of y with itself after a tick',np.sum((y-2)*(p-2)))
# T2
r=np.random.default_rng(3);eta=np.diag([1.,1,-1])
def cr(a,b):c=np.cross(a,b);return np.array([c[0],c[1],-c[2]])
d=lambda a,b:a@eta@b
def pt():
    x=r.normal(size=2);return np.array([x[0],x[1],np.sqrt(1+x@x)])
def rot(p,t):K=np.array([cr(p,e) for e in np.eye(3)]).T;return np.eye(3)+np.sin(t)*K+(1-np.cos(t))*K@K
tan=lambda w,p:w+d(w,p)*p
al,be=.6,.35;best=None
for sg in(1,-1):
    e=0;ax=0
    for _ in range(50):
        p1,p2,w=pt(),pt(),r.normal(size=3)
        P=np.sin(al)*np.cos(be)*p1+np.cos(al)*np.sin(be)*p2+sg*np.sin(al)*np.sin(be)*cr(p1,p2)
        ax=max(ax,abs(rot(p1,2*al)@rot(p2,2*be)@P-P).max()/abs(P).max())
        a=-np.sin(al)*np.cos(al)*tan(w,p1)-sg*np.sin(al)**2*cr(p1,tan(w,p1))
        for s in(1,-1):pass
        b=np.sin(be)*np.cos(be)*tan(w,p2)-sg*np.sin(be)**2*cr(p2,tan(w,p2))
        res=[d(a,cr(P,p1))+z*d(b,cr(P,p2)) for z in(1,-1)];e=np.maximum(e,np.abs(res)/abs(P).max()/(abs(p1).max()*abs(p2).max()*abs(w).max()))
    print('T2 sign',sg,'axis error',ax,'invariance error with b sign +/-',e)
def curl(w,x,h=1e-4): # one-form p x w_t in coordinates (x1,x2) on H2
    def f(x):
        p=np.array([x[0],x[1],np.sqrt(1+x@x)]);v=cr(p,tan(w,p));return np.array([d(v,np.array([1,0,x[0]/p[2]])),d(v,np.array([0,1,x[1]/p[2]]))])
    e=np.eye(2)*h;return ((f(x+e[0])-f(x-e[0]))[1]-(f(x+e[1])-f(x-e[1]))[0])/2/h*np.sqrt(1+x@x)
for _ in range(3):
    w=r.normal(size=3);x=r.normal(size=2);p=np.array([x[0],x[1],np.sqrt(1+x@x)]);print('curl/(p.w)',curl(w,x)/d(p,w))
# T3
qi=-1j*np.array([[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]]);I=np.eye(2)
def ex(k,u):return np.cos(k)*I+np.sin(k)*u
K=r.uniform(-3,3,(20,3))
for h in(1,-1):
    u=[qi[0],qi[1],h*qi[2]];ok=[]
    for e in itertools.product((1,-1),repeat=3):
      for b in(1,-1):
        def U(k):
            c,s=np.cos(k),np.sin(k);return c.prod()*I+sum(s[i]*c.prod()/c[i]*u[i]+c[i]*s.prod()/s[i]*e[i]*u[i] for i in range(3))+b*s.prod()*I
        if max(abs(U(k)@U(k).conj().T-I).max() for k in K)<1e-9:
            o=[''.join(map(str,p)) for p in itertools.permutations(range(3)) if max(abs(U(k)-ex(k[p[0]],u[p[0]])@ex(k[p[1]],u[p[1]])@ex(k[p[2]],u[p[2]])).max() for k in K)<1e-9];ok.append((e,b,o))
    print('T3 handed',h,len(ok),ok)
U=ex(K[0].sum(),qi[0])@qi[1];print('flat: trace',abs(np.trace(U)),'U^2+1',abs(U@U+I).max())
