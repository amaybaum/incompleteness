"""(i) kept form with corrected sign. (ii) heating of the rounded tensor rule (odd rounding), 16^3, start: TT wave A along x plus small allowed whole noise.
Energy per cell in units (h'-h)^2 summed over ij: H=|dh|^2-type kept form of the h/6 rule, on the travelling part only.
Prediction: gain per tick = 4*sigma^2*<k^4 * TT share>, sigma^2=35/432 per component if residues are random; compare 2/27 for OI's rule.
Control: f=h/6 keeps H."""
import numpy as np, itertools
exec(open('m1.py').read().split("fl=lambda")[0].split('"""')[2])
flag=lambda i,j:tuple(((a==i)+(a==j))%2 for a in range(3))
def Dc(f,g,a):
    g=list(g)
    if g[a]==0:g[a]=1;return np.roll(f,-1,a)-f,tuple(g)
    g[a]=0;return f-np.roll(f,1,a),tuple(g)
pr=[(0,0),(1,1),(2,2),(0,1),(1,2),(0,2)];ix={}
for n,(i,j) in enumerate(pr):ix[i,j]=ix[j,i]=n
def incc(h):
    o=np.zeros_like(h)
    for n,(i,j) in enumerate(pr):
        for a,k,l,b,m,q,sg in T:
            if a==i and b==j:
                f,g=Dc(h[ix[l,q]],flag(l,q),k);f,g=Dc(f,g,m);o[n]+=sg*f
    return o
def Kc(p):
    o=2*p;o[:3]-=p[0]+p[1]+p[2];return o
odd=lambda h:np.sign(h)*((abs(h)+3)//6)
L=16;k1=2*np.pi*np.fft.fftfreq(L);k=np.array(np.meshgrid(k1,k1,k1,indexing='ij'));kp=2*np.sin(k/2);k2=(kp**2).sum(0)
kh=kp/np.sqrt(np.where(k2>0,k2,1));P=np.eye(3)[:,:,None,None,None]-np.einsum('ixyz,jxyz->ijxyz',kh,kh)
def tt(h):
    H=np.empty((3,3)+(L,)*3,complex)
    for i in range(3):
        for j in range(3):
            g=flag(i,j);H[i,j]=np.fft.fftn(h[ix[i,j]])*np.exp(-.5j*sum(g[a]*k[a] for a in range(3)))/L**1.5
    A=np.einsum('iaxyz,abxyz,bjxyz->ijxyz',P,H,P,optimize=True);t=np.einsum('iixyz->xyz',A);A=A-P*t/2;A[:,:,k2==0]=0;return A
def en(h,p):
    a,b=tt(h),tt(p) # ax^2+kp^2+akxp with k=2,a=k2/6 -> times 2 = |dh|^2-like units
    return 2*(k2/6*abs(a)**2+2*abs(b)**2+k2/3*(a*b.conj()).real).sum((0,1))/L**3
r=np.random.default_rng(1);x=np.arange(L)[:,None,None]*np.ones((L,)*3);k0=2*np.pi/16;w=np.arccos((2+np.cos(k0))/3)
pred=4*35/432*np.mean([ (np.einsum('ijxyz,ijxyz->xyz',t,t.conj()).real*k2**2).mean() for t in []] or [0])
# share of TT for random residues: Monte Carlo
z=r.uniform(-.5,.5,(6,)+(L,)*3)*np.sqrt(12*35/432);pred=4*(k2**2*(abs(tt(z))**2).sum((0,1))).sum()/L**3
print("predicted gain per cell and tick",round(pred,2),"OI 2/27=",round(2/27,3))
for A in(300,1200):
  for f,nm in((lambda h:h/6,"h/6"),(odd,"rounded")):
    ty=float if nm=="h/6" else np.int64
    p=incc(r.integers(-1,2,(6,)+(L,)*3)).astype(ty);h=np.zeros((6,)+(L,)*3,ty);q=np.rint(A*np.cos(k0*x)).astype(int);h[1]+=q;h[2]-=q
    u=np.rint((A*np.cos(k0*x-w)-A*np.cos(k0*x))/2).astype(int);p[1]+=u;p[2]-=u
    out=[]
    for t in range(121):
        if t%30==0:E=en(h,p);out.append((t,round(E.sum(),1),round((E[1,0,0]+E[-1,0,0]),1)))
        h=h+Kc(p);p=p-incc(f(h))
    print("A",A,nm,"(tick, total, wave)",out)
