"""P4A checks. numpy only, about 40 s. Ends 'all as expected'."""
import numpy as np, math, itertools
from fractions import Fraction as F
from inv import rank_mod, step, counts, starcounts, box, orient
from rotor import run as rotor
ok=True
def need(name,c):
    global ok; ok&=bool(c); print(("ok   " if c else "FAIL ")+name,flush=True)

# 1. small alphabets: additive conserved quantities of the rounded rule, d=3, torus side 6
def excess(q,d,L,wins,ticks=1,al=None,star=False,seed=0):
    r=np.random.default_rng(seed)
    cnt=(lambda u,v:starcounts(u,v,q,d)) if star else (lambda u,v:counts(u,v,q,d,wins))
    n=len(cnt(np.zeros((L,)*d,int),np.zeros((L,)*d,int))); C=[];D=[]
    for i in range(n+60):
        pr=r.dirichlet(np.ones(q)*r.choice([.3,1,3])); pv=r.dirichlet(np.ones(q)) if i%2 else pr
        u=r.choice(q,(L,)*d,p=pr); v=r.choice(q,(L,)*d,p=pv); a=cnt(u,v); C.append(a)
        for _ in range(ticks): u,v=step(u,v,q,d,al)
        D.append(cnt(u,v)-a)
    tr=n-rank_mod(np.array(C[1:])-C[0]); return tr,(n-rank_mod(np.array(D)))-tr
need("control: basic rule d=1, q=2 keeps 2 extra quantities",excess(2,1,24,[box((2,))],al=1)[1]==2)
# number of constant combinations predicted by counting translation classes of cell subsets
need("q=2, 2 cells: 18 constants, no conserved quantity",excess(2,3,6,orient((2,1,1)))==(18,0))
need("q=3, 2 cells: 243-1+... constants as counted, none conserved",excess(3,3,6,orient((2,1,1)))==(243-(8+3*64),0))
need("q=2, 2x2x1: 117 constants, no conserved quantity",excess(2,3,6,orient((2,2,1)))==(117,0))
need("same after two ticks",excess(2,3,6,orient((2,2,1)),2)==(117,0))
need("q=2, cell with all six neighbours, cubic-symmetric: none",excess(2,3,6,None,star=True)[1]==0)

# 2. two empty layers: no influence; one empty layer: influence (control)
def evolve(u,v,T):
    for _ in range(T): u,v=step(u,v,2,3)
    return u,v
r=np.random.default_rng(3)
def pair(gap,trials=200,T=20):
    bad=0
    for _ in range(trials):
        a=np.zeros((2,12,8,8),int); b=a.copy(); a[:,1:4,2:5,2:5]=r.integers(0,2,(2,3,3,3)); b[:,4+gap:7+gap,2:5,2:5]=r.integers(0,2,(2,3,3,3))
        s=evolve(*(a+b),T); x=evolve(*a,T); y=evolve(*b,T)
        bad+=any((s[i]!=x[i]+y[i]).any() for i in(0,1))
    return bad
b2,b1=pair(2),pair(1); need("gap 2: 0 of 200 pairs influence each other; gap 1 control: %d"%b1,b2==0 and b1>0)

# 3. mean response to thin independent noise: 3*alpha = 1-(1-3p/2)^5 exactly (derivative at zero mean)
def Ef(p,m):
    w={1:(p+m)/2,-1:(p-m)/2,0:1-p}; d={0:F(1)}
    for _ in range(6):
        e={}
        for s,a in d.items():
            for v,b in w.items(): e[s+v]=e.get(s+v,0)+a*b
        d=e
    return sum(a*((s+1)//3) for s,a in d.items())
def slope(p):  # odd polynomial of degree 5 in m: exact derivative from three points
    h=F(1,10); y=[(Ef(p,k*h)-Ef(p,-k*h))/(2*k*h) for k in(1,2,3)]
    return y[0]*F(3,2)-y[1]*F(3,5)+y[2]*F(1,10)
need("response formula at five densities",all(slope(p)==2*(1-(1-F(3,2)*p)**5) for p in(F(1,3),F(1,2),F(2,3),F(3,4),F(4,5)) if p>=F(3,10)))
need("mean shift by a whole unit gives exactly two units",all((s+6+1)//3==(s+1)//3+2 for s in range(-30,30)))

# 4. rounded rule as the law of light: lower limit on q from the life 0.25 q^2 ticks
tP=5.391e-44
def lnq(T):
    s=40.
    for _ in range(300): s=.5*math.log(4*T/(math.sqrt(2*s)*tP))
    return s
L={n:lnq(T) for n,T in(("1 ns",1e-9),("1 s",1.),("13e9 yr",4.1e17))}
print("     ln q >=",{k:round(v,1) for k,v in L.items()})
need("all above 37, the largest entropy per mode that the recorded iron reading allows",min(L.values())>37)

# 5. capacity of the net: log2(cells x ticks)
def cap(V,T,s=1.): return math.log2(V/(math.sqrt(6*s)*1.616e-35)**3*T/(math.sqrt(2*s)*tP))
a,b=cap(1,86400),cap(3.6e80,4.35e17); print("     1 m^3 for a day: 2^%.0f; visible universe: 2^%.0f; sigma=70: 2^%.0f"%(a,b,cap(3.6e80,4.35e17,70)))
def sieve(bits): n=bits*math.log(2); return 1.923*n**(1/3)*math.log(n)**(2/3)/math.log(2)
key=lambda t: next(k for k in range(1000,10**6,1000) if sieve(k)>t)
print("     key sizes beyond the capacity (number field sieve):",key(a),key(b))
need("capacity between 2^480 and 2^830",480<a<b<830)

# 6. halo carried by wandering signals, medium at rest, source moving at 30 km/s
D=3e8*5e-5/3; print("     D <= %.0f m^2/s, upstream reach D/v = %.2f m, needed 4.5e12 m"%(D,D/3e4))
need("short by more than 13 powers of ten",4.5e12/(D/3e4)>1e13)
need("same with 1/r^2 tested only from 1 m: still short by 9 powers",4.5e12/(3e8/3/3e4)>1e9)

# 7. medium with energy and shift symmetry: hot is slow for long waves
res=[rotor(T,steps=4000) for T in(.05,1.0)]
print("     T, stiffness^(1/2), measured speed:",[(round(k,2),round(math.sqrt(u),3),round(v,3)) for k,c,u,v in res])
need("speed falls with temperature and follows the stiffness",res[1][3]<.94*res[0][3] and all(abs(v-math.sqrt(u))<.03 for k,c,u,v in res))

# 8. net light with exact curls has equal polarisations; the wave rule has a second kind of 'light cone'
m=0
for _ in range(500):
    h=2*np.sin(r.uniform(-np.pi,np.pi,3)/2); e=np.linalg.eigvalsh((h@h)*np.eye(3)-np.outer(h,h)); m=max(m,abs(e[1]-e[2]))
need("no polarisation splitting at any wavelength",m<1e-12)
g=lambda k:sum(np.cos(k))/3; k0=np.array([np.pi,0,0]); H=np.array([(g(k0+1e-3*e)+g(k0-1e-3*e)-2*g(k0))/1e-6 for e in np.eye(3)])
need("wave rule at the zone corner (pi,0,0): curvature signs +,-,-",H[0]>.3 and H[1]<-.3 and H[2]<-.3)
print("all as expected" if ok else "SOMETHING FAILED")
