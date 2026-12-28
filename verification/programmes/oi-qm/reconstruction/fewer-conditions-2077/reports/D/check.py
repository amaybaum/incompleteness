from fractions import Fraction as F
import itertools, numpy as np, sympy as sp
# ---- Gaussian-integer matrices as object arrays (exact)
I2=np.array([[1,0],[0,1]],dtype=object); X=np.array([[0,1],[1,0]],dtype=object)
Zz=np.array([[1,0],[0,-1]],dtype=object); eps=np.array([[0,-1],[1,0]],dtype=object) # Y=i*eps
def k(*a):
    r=a[0]
    for b in a[1:]: r=np.kron(r,b)
    return r
def pt(m,cells,n=3):
    t=m.reshape([2]*(2*n)); ax=list(range(2*n))
    for c in cells: ax[c],ax[c+n]=ax[c+n],ax[c]
    return t.transpose(ax).reshape(2**n,2**n)
P0=np.array([[1,0],[0,0]],dtype=object)
# 1 frustrated loop, all entries rational
b=np.zeros(8,dtype=object); b[0]=1; b[5]=1            # |000>+|101>  (cells 1,2,3)
rho=np.outer(b,b)*F(1,2)
sw=np.zeros((8,8),dtype=object)
for i,j,l in itertools.product(range(2),repeat=3): sw[4*j+2*i+l,4*i+2*j+l]=1
mir=lambda m: pt(sw@pt(m,[0])@sw.T,[0])
s=np.zeros(8,dtype=object); s[1]=1; s[2]=-1; S=np.outer(s,s)*F(1,2)
print("1 mirrored loop, probability:",np.trace(mir(rho)@S)," ordinary:",np.trace(sw@rho@sw.T@S))
# partial transpose = reflection of the ball (y->-y); mirrored exchange on a product gives the product exchanged
# 2 GHZ witness: pair tests passed, two overlapping pair laws break it
g=np.zeros(8,dtype=object); g[0]=1; g[7]=1; G=np.outer(g,g)*F(1,2)
W=(np.eye(8,dtype=object)*F(1,2)-G)*F(1,3)
print("2 trace",np.trace(W),"value on GHZ",np.trace(W@G))
def ptr(m,c): return np.trace(m.reshape([2]*6),axis1=c,axis2=c+3).reshape(4,4)
for c in range(3):
    M=sp.Matrix(ptr(W,c)); print("  pair without cell",c+1,"eigenvalues",M.eigenvals(),
      " largest overlap^2 of GHZ with cell x pair:",max(sp.Matrix(np.trace(np.trace(G.reshape([2]*6),axis1=(c+1)%3 if (c+1)%3<(c+2)%3 else (c+2)%3,axis2=3+min((c+1)%3,(c+2)%3)).reshape(2,2,2,2),axis1=max((c+1)%3,(c+2)%3)-1 if c==0 or min((c+1)%3,(c+2)%3)<max((c+1)%3,(c+2)%3) else 0,axis2=2+max((c+1)%3,(c+2)%3)-1)).eigenvals()))
def cnot(a,t):
    m=np.zeros((8,8),dtype=object)
    for v in itertools.product(range(2),repeat=3):
        w=list(v); w[t]^=v[a]; m[4*w[0]+2*w[1]+w[2],4*v[0]+2*v[1]+v[2]]=1
    return m
H=k(np.array([[1,1],[1,-1]],dtype=object),I2,I2)   # sqrt2 * Hadamard, factor 1/2 below
U=H@cnot(0,1)@cnot(1,2); V=U@W@U.T*F(1,2)
print("  after CNOT23, then H1.CNOT12: probability of |000> =",V[0,0])
# after one pair law only the cut structure of that pair survives: fine
V1=cnot(1,2)@W@cnot(1,2).T; print("  after CNOT23 alone, diagonal of product readings:",[str(V1[i,i]) for i in range(8)])
# 3 three-label world: further numbers of the contact exp(-i t YYY z), z=z1z2z3
YYY=k(eps,eps,eps)  # Y^3 = i^3 eps^3 = -i eps^3 ; i[YYY,r] = [eps^3,r]
r=k(P0,P0,P0); D=YYY@r-r@YYY   # odd part, coefficient of z
labs={'1':I2,'x':X,'z':Zz,'e':eps}; out={}
for q in itertools.product('1xze',repeat=3):
    m=k(*[labs[c] for c in q]); c=np.trace(m.T@D)
    if c: out[''.join(q)]=F(c,8)
print("3 z-odd numbers created (e=y):",{a:str(v) for a,v in out.items()})
print("  single letters / pairs among them:",[a for a in out if a.count('1')>0 ])
# pair marginals of the odd part vanish? (pairs see no further number)
print("  odd part, all pair marginals zero:",all((ptr(D,c)==0).all() for c in range(3)))
# 4 real bits: C* for three cells
Yt=k(eps,eps)*-1  # Y@Y (real)
for nm,A in (("rho-rho' = YY/2, on local xz-readings",Yt),):
    print("4",nm,[np.trace(A@k(a,c)) for a in(I2,X,Zz) for c in(I2,X,Zz)])
cc=lambda v: (I2+v)*F(1,2)
rp=(np.eye(4,dtype=object)+Yt)*F(1,4); rm=(np.eye(4,dtype=object)-Yt)*F(1,4)
s1=(k(rp,cc(Zz))+k(rm,cc(-Zz)))*F(1,2); s2=(k(rp,cc(X))+k(rm,cc(-X)))*F(1,2)
ls=[(a,c,d) for a in(I2,X,Zz) for c in(I2,X,Zz) for d in(I2,X,Zz)]
print("  sigma and turned sigma agree on all 27 local numbers:",all(np.trace((s1-s2)@k(*q))==0 for q in ls),"; YY.z:",np.trace(s1@k(Yt,Zz)),np.trace(s2@k(Yt,Zz)))
# real law exp(t y x) on 12 : 1+K, K=eps@X, takes YY into M
K=k(eps,X); Q=np.eye(4,dtype=object)+K
R=lambda s: k(Q,I2)@s@k(Q,I2).T*F(1,2)
print("  after one pair law differ in:",[(i,str(np.trace((R(s1)-R(s2))@k(*q)))) for i,q in enumerate(ls) if np.trace((R(s1)-R(s2))@k(*q))!=0])
# 5 K1's world: test q_u^2+t_v^2<=1 with a turned partner reading
l2=2-sp.sqrt(2); print("5 K1 world with ball partners would need 2 l^2<=1; 2 l^2 =",sp.simplify(2*l2),float(2*l2))
