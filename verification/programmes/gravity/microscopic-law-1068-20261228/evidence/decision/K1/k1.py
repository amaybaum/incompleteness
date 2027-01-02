import numpy as np, itertools
rng=np.random.default_rng(5)
def nb(x):
    y=np.zeros_like(x)
    for i in range(x.ndim):
        a=[slice(None)]*x.ndim; b=a[:]; a[i]=slice(1,None); b[i]=slice(None,-1)
        y[tuple(a)]+=x[tuple(b)]; y[tuple(b)]+=x[tuple(a)]
    return y
def step(u,v,q): # b=u+v tau -> tau b = -v + (u+Dv) tau
    return (-v)%q,(u+nb(v))%q
def run(d,q,a,Tm,extra=0):
    L=2*(Tm+4+extra)+1; u=np.zeros((L,)*d,np.int32); v=u.copy(); c=L//2
    for (s,off,val) in a: (u if s==0 else v)[tuple(c+o for o in off)]=val%q
    r=[]
    for T in range(1,Tm+1):
        u,v=step(u,v,q); r.append(int(np.count_nonzero((u!=0)|(v!=0))))
    return r
def blk(N,b):
    o=[];m=0
    while b**m<=len(N):
        s=N[b**m-1:b**(m+1)-1]; o.append((b**m,min(s),b**m+int(np.argmin(s)))); m+=1
    return o
o=(0,0)
R=[(s,(i,j),int(rng.integers(0,30))) for s in(0,1) for i in(-1,0,1) for j in(-1,0,1)]
for q,b,Tm in [(3,3,242),(2,2,140),(4,2,140),(6,6,130),(9,3,100),(5,5,130)]:
    for nm,a in [('1',[(0,o,1)]),('1+t',[(0,o,1),(1,o,1)]),('rnd',R)]:
        N=run(2,q,a,Tm); print('A q',q,nm,blk(N,b),'at b^m-1,b^m,b^m+1',[tuple(N[b**m-2:b**m+1]) for m in range(1,9) if 1<b**m<Tm])
print('A box check',run(2,6,R,20)==run(2,6,R,20,20),'d3',blk(run(3,2,[(0,o+(0,),1)],20),2),blk(run(3,3,[(0,o+(0,),1)],20),3), run(3,3,[(0,o+(0,),1)],12)==run(3,3,[(0,o+(0,),1)],12,8))
print('A control d=1',max(run(1,3,[(1,(0,),1),(0,(-1,),-1)],100)))
# B
q=3
def tab(Tm,G):
    L=G; u=np.zeros((L,L),np.int32); v=u.copy(); u[0,0]=1; out={0:(u,v)}
    S=lambda x: sum(np.roll(x,s,i) for i in(0,1) for s in(1,-1))
    a,b=u,v
    for T in range(1,Tm+1):
        a,b=(-b)%q,(a+S(b))%q; out[T]=(a,b)
    a,b=u,v
    for T in range(1,Tm+1):
        a,b=(b+S(a))%q,(-a)%q; out[-T]=(a,b)   # tau^-1(u+v tau)=v+u(D-tau)
    return out
Tm=27; G=4*Tm+12; X=tab(2*Tm,G)
F={T:[np.fft.rfft2(((x[0]==i)&(x[1]==j)).astype(float)) for i in range(3) for j in range(3) if (i,j)!=(0,0)] for T,x in X.items()}
idx=[(i,j) for i in range(3) for j in range(3) if (i,j)!=(0,0)]
cnt={T:int(np.count_nonzero(x[0]|x[1])) for T,x in X.items()}
def M(T,s):
    A,B=F[T],F[T+s]; best=None
    for c in (1,2):
        can=np.zeros((G,G//2+1),complex)
        ov=np.conj(sum(B))*sum(A)
        for k,(i,j) in enumerate(idx):
            t=((-c*i)%3,(-c*j)%3)  # partner w: w + c*(i,j)=0
            can+=np.conj(B[k])*A[idx.index(t)]
        z=np.rint(np.fft.irfft2(ov+can,s=(G,G))) # N = |A|+|B|-overlap-cancel
        n=cnt[T]+cnt[T+s]-z; n=np.where(n==0,10**9,n); m=int(n.min())
        if best is None or m<best[0]: p=np.unravel_index(n.argmin(),n.shape); best=(m,s,c,tuple(int(y) for y in p))
    return best
print('B control T=-9,s=18',M(-9,18),' T=-27,s=54',M(-27,54))
for T in [1,2,3,4,6,8,9,10,12,18,24,26,27]:
    r=[M(T,s) for s in range(0,Tm+1)]
    print('B T',T,'N(T)',cnt[T],'min over s,n,c',min(r),'s=0',r[0][0],'s=3',r[3][0],'s=9',r[9][0],'s=T',M(T,T)[0])
# C
def Sx(f,n,t): return f(n[0]+1,n[1],t)+f(n[0]-1,n[1],t)+f(n[0],n[1]+1,t)+f(n[0],n[1]-1,t)
h=rng.integers(0,2,400); c=[1,0,-1,0]
f=lambda a,b,t:int(h[a-t+200]-h[a+t+200])*c[b%4]
P=[(a,b,t) for a in range(-12,13) for b in range(-6,7) for t in range(-9,10)]
print('C defects',sum(f(a,b,t+1)+f(a,b,t-1)!=Sx(f,(a,b),t) for a,b,t in P),'x0 nonzero',sum(f(a,b,0)!=0 for a in range(-12,13) for b in range(-6,7)),'x nonzero',sum(f(*p)!=0 for p in P),'max',max(abs(f(*p)) for p in P))
# D
L=512; cs=1.3; m=np.array([20,48]); k=2*np.pi*m/L; kk=np.hypot(*k); w=cs*k**2/kk
al=[(k[0]+w[0])/2,(k[0]-w[0])/2,(k[1]+w[1])/2,(k[1]-w[1])/2]; ph=rng.uniform(0,6.283,4)
H=lambda i,s:(np.cos(al[i]*s+ph[i])>0).astype(int)
cv=np.array(c)
def x(n1,n2,t): return H(0,n1-t)*cv[n2%4]+3*H(1,n1+t)*cv[n2%4]+9*H(2,n2-t)*cv[n1%4]+27*H(3,n2+t)*cv[n1%4]
a,b=np.meshgrid(np.arange(-40,40),np.arange(-40,40),indexing='ij')
print('D defects',max(int(np.count_nonzero(x(a,b,t+1)+x(a,b,t-1)-x(a+1,b,t)-x(a-1,b,t)-x(a,b+1,t)-x(a,b-1,t))) for t in range(-5,6)),'max',int(abs(x(a,b,3)).max()))
def dig(y):
    r=[]
    for _ in range(4):
        e=(y+1)%3-1; r.append(e); y=(y-e)//3
    return r
d0,d1,d2=dig(x(a,b,2)),dig(x(a,b+1,2)),dig(x(a+1,b,2))
ok=[np.array_equal(d0[i]**2+(d1 if i<2 else d2)[i]**2,H(i,[a-2,a+2,b-2,b+2][i])) for i in range(4)]
print('D local reading of h',ok)
# amplitude of each fundamental sign combination by averaging over s
s=np.arange(-200000,200000); amp=[[abs(np.mean((H(i,s)-.5)*np.exp(-1j*e*al[i]*s))) for e in(1,-1)] for i in range(4)]
on=[]
for e in itertools.product((1,-1),repeat=4):
    K=(e[0]*al[0]+e[1]*al[1],e[2]*al[2]+e[3]*al[3]); W=e[0]*al[0]-e[1]*al[1]+e[2]*al[2]-e[3]*al[3]
    A=np.prod([amp[i][0 if e[i]==1 else 1] for i in range(4)]); on.append((e,round(abs(W)/np.hypot(*K),3),round(float(A)*1e3,3)))
print('D (signs, |omega|/|k|, amplitude x1000), wanted 1.3:',on)
