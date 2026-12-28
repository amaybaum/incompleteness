# own check of D14: exact small enumeration, then d=3 runs
import numpy as np,time
G=lambda s:(s+1)//3
# (a) exact: d=1 two-neighbour rule, T=2, values = fixed wave f + even noise 0..8 (not a multiple of 9!), y fixed arbitrary; gain of E=x^2+y^2-x(Sy)/3 per cell at ticks 1,2
f={-3:4,-2:-7,-1:11,0:2,1:-5,2:13,3:8};yv={-2:3,-1:-4,0:6,1:5,2:-9}
v=np.arange(9);g=np.stack(np.meshgrid(*[v]*6,indexing='ij')).reshape(6,-1);c=[-3,-1,1,3,0,2]
for tick2 in(0,1):
    X={k:g[i]+f[k] for i,k in enumerate(c)}
    if not tick2: # source at cell 0: eps0*(x'-y) needs x(-1),x(1)
        S=X[-1]+X[1];xp=G(S)-yv[0];e=3*(xp+yv[0])-S;print("exact mean source tick1 *27:",27*(e*(xp-yv[0])).mean()/3)
    else: # needs x1(-1),x1(1) <- x0(-2,0),(0,2); y at tick 2 = x0(0). cell -2 supplied by index of -3
        A,B,C0=g[0]+f[-2],g[4]+f[0],g[5]+f[2];x1m=G(A+B)-yv[-1];x1p=G(B+C0)-yv[1];S=x1m+x1p;xp=G(S)-B;e=3*(xp+B)-S;print("exact mean source tick2 *27:",27*(e*(xp-B)).mean()/3)
def nb(x):return sum(np.roll(x,o,i) for i in range(3) for o in(1,-1))
def meas(L):
    k=2*np.pi*np.fft.fftfreq(L);K=np.meshgrid(k,k,k,indexing='ij');s=2*sum(np.cos(q) for q in K)/3;F=1.
    for q in K:F=F*abs(sum(np.exp(1j*j*q) for j in range(8)))**2/64
    fb=F.mean();w0=(F-fb)/(1-fb)
    def m(x,y):
        a,b=np.fft.fftn(x),np.fft.fftn(y);E=(abs(a)**2+abs(b)**2-s*(a*b.conj()).real)/L**6;return np.array([E.sum(),(F*E).sum(),(w0*E).sum()])
    def var(x,y):
        a,b=np.fft.fftn(x),np.fft.fftn(y);return 2/27*(w0**2*abs(s*a-2*b)**2).sum()/L**9
    return m,var
def go(L,x,y,n):
    m,var=meas(L);a=m(x,y);u=var(x,y);
    for t in range(n):x,y=G(nb(x))-y,x
    return a,m(x,y),((u+var(x,y))/2*n)**.5
rng=np.random.default_rng(77);L=32;I=np.indices((L,)*3);k=2*np.pi/L
ph=k*(I[0]+I[1]+0*I[2]);w=np.arccos((2*np.cos(k)+1)/3)
def rep(nm,mk,n,N):
    A=[];B=[];s=[]
    for _ in range(N):a,b,q=go(L,*mk(),n);A.append(a);B.append(b);s.append(q)
    A,B=np.array(A),np.array(B);d=B-A;print(nm,"start",A.mean(0).round(3),"change",d.mean(0).round(3),"scatter",d.std(0,ddof=1).round(3),"formula for E0 scatter",round(float(np.mean(s)),3),flush=True)
no=lambda r:rng.integers(-r,r+1,(L,)*3)
def warm():
    f=rng.uniform(0,6.28);return np.rint(20*np.cos(ph+f)).astype(int)+no(1),np.rint(20*np.cos(ph+f+w)).astype(int)+no(1)
rep("warm wave A=20, 600 ticks",warm,600,12)
def uneven():
    h=I[2]<L//2;f=rng.uniform(0,6.28);z=lambda:np.where(h,no(1),no(12));return np.rint(20*np.cos(ph+f)).astype(int)+z(),np.rint(20*np.cos(ph+f+w)).astype(int)+z()
rep("uneven warmth 1 | 12",uneven,300,12)
def cold():
    f=rng.uniform(0,6.28);return np.rint(20*np.cos(ph+f)).astype(int),np.rint(20*np.cos(ph+f+w)).astype(int)
rep("cold wave A=20, 600 ticks",cold,600,8)
def lump():
    c0=rng.uniform(13,19,3);R=sum((I[j]-c0[j])**2*[.03,.04,.05][j] for j in range(3));p=np.rint(60*np.exp(-R)).astype(int);return p,p.copy()
rep("cold lump, 60 ticks",lump,60,8)
# (c) even count mod q: relative one-tick change of E (bound on the gap c)
for q in(256,65536):
    r=[]
    for _ in range(150):
        x,y=rng.integers(0,q,(12,)*3),rng.integers(0,q,(12,)*3);ct=lambda z:(z+q//2)%q-q//2
        en=lambda x,y:float((ct(x).astype(float)**2+ct(y).astype(float)**2-ct(x)*nb(ct(y))/3.).sum())
        x2=(G(nb(x))-y)%q;r.append((en(x,y),en(x2,x)))
    r=np.array(r);print("q",q,"<dE^2>/var E = %.2f"%(((r[:,1]-r[:,0])**2).mean()/r.var()))
