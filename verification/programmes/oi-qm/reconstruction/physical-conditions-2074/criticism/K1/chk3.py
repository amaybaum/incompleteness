from fractions import Fraction as Fr
import numpy as np, itertools
def pt(t): t=Fr(t); d=1+t*t; return (Fr(1),(1-t*t)/d,2*t/d)
P=[pt(t) for t in (0,1,-1,Fr(1,2),-3,Fr(5,3),Fr(-2,7))]
neg=lambda p:(p[0],-p[1],-p[2]); kr=lambda a,b:[x*y for x in a for y in b]
# unknown: 9x9 block M (L->L). e(M p)=0
rows=[]
for a,b,c in itertools.product(P,P,P[:3]+P[4:5]):
    for e in (kr(neg(a),c),kr(c,neg(b))):
        rows.append([x*y for x in e for y in kr(a,b)])
def rank(rows):
    piv={}
    for r in rows:
        r=r[:]
        for c in range(len(r)):
            if r[c]:
                if c in piv: k=r[c]; r=[u-k*v if v else u for u,v in zip(r,piv[c])]
                else: k=r[c]; piv[c]=[u/k for u in r]; break
        if len(piv)==len(r): break
    return len(piv)
r=rank(rows[:400]); print("K1.21 step 2: dim of 9x9 solution space (exact, over Q):",81-r)
nrm=[[Fr(int(i==0 and j==k)) for i in range(9) for j in range(9)] for k in range(9)]
print("  with normalisation kept:",81-rank(rows[:400]+nrm))
# real quantum
s0=np.eye(2);sx=np.array([[0,1],[1,0.]]);sz=np.diag([1.,-1]);e=np.array([[0,1],[-1,0.]])
K=np.kron; B=[K(a,b) for a in(s0,sx,sz) for b in(s0,sx,sz)]+[-K(e,e)]
def ex(G,t): w,v=np.linalg.eig(G); return (v@np.diag(np.exp(t*w))@np.linalg.inv(v)).real
def dens(a,b): return K((s0+np.cos(a)*sz+np.sin(a)*sx)/2,(s0+np.cos(b)*sz+np.sin(b)*sx)/2)
rng=np.random.default_rng(0)
# second order: which (rho,kappa) for X=(b'=(w.. )) allowed: recompute from formulas (i),(ii) by brute force
g=np.linspace(0,2*np.pi,73); U=np.c_[np.cos(g),np.sin(g)]
def ok2(r,c,w=np.array([1.,0])):
    rb=U@r; cb=U@c; wb=U@w
    A=(w@w)+np.outer(wb,wb)+np.outer(rb,cb)
    D=-(w@w-wb**2)-rb*cb; D2=(w@w-wb**2)-rb*cb
    return A.min()>=-1e-9 and D.min()>=-1e-9 and D2.min()>=-1e-9
sol=[(round(r1,2),round(r2,2),round(k,2)) for r1 in np.linspace(-2,2,17) for r2 in np.linspace(-2,2,17) for k in np.r_[np.linspace(.25,4,16),1/np.linspace(.5,2,7)[...]**2] if ok2(np.array([r1,r2]),-k*np.array([r1,r2]))]
print("  weight(0,1) with w=x: allowed (r,kappa) on a grid:",sorted(set(sol))," -> r perpendicular to w, kappa*|r|^2=1 only:",all(a==0 and abs(k*b*b-1)<.03 for a,b,k in sol))
print("  w=0 allowed with skew r!=0?",ok2(np.array([0,1.]),-np.array([0,1.]),np.zeros(2)))
# transitivity of U(2)_one side: Lie algebra acting on psi in R^4 spans tangent space
rk=[]
for _ in range(50):
    psi=rng.normal(size=4); psi/=np.linalg.norm(psi)
    rk.append(np.linalg.matrix_rank(np.array([G@psi for G in (K(s0,e),K(e,sx),K(e,sz))]),1e-9))
print("  one-sided SU(2): tangent rank on S^3 (need 3):",min(rk))
# R1 consequence: common waiting only. body = real pure states with singlet weight<=1/2
sing=np.array([0,1,-1,0])/2**.5
W=K(e,s0)+K(s0,e); T=ex(K(e,sx)+K(sx,e),.7)
print("R1: common waiting, T fix singlet:",np.linalg.norm(W@sing),np.linalg.norm(T@sing-sing))
mx=max(sing@T@dens(a,b)@T.T@sing for a in g for b in g); print("  max singlet weight of T(products): %.4f; singlet itself 1; T orthogonal:"%mx,np.allclose(T@T.T,np.eye(4)))
v=np.kron([1,0],[1,0]); q=(T@v).reshape(2,2); print("  T product -> Schmidt det",np.linalg.det(q)," (nonzero: interaction)")
R1=ex(K(e,s0),np.pi/2); phi=np.array([1,0,0,1])/2**.5; print("  Phi+ singlet weight",(sing@phi)**2,"after quarter turn of ONE cell",(sing@R1@phi)**2)
# T doesn't preserve product structure even up to local: yes since det!=0
# R1 T1 example: hand with x=(cos+cos3/4)/(5/4): K 4-dim, x_t sharp for all t, x and x_s never both certain (s=pi/2)
th=np.linspace(0,2*np.pi,3601); x=lambda t:(np.cos(t)+.25*np.cos(3*t))/1.25
print("R1 T1: smooth hand range",x(th).min(),x(th).max()," min over states of 2-|x|-|x_s|:",(2-abs(x(th))-abs(x(th+np.pi/2))).min())
print("  sign-hand: states with sign cos(th) and sign cos(th+s) both certain: every definite angle -> T4 fails")
# K1.24 commutant dims
E=K(e,np.eye(4)); n=8
M=K(E,np.eye(n))-K(np.eye(n),E.T); u,sv,vt=np.linalg.svd(M); N=vt[(sv>1e-9).sum():].reshape(-1,8,8)
S=np.array([(m+m.T).ravel() for m in N]); print("K1.24: commutant dim",len(N),"(2*16=32), symmetric part",np.linalg.matrix_rank(S,1e-9),"(=16: complex 4x4 hermitian)")
# K1.21 loophole Y->c-Y: body = separable x [0,1]
