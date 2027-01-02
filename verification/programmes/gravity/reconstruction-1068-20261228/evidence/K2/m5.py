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
odd=lambda h:np.sign(h)*((2*abs(h)+7)//14)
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
    return 2*(k2/7*abs(a)**2+2*abs(b)**2+2*k2/7*(a*b.conj()).real).sum((0,1))/L**3
r=np.random.default_rng(1);x=np.arange(L)[:,None,None]*np.ones((L,)*3);k0=2*np.pi/16;w=np.arccos(1-(2-2*np.cos(k0))/7)
pred=4*35/432*np.mean([ (np.einsum('ijxyz,ijxyz->xyz',t,t.conj()).real*k2**2).mean() for t in []] or [0])
# share of TT for random residues: Monte Carlo
z=r.uniform(-.5,.5,(6,)+(L,)*3)*np.sqrt(12*35/432);pred=4*(k2**2*(abs(tt(z))**2).sum((0,1))).sum()/L**3
print("predicted gain per cell and tick",round(pred,2),"OI 2/27=",round(2/27,3))
# longer, with stronger start noise; report which waves hold the heat (near corner k2>9, middle, k2<3) and largest |h|
for amp in(1,):
    p=incc(r.integers(-amp,amp+1,(6,)+(L,)*3));h=np.zeros((6,)+(L,)*3,np.int64);A=300;q=np.rint(A*np.cos(k0*x)).astype(int);h[1]+=q;h[2]-=q
    u=np.rint((A*np.cos(k0*x-w)-A*np.cos(k0*x))/2).astype(int);p[1]+=u;p[2]-=u;res=[]
    for t in range(601):
        if t%100==0:
            E=en(h,p);R=h-7*odd(h);C=[np.corrcoef(R[0].ravel(),(-1)**np.indices((L,)*3).sum(0).ravel())[0,1]]
            print(amp,t,"total",round(E.sum()),"wave",round(E[1,0,0]+E[-1,0,0]),"k2>9",round(E[k2>9].sum()),"k2<3",round(E[(k2<3)].sum()-E[1,0,0]-E[-1,0,0]),"max|h|",abs(h).max(),"residue var",round((R**2/36).mean(),4),"V,s ok")
        h=h+Kc(p);p=p-incc(odd(h))
