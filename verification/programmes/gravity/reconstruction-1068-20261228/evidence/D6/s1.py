import numpy as np, sys
from math import comb
mode=sys.argv[1]; n=int(sys.argv[2]); B=int(sys.argv[3]); W=int(sys.argv[4]); T=60; L=240
m=(0.1,0.3); g=(0.3,0.6); h=0.2; xi=0.2; b=0.6
rng=np.random.default_rng(7+n)
w=np.array([(-1)**j*comb(n,j) for j in range(n+1)],float); w/=np.sqrt((w**2).sum())
def turn(p,i,t): 
    c,s=np.cos(t),np.sin(t); u=c*p[:,i]-s*p[:,i+1]; v=s*p[:,i]+c*p[:,i+1]; p[:,i]=u; p[:,i+1]=v
def lin(p):
    for a in (0,1):
        i=2*a; turn(p,i,b+m[a]/2); p[:,i]=np.roll(p[:,i],1,-1); turn(p,i,-b+m[a]/2); p[:,i+1]=np.roll(p[:,i+1],-1,-1)
def nl(d):
    n1=(abs(d[:,:2])**2).sum(1); n2=(abs(d[:,2:])**2).sum(1); e=np.empty_like(d)
    e1=d[:,:2]*np.exp(-1j*(g[0]*n1+h*n2))[:,None]; e2=d[:,2:]*np.exp(-1j*(g[1]*n2+h*n1))[:,None]
    th=xi*(n1+n2); c,s=np.cos(th)[:,None],np.sin(th)[:,None]
    e[:,:2]=c*e1-s*e2; e[:,2:]=s*e1+c*e2; return e
def nl2(d1,d2):  # control 2: one pair of numbers
    r=(abs(d1)**2+abs(d2)**2); f=np.exp(-1j*0.5*r); return d1*f,d2*f
def tick(p):
    if mode=="mix":
        for o in range(2):
            q=np.roll(p,-o,-1).reshape(B,4,L//2,2)
            a=(q[:,:2,:,0]-q[:,2:,:,1])/2**.5; f=np.exp(-1j*0.5*(abs(a)**2).sum(1))[:,None]; c=(f-1)*a/2**.5
            q[:,:2,:,0]+=c; q[:,2:,:,1]-=c; p[:]=np.roll(q.reshape(B,4,L),o,-1)
    else:
        for o in range(n+1):
            q=np.roll(p,-o,-1).reshape(B,4,L//(n+1),n+1); d=q@w; q+=(nl(d)-d)[...,None]*w; p[:]=np.roll(q.reshape(B,4,L),o,-1)
    lin(p)
def U(k):
    M=np.zeros((L,2,2,2),complex)
    for a in (0,1):
        R=lambda t:np.array([[np.cos(t),-np.sin(t)],[np.sin(t),np.cos(t)]])
        z=np.exp(-1j*k)
        S1=np.zeros((L,2,2),complex);S1[:,0,0]=z;S1[:,1,1]=1;S2=np.zeros((L,2,2),complex);S2[:,0,0]=1;S2[:,1,1]=1/z
        M[:,a]=S2@R(-b+m[a]/2)@S1@R(b+m[a]/2)
    return M
k=2*np.pi*np.fft.fftfreq(L); M=U(k); ev,V=np.linalg.eig(M); 
om=-np.angle(ev); ix=(om<0).argmin(-1) if False else np.argmax(om,-1); om=np.take_along_axis(om,ix[...,None],-1)[...,0]
vec=np.take_along_axis(V,ix[...,None,None],-1)[...,0]   # L,kind,2 ; unitary => orthonormal
def phi(p):
    f=np.fft.fft(p,axis=-1)/L**.5; f=f.reshape(B,2,2,L); return np.einsum('kas,bask->bak',vec.conj(),f)
act=(1.5,.5) if mode=="sel" else (1.,1.)
p=(rng.normal(size=(B,4,L))+1j*rng.normal(size=(B,4,L)))/2**.5
p[:,:2]*=act[0]**.5; p[:,2:]*=act[1]**.5; N0=(abs(p)**2).sum()
if mode=="sel":
    for t in range(401):
        if t in (0,100,400):
            f=abs(phi(p))**2; lo=(abs(k)<.2); hi=abs(k)>1; print("n",n,"t",t,"low k kinds",f[...,lo].mean((0,2)).round(3),"high k",f[...,hi].mean((0,2)).round(3))
        tick(p)
    sys.exit()
E=np.zeros((W,2,L));Z=np.zeros((W,2,L),complex); X=np.zeros((W,2,L))
for r in range(W):
    a=phi(p)
    for t in range(T): tick(p)
    c=phi(p)*np.exp(1j*om.T*T); E[r]=.5*(abs(c-a)**2).mean(0); Z[r]=(c*a.conj()).mean(0)/(abs(a)**2).mean(0)
print("mode",mode,"n",n,"N drift",abs((abs(p)**2).sum()/N0-1),"E(0)",E[:,:,0].mean(0))
js=[1,2,3,4,6,8,10,12,14,17]; e=E.mean(0); s=E.std(0)/max(W-1,1)**.5
sym=lambda A,j:(A[...,j]+A[...,-j])/2
pk=(2-2*np.cos(k))**n/comb(2*n,n)
for a in (0,1):
    for j in js:
        z=sym(Z,j)[:,a]; dw=-z.imag/T
        print("kind",a+1,"k %.3f"%k[j],"loss %.3e"%sym(e,j)[a],"loss/(T k^2n) %.3f"%(sym(e,j)[a]/T/k[j]**(2*n)),"cap %.2e"%(2*T*T*(n+1)*pk[j]),"dw/k^2 %.4f +- %.4f"%(dw.mean()/k[j]**2,dw.std()/max(W-1,1)**.5/k[j]**2),"free curv %.3f"%((om[j,a]-m[a])/k[j]**2))
    q=[j for j in range(1,18)]; q=[j for j in q if all(sym(e,i)[a]<.15 for i in range(1,j+1))] or [1,2]; print("  slope over k up to %.3f:"%k[q[-1]],np.polyfit(np.log(k[q]),np.log([sym(e,j)[a]+1e-300 for j in q]),1)[0])
