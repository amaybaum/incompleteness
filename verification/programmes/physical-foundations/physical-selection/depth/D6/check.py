"""Controls for D6. Exact fractions where marked, otherwise plain numerics. A few seconds."""
from fractions import Fraction as F
import itertools, random, math
import numpy as np
random.seed(1); rng=np.random.default_rng(1); ok=[]
def say(name,val,extra=""):
    ok.append(bool(val)); print(("ok   " if val else "FAIL ")+name+("  "+extra if extra else ""))

# 1. flat sides (exact): facet question of a polygon; both branches are fixed by the certain states
def hull(P):
    P=sorted(set(P)); cr=lambda o,a,b:(a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
    def half(P):
        r=[]
        for p in P:
            while len(r)>1 and cr(r[-2],r[-1],p)<=0: r.pop()
            r.append(p)
        return r[:-1]
    return half(P)+half(P[::-1])
def solve3(B,T):               # linear map with B_i -> T_i, exact
    M=[list(map(F,b))+list(map(F,t)) for b,t in zip(B,T)]
    for i in range(3):
        k=next((k for k in range(i,3) if M[k][i]!=0),None)
        if k is None: return None
        M[i],M[k]=M[k],M[i]; M[i]=[x/M[i][i] for x in M[i]]
        for j in range(3):
            if j!=i: M[j]=[x-M[j][i]*y for x,y in zip(M[j],M[i])]
    return [r[3:] for r in M]  # rows: images of unit vectors
def gentle(V):
    """is there, for every flat side, a yes-branch that keeps F1, kills F0 and gives no negative chance?"""
    n=len(V); facets=[]
    for i in range(n):
        (x1,y1),(x2,y2)=V[i],V[(i+1)%n]
        facets.append((F(x1*y2-x2*y1),F(y1-y2),F(x2-x1)))   # >=0 inside
    ev=lambda f,v:f[0]*v[0]+f[1]*v[1]+f[2]*v[2]
    H=[(1,x,y) for x,y in V]
    for f in facets:
        m=max(ev(f,v) for v in H)
        F0=[v for v in H if ev(f,v)==0]; F1=[v for v in H if ev(f,v)==m]
        A=solve3(F0[:2]+F1[:1],[(0,0,0)]*2+[F1[0]])
        Y=lambda v:[sum(v[k]*A[k][j] for k in range(3)) for j in range(3)]
        if any(Y(v)!=list(v) for v in F1): return False
        for v in H:
            y=Y(v); no=[a-b for a,b in zip(v,y)]
            if any(ev(g,y)<0 or ev(g,no)<0 for g in facets): return False
    return True
res={}
for _ in range(3000):
    V=hull([(random.randint(-6,6),random.randint(-6,6)) for _ in range(random.randint(3,9))])
    if len(V)>2: res.setdefault(len(V),set()).add(gentle(V))
say("polygons: only triangles can be read gently on every side (exact)",
    res[3]=={True} and all(res[k]=={False} for k in res if k>3),"corners tried: %s"%sorted(res))
say("box fails (exact)",not gentle([(-1,-1),(1,-1),(1,1),(-1,1)]))
# box: reading x in full keeps nothing of z. Yes-branch weight for z=+: affine, 0 at the corners x=-1
G=solve3([(1,-1,1),(1,-1,-1),(1,1,1)],[(0,),(0,),(1,)])
say("box: once x is read, z says the same for both z starts (exact)",G[0][0]+G[1][0]-G[2][0]==1)
# stadium: z=1 on a flat top |x|<=c. The states certain for z span the plane: nothing may change,
c=F(1,2); Bx=(1,1,0)   # x=1,z=0
A=solve3([(1,c,1),(1,-c,1),(1,c,-1)],[(1,c,1),(1,-c,1),(0,0,0)]); A2=solve3([(1,c,1),(1,-c,1),(1,c,-1)],[(1,c,1),(1,-c,1),(1,c,1)])
consistent=[sum(((1,-c,-1))[k]*A[k][j] for k in range(3)) for j in range(3)]
say("stadium fails at z (exact): the fourth certain state is not treated as asked",consistent!=[0,0,0],str([str(t) for t in consistent]))

# 2. one planar carrier: "both yes"
def slope(h,q,e=1e-6):
    d=(h(q+e)-h(q-e))/(2*e); return (1-q)*(h(q)-q*d)/h(q)
qs=np.linspace(.05,.95,19)
circ=lambda p:2*math.sqrt(p*(1-p)); pw=lambda k:(lambda p:(1-abs(2*p-1)**k)**(1/k))
sp=lambda h:[slope(h,q) for q in qs]
say("circle: the number k is 1/2 everywhere",max(abs(np.array(sp(circ))-.5))<1e-6)
for k in (3,4,20):
    s=sp(pw(k)); say("power %d fails 'both yes': k is not one number"%k,max(s)-min(s)>.05,"k from %.3f to %.3f"%(min(s),max(s)))
# 3. outlines q^(1-c)(1-q)^c : c>=1/2 from 'both yes', c<=1/2 from 'yes and no'
def viol(c):  # 1 + r^(1-c) <= (1 + r^(1-c)/c + (1-c)/c r)^c and the same with minus
    m=-9
    for r in np.logspace(-6,6,2001):
        X=r**(1-c); Z=(1-c)/c*r
        for s in(1,-1): m=max(m,abs(1+s*X)-max(0,1+s*X/c+Z)**c)
    return m
say("outline family: only c = 1/2 survives both questions",viol(.5)<1e-6 and all(max(viol(c),viol(1-c))>1e-3 for c in(.3,.4,.45,.49,.51,.6,.7)),
    "violations c=.45: %.3f, c=.49: %.4f"%(max(viol(.45),viol(.55)),max(viol(.49),viol(.51))))

# 4. independent control with matrices: real quantum bits, projection on "not both yes"
I=np.eye(2); sz=np.diag([1.,-1]); sx=np.array([[0.,1],[1,0]])
def rho(p,z): return np.array([[p,z/2],[z/2,1-p]])
P=np.eye(4); P[0,0]=0
def NQ(X,Y,f): return (X[0]*Y[1]*f[1], X[1]*(Y[0]*f[0]+Y[1]*f[1]+Y[2]*f[2]), X[2]*Y[1]*f[1]+X[2]*Y[2]*f[2]/2)
worst=0
for _ in range(300):
    p,q=rng.random(2); z=rng.uniform(-1,1)*circ(p); w=rng.uniform(-1,1)*circ(q); f=rng.normal(size=3)
    R=P @ np.kron(rho(p,z),rho(q,w)) @ P
    E=np.array([[f[0],f[2]],[f[2],f[1]]])       # test with values s,t,v
    A=np.einsum('ikjk->ij',(R @ np.kron(I,E)).reshape(2,2,2,2))
    worst=max(worst,np.abs(np.array([A[0,0],A[1,1],2*A[0,1]])-NQ((p,1-p,z),(q,1-q,w),f)).max())
say("the unique map equals the projection of quantum bits",worst<1e-12)
worst=0;row=[]
for p in (.5,.7,.9,.99,.9999):
    R=P @ np.kron(rho(p,circ(p)),rho(p,circ(p))) @ P; R/=np.trace(R)
    T=np.array([[np.trace(R @ np.kron(a,b)) for b in(sz,sx)] for a in(sz,sx)])
    sv=np.linalg.svd(T)[1]; best=2*math.hypot(*sv); C=2*p/(1+p)
    line=math.sqrt(2)*(-T[0,0]+T[1,1]); form=math.sqrt(2)*(5*p-1)/(1+p)
    worst=max(worst,abs(line-form),abs(best-2*math.sqrt(1+C*C))); row.append((p,round(form,3),round(best,3)))
say("links: S = sqrt2(5p-1)/(1+p); best S = 2 sqrt(1+(2p/(1+p))^2)",worst<1e-9,str(row))
say("best S > 2 already at p = 1/2 and below 2 sqrt 2 always",row[0][2]>2.4 and row[-1][2]<2.8285)
# 5. gentle reading exists for unsharp questions too (Lueders): random E with values 1 and 0
E=np.diag([1,0,.5]); K1=np.sqrt(E); K0=np.sqrt(np.eye(3)-E); r1=np.diag([1.,0,0]); r0=np.diag([0,1.,0])
say("quantum: an unsharp question leaves its certain states alone",np.allclose(K1 @ r1 @ K1+K0 @ r1 @ K0,r1) and np.allclose(K1 @ r0 @ K1+K0 @ r0 @ K0,r0))
print("all as expected" if all(ok) else "SOMETHING FAILED")
