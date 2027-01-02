import numpy as np
pairs=[(0,0),(1,1),(2,2),(0,1),(1,2),(0,2)];ix={}
for n,(i,j) in enumerate(pairs):ix[i,j]=ix[j,i]=n
eps=np.zeros((3,3,3),int)
for a,b,c in((0,1,2),(1,2,0),(2,0,1)):eps[a,b,c]=1;eps[a,c,b]=-1
# a field carries half-shift flags; difference toggles the flag: from corner(0): f(x+1)-f(x); from middle(1): f(x)-f(x-1)
def D(f,fl,a):
    g=list(fl)
    if fl[a]==0:r=np.roll(f,-1,a)-f;g[a]=1
    else:r=f-np.roll(f,1,a);g[a]=0
    return r,tuple(g)
flag=lambda i,j:tuple(((a==i)+(a==j))%2 for a in range(3))
def inc(h):
    o=np.zeros_like(h)
    for n,(i,j) in enumerate(pairs):
        for k in range(3):
            for l in range(3):
                if eps[i,k,l]:
                    for m in range(3):
                        for q in range(3):
                            if eps[j,m,q]:
                                f,fl=D(h[ix[l,q]],flag(l,q),k);f,fl=D(f,fl,m);assert fl==flag(i,j);o[n]+=eps[i,k,l]*eps[j,m,q]*f
    return o
tr=lambda h:h[0]+h[1]+h[2]
def K(p):
    o=2*p;o[:3]-=tr(p);return o
def V(p):return np.array([sum(D(p[ix[i,j]],flag(i,j),i)[0] for i in range(3)) for j in range(3)])
def lap(f):return sum(np.roll(f,1,a)+np.roll(f,-1,a)-2*f for a in range(3))
def s(h):
    o=-lap(tr(h))
    for i in range(3):
        for j in range(3):
            f,fl=D(h[ix[i,j]],flag(i,j),i);f,fl=D(f,fl,j);o=o+f
    return o
rd=lambda h:(h+3)//6
def tick(h,p,mode):
    h=h+K(p)
    if mode=="L":p=p-inc(h/6)
    if mode=="R":p=p-inc(rd(h))
    if mode=="X":p=p-rd(inc(h))
    return h,p
def undo(h,p):
    p=p+inc(rd(h));return h-K(p),p
r=np.random.default_rng(2);L=8;S=(L,)*3
# (b) symbols by acting on plane waves
for t in range(5):
    n=r.integers(0,L,3);k=2*np.pi*n/L
    g=np.meshgrid(*[np.arange(L)]*3,indexing='ij');ph=np.exp(1j*sum(a*b for a,b in zip(k,g)));M=np.zeros((12,12),complex)
    for c in range(12):
        z=np.zeros((12,)+S,complex);z[c]=ph;a,b=tick(z[:6],z[6:],"L");M[:,c]=np.concatenate([(a*ph.conj()).mean((1,2,3)),(b*ph.conj()).mean((1,2,3))])
    # characteristic polynomial against (x^2-2cos w x+1)^2 (x-1)^8
    co=np.cos(k).sum()*2/3;P=np.array([1.])
    for q in[[1,-co,1]]*2+[[1,-1]]*8:P=np.convolve(P,q)
    x=2*np.exp(1j*np.linspace(0,6,25));print("k",n,"2cos w %.3f"%co,"max rel. diff of char. polynomial",max(abs(np.linalg.det(q*np.eye(12)-M)/np.polyval(P,q)-1) for q in x))
# (a),(d)
for start in("allowed","free"):
    if start=="allowed":
        u=r.integers(-5,6,(3,)+S);h=np.zeros((6,)+S,np.int64)
        for n,(i,j) in enumerate(pairs):h[n]=D(u[j],tuple(int(a==j) for a in range(3)),i)[0]+D(u[i],tuple(int(a==i) for a in range(3)),j)[0]
        p=inc(r.integers(-5,6,(6,)+S))
    else:h=r.integers(-9,10,(6,)+S);p=r.integers(-9,10,(6,)+S)
    for mode in("R","X"):
        a,b=h.copy(),p.copy();v0,s0=V(b),s(a);ok=True;acc=s0.copy()
        for t in range(30):
            vb=V(b);a,b=tick(a,b,mode);ok&=(V(b)==v0).all()
            div=sum(D(vb[j],tuple(int(c==j) for c in range(3)),j)[0] for j in range(3));acc=acc+2*div;ok&=(s(a)==acc).all()
        print(start,mode,"constraints exact",bool(ok),"start |V|,|s|",abs(v0).max(),abs(s0).max(),"end",abs(V(b)).max(),abs(s(a)).max(),end=" ")
        if mode=="R":
            for t in range(30):a,b=undo(a,b)
            print("undone",(a==h).all() and (b==p).all(),end="")
        print()
# (c) TT wave along x: h_yy=-h_zz
L=16;S=(L,)*3;x=np.arange(L)[:,None,None]*np.ones(S);k=2*np.pi/16;w=np.arccos((2+np.cos(k))/3)
f=lambda t:300*np.cos(k*x-w*t);h=np.zeros((6,)+S,np.int64);p=h.copy();h[1]=np.rint(f(0));h[2]=-h[1]
p[1]=np.rint((f(1)-f(0))/2);p[2]=-p[1] # h' - h = 2p : f(1)-f(0)
T=round(2*np.pi/w)
for t in range(T):h,p=tick(h,p,"R")
c=2*(h[1]*np.exp(-1j*(k*x-w*T))).mean()/300;print("TT wave rounded: period",T,"complex amplitude after it",c,"V,s",abs(V(p)).max(),abs(s(h)).max())
