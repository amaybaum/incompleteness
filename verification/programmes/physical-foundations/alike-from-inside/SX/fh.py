# Own recount for FH: the named test, the profiles, the cube in quantum theory.
import numpy as np
from math import pi,cos,sin,acos
H={'linear':lambda c:c,'cube':lambda c:c**3,'fifth':lambda c:c**5,'angle law':lambda c:1-2*acos(max(-1,min(1,c)))/pi,'cos5':lambda c:16*c**5-20*c**3+5*c,'half c+half cube':lambda c:(c+c**3)/2}
psi=np.linspace(0,2*pi,73)
T=lambda h,p,f:h(cos(p))*h(cos(f))+h(sin(p))*h(sin(f))             # demanded average along angle p
print("weights on X, on Y, rest even; miss over all angles of question; possible only if weights add up to at most 1")
for n,h in H.items():
    r=[]
    for f in (.05,.3,.8):
        a,b=h(cos(f)),h(sin(f)); miss=max(abs(a*h(cos(p))+b*h(sin(p))-T(h,p,f)) for p in psi); one=max(abs(h(cos(p-f))-T(h,p,f)) for p in psi)
        r.append((round(abs(a)+abs(b),3),f"{miss:.0e}",f"single arrow at phi: {one:.0e}"))
    print(" ",n,r)
print("same experiment, no tilt, helper turned to 45 as well: average of the product:",{n:round(T(h,pi/4,pi/4),3) for n,h in H.items()})
# first-order equation k h(sin p)=sin p h'(cos p), k=h'(0)
d=lambda h,c:(h(c+1e-5)-h(c-1e-5))/2e-5
print("first-order equation, largest miss:",{n:round(max(abs(d(h,0)*h(sin(p))-sin(p)*d(h,cos(p))) for p in np.linspace(.2,1.5,30)),3) for n,h in H.items()})
# is h(a.n) an affine function of the three letter averages?  rank of the table arrows x questions
rng=np.random.default_rng(1); u=rng.normal(size=(60,3)); u/=np.linalg.norm(u,axis=1)[:,None]
print("independent numbers in the single answers:",{n:int(np.linalg.matrix_rank(np.array([[h(max(-1,min(1,float(x @ y)))) for y in u] for x in u]),tol=1e-8)) for n,h in H.items() if n!='angle law'})
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex);I=np.eye(2)
k3=lambda A:np.kron(np.kron(A,A),A); q=lambda n:k3(n[0]*X+n[1]*Y+n[2]*Z); rho=lambda a:k3((I+a[0]*X+a[1]*Y+a[2]*Z)/2)
print("cube from three bodies:",max(abs(np.trace(rho(a) @ q(b)).real-(a @ b)**3) for a,b in zip(u,u[::-1]))<1e-12,"; letters exclude:",np.allclose(k3(X) @ k3(Y)+k3(Y) @ k3(X),0),"; XX YY ZZ = -1:",np.allclose(np.kron(k3(X),k3(X)) @ np.kron(k3(Y),k3(Y)) @ np.kron(k3(Z),k3(Z)),-np.eye(64)))
f=.8; E=np.eye(64); P=(E+np.kron(k3(Z),k3(Z)))/2; R=(E+np.kron(np.eye(8),k3(X)))/2
s=np.kron(rho(np.array([1,0,0.])),rho(np.array([cos(f),sin(f),0]))); w=R @ P @ s @ P @ R; w/=np.trace(w).real
print("  after ZZ=+, helper X=+: rule in the plane kept:",max(abs(np.trace(w @ np.kron(q(np.array([cos(p),sin(p),0])),np.eye(8))).real-T(H['cube'],p,f)) for p in psi)<1e-12)
def two(v):
    r=(rho(v)+rho(-v))/2; A=k3(X); B=q(np.array([1,1,0])/2**.5); t=0
    for e in (1,-1): K=(np.eye(8)+e*A)/2; t+=e*np.trace(K @ r @ K @ B).real
    return round(t,4)
print("  even mixtures, X read, then 45 degrees between X and Y:",two(np.array([1,0,0.])),two(np.array([0,0,1.])))
