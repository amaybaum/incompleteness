# Arrows with friction.  Energy of two bodies: -alpha a.b - beta/2 (a.b)^2, overdamped.  Exact integrals by quadrature over the sphere.
import numpy as np
from math import erf,sqrt,pi,tanh,asin,sin,cos
u,wu=np.polynomial.legendre.leggauss(400); 
P=(np.arange(1600)+.5)*2*pi/1600
U,PH=np.meshgrid(u,P,indexing='ij'); W=np.repeat(wu[:,None],1600,1)/3200      # even spread, total 1
S=np.sqrt(1-U*U); A=np.stack([S*np.cos(PH),S*np.sin(PH),U],-1)
x,y,z=np.eye(3); d=lambda v:A @ v; E=lambda f:float((W*f).sum())
n=lambda t:np.array([sin(t*pi/180),0,cos(t*pi/180)])
print("-- spreads.  fair = even over the sphere; after an unused reading along n with cosine output: density 2|a.n|")
print("   moved by the reading (total variation):",round(E(abs(2*abs(d(z))-1))/2,4),"(exact 1/4)")
for t in (45,90): print(f"   spreads after readings {t} degrees apart differ by",round(E(abs(2*abs(d(z))-2*abs(d(n(t)))))/2,4),"exact",round(cos(t*pi/360)+sin(t*pi/360)-1,4))
print("-- chance of a changed answer after 0, 45, 90 degrees for three output supplies (a pair of antiparallel arrows as device)")
for nm,den in (("even half sphere",lambda m:2*(d(m)>0)),("cosine",lambda m:4*np.maximum(d(m),0))):
    print("  ",nm,[round(E(den(z)*(d(n(t))<0)),3) for t in (0,45,90)])
print("   sharp: 0, 0, border")
X,Z=2*abs(d(x)),2*abs(d(z))
print("-- held pairs of arrows, any row of them, any times: linear maps a -> La/|La|; last answer = a half sphere")
rng=np.random.default_rng(1); worst=0
for _ in range(20):
    L=np.eye(3)
    for _ in range(4): v=rng.normal(size=3); v/=np.linalg.norm(v); L=(np.eye(3)+(np.exp(rng.uniform(0,2))-1)*np.outer(v,v)) @ L
    m=L.T @ rng.normal(size=3); worst=max(worst,abs(E(X*(d(m)>0))-E(Z*(d(m)>0))))
print("   largest difference of X+- and Z+- over 20 random rows of four:",f"{worst:.0e}","(exact: 0)")
print("-- a single held arrow (alpha counts) first moves the border from 90 degrees to a cap a.n > c")
c=np.linspace(0,.999,1000); g=c*np.sqrt(1-c*c)/pi+np.arcsin(c)/pi-c*c/2; i=g.argmax()
print(f"   difference X+- / Z+- at the best cap c={c[i]:.3f}: {g[i]:.4f}; quadrature {E(Z*(d(x)>c[i]))-E(X*(d(x)>c[i])):.4f}")
b,m=(x+z)/sqrt(2),(x-z)/sqrt(2)
print("-- a sharp partner at 45 degrees between X and Z touches the body, then only the partner is asked, at right angles to where it was")
def touch(a,b,wa,wb,t,N=200):
    a=a.copy(); b=np.repeat(b[None],len(a),0); h=t/N
    f=lambda a,b:((a*b).sum(-1,keepdims=True)*(b-(a*b).sum(-1,keepdims=True)*a)*wa,(a*b).sum(-1,keepdims=True)*(a-(a*b).sum(-1,keepdims=True)*b)*wb)
    for _ in range(N):
        k1=f(a,b); k2=f(a+h/2*k1[0],b+h/2*k1[1]); a+=h*k2[0]; b+=h*k2[1]
        a/=np.linalg.norm(a,axis=-1,keepdims=True); b/=np.linalg.norm(b,axis=-1,keepdims=True)
    return a,b
R=rng.normal(size=(4000,3)); R/=np.linalg.norm(R,axis=1,keepdims=True)
for wb,t in ((1,10),(1,.1),(.001,.1)):
    _,q=touch(R,b,1,wb,t); print(f"   partner mobility {wb}, time {t}: answer = sign of (a.X)^2-(a.Z)^2 in",np.mean(((q @ m)>0)==((R @ x)**2>(R @ z)**2)),"of 4000 cases")
s=(d(x)**2>d(z)**2)
print("   P(yes): cosine mixtures X+-",round(E(X*s),4),"Z+-",round(E(Z*s),4),"difference",round(E(X*s)-E(Z*s),4),"= everything that is hidden; sharp mixtures: 1 and 0")
print("-- blurred block of N arrows as partner: direction blurred by 0.5/sqrt(N) rad, full contact turns it by angle/(N+1)")
ph=np.vectorize(erf); ab,am=d(b),d(m); ang=np.arccos(np.clip(abs(ab),0,1)); til=ang*am*np.sign(ab)/np.sqrt(np.maximum(1-ab*ab,1e-300))
for N in (10,100,1000,10000):
    p=.5*(1+ph(til/(N+1)*sqrt(N)/.5/sqrt(2))); gap=E(X*p)-E(Z*p); print(f"   N={N}: difference {gap:.5f}; about {1/gap**2:.0f} runs to see it")
