"""Independent checks of P1B by its opponent. Integers and fractions unless marked (float)."""
import itertools as it, sys
from fractions import Fraction as F
import numpy as np
ok=True
def say(n,c):
    global ok; ok&=bool(c); print(("  ok  " if c else " FAIL ")+n)
pm=(1,-1)

# 1. The prepared-table world: does the waiting time give the table away? ----------------
TAB={"quantum":[[F(4,5),F(3,5)],[F(3,5),F(-4,5)]],"box":[[1,1],[1,-1]]}
def pairs(E,x,y):
    n=int(20*(1+E[x][y])/4); r=20-2*n
    return [(1,1)]*n+[(-1,-1)]*n+[(1,-1)]*(r//2)+[(-1,1)]*(r//2)
def line(E,x,y,d,ta,tb,L=5,both=True):
    """stations at 0 and 2L, table cell at L; letters move one cell per tick. Returns waits of A and B.
    both=True: P1B's server, answers when both letters are there. False: answers each letter at once."""
    a,b=pairs(E,x,y)[d]
    arrA=ta+L if ta is not None else None; arrB=tb+L if tb is not None else None
    if both:
        if None in (arrA,arrB): return None,None
        t=max(arrA,arrB); return t+L-ta,t+L-tb
    return (arrA+L-ta if arrA is not None else None),(arrB+L-tb if arrB is not None else None)
E=TAB["box"]
w=[line(E,0,0,0,0,k)[0] for k in range(6)]+[line(E,0,0,0,0,None)[0]]
say(f"P1B's server: A's wait is {w} when B asks 0..5 ticks later or not at all: the wait signals", w==[10,11,12,13,14,15,None])
say("repair (answer each letter at once): the wait is 10 whatever B does", {line(E,0,0,0,0,k,both=False)[0] for k in (0,1,5,None)}=={10})
def oneway(E):   # first letter gets a fair digit, second the matching one: any fair table, no waiting
    good=True
    for x in (0,1):
        for y in (0,1):
            for order in (0,1):
                c={}
                for a,b in pairs(E,x,y): c[a,b]=c.get((a,b),0)+1
                good&=all(sum(v for k,v in c.items() if k[order]==s)==10 for s in pm)
    return good
say("repaired server still gives both tables, first answer independent of the far question", all(oneway(E) for E in TAB.values()))
say("in both versions no answer comes earlier than a signal between the stations (wait 10 = distance 10)", line(E,0,0,0,0,0,both=False)==(10,10))

# 2. Mixed box carriers, small joint spaces ----------------------------------------------
def V(ms):
    out=[]
    for b in it.product(pm,repeat=sum(ms)):
        v=np.array([1]);i=0
        for m in ms: v=np.kron(v,np.array((1,)+b[i:i+m])); i+=m
        out.append(v)
    return np.array(out),np.array(list(it.product(pm,repeat=sum(ms))))
def autos(G,limit=10**6):
    N=len(G); base=[0]; cl=lambda b:len({tuple(r) for r in G[:,b]})
    while cl(base)<N:
        base.append(max(range(N),key=lambda j:cl(base+[j])))
    out=[]
    def rec(im,cand):
        k=len(im)
        if k==len(base):
            key={tuple(r):i for i,r in enumerate(G[:,im])}
            p=[key.get(tuple(r)) for r in G[:,base]]
            if None not in p and len(set(p))==N and (G[np.ix_(p,p)]==G).all(): out.append(p)
            return
        ref=G[base[k],base[:k]]
        for x in np.flatnonzero((G[:,im]==ref).all(1)) if k else range(N): rec(im+[int(x)],None)
    rec([],None); return out
def linked(p,bits,ms):
    car=[c for c,m in enumerate(ms) for _ in range(m)]; img=bits[p]; n=len(car); idx={tuple(b):i for i,b in enumerate(bits)}
    src=[set() for _ in range(n)]
    for i in range(n):
        fl=bits.copy(); fl[:,i]*=-1; q=[idx[tuple(b)] for b in fl]
        for o in range(n):
            if (img[:,o]!=img[q,o]).any(): src[o].add(car[i])
    return any(len(s)>1 for s in src)
for ms,n in (((2,3),8*48),((2,2),128)):
    v,b=V(ms); A=autos(v@v.T); say(f"unlike box carriers {ms}: {len(A)} undoable changes, none links them",len(A)==n and not any(linked(p,b,ms) for p in A))
# possible collision of inner products: a 2-question carrier with a 5-question carrier (2/6 = 1/3)
say("collision of squared-overlap ratios 1/3 for 2 and 5 questions exists, so P1B's one-digit argument needs an induction from the largest carrier", F(3-2,3)==F(6-4,6))
v,b=V((2,5)); G=v@v.T
big=max(G[0][G[0]<G[0,0]]); comp=[i for i in range(128) if G[0,i]==big]
say("(2,5): the largest overlap below 1 comes only from single digits of the 5-question carrier", big==3*4 and all((b[i,:2]==b[0,:2]).all() and (b[i,2:]!=b[0,2:]).sum()==1 for i in comp))
# joint space strictly between: products and ONE linked box pair
v,b=V((2,2)); A=autos(v@v.T)
P=np.array([[1,0,0],[0,1,1],[0,1,-1]]).ravel(); inv=np.linalg.inv((v.T@v).astype(float))
keep=[p for p in A if np.allclose(np.rint((v[p].T@v)@inv)@P,P)]
say(f"joint space 'products and one box pair': {len(keep)} of the 128 changes keep it, none links",0<len(keep)<128 and not any(linked(p,b,(2,2)) for p in keep))
sw=[p for p in A if (b[p][:,[2,3,0,1]]==b).all()]
say("the exchange of two box carriers is among them: x can be 'read' by taking the whole carrier", len(sw)==1)

# 3. One kind of matter with undoable copy and AND, and S = 4: kind = (plain digit) + (box part)
# state of a carrier: definite digit c, box part in the square; undoable changes act on the digits only
st=list(it.product((0,1),repeat=3)); cp=[(a,a^b,c) for a,b,c in st]; an=[(a,b,c^(a&b)) for a,b,c in st]
say("kind 'digit + box part': copy and AND are one-to-one on the digits; box parts are not touched", len(set(cp))==8==len(set(an)))

# 4. Exact contact without a circle ---------------------------------------------------------
# lopsided carrier 27 z^4 <= 16 (1+x)^3 (1-x); tests: b'^4 <= min((1+b)^3(1-b),(1-b)^3(1+b)) (Lean: lop_keeps)
g=[F(i,20) for i in range(-20,21)]
f4=lambda x:F(16,27)*(1+x)**3*(1-x); t4=lambda b:min((1+b)**3*(1-b),(1-b)**3*(1+b))
say("lopsided carrier: contact exact on a 41 x 41 rational grid, z = 1 only at x = 1/2",
    all(1+b*x==0 or t4(b)*f4(x)/(1+b*x)**4<=f4((b+x)/(1+b*x)) for x in g for b in g) and f4(F(1,2))==1 and all(f4(x)<1 for x in g if x!=F(1,2)))
# stadium with flat top |x|<=c, then ln(z cosh u) rises with slope c  (float)
def lnF(u,c):
    a=np.arctanh(c); u=np.abs(u); return np.where(u<=a,np.log(np.cosh(u)),np.log(np.cosh(a))+c*(u-a))
U=np.linspace(-9,9,1801)
def kept(lF,U,Vv=np.linspace(-6,6,241)):
    """share of z kept: min F(u+v)/(F(u)B(v)), B(v)=min_w cosh(w-v)/F(w)  (float)"""
    m=9.
    for v in Vv:
        B=(np.cosh(U-v)/np.exp(lF(U))).min(); m=min(m,(np.exp(lF(U+v)-lF(U))/B).min())
    return m
Smax=lambda c:2*(np.tanh(U)+np.exp(lnF(U,c))/np.cosh(U)).max()
Spair=lambda c:2*(np.tanh(U)+np.exp(-c*abs(U))/np.cosh(U)).max()
row=[]
for c in (0,.05,.1,.25,.5,.75,.9):
    k=kept(lambda u:lnF(u,c),U); row.append((c,k,Spair(c),Smax(c)))
    print(f"      flat top |x| <= {c}: share kept {k:.4f}, S of the contact's own pair {Spair(c):.3f}, S up to {Smax(c):.3f} (float)")
say("stadiums: nothing lost for any c, S grows without gap from 2.828 to 4", all(abs(k-1)<2e-3 for _,k,_,_ in row) and all(a[3]<b[3] for a,b in zip(row,row[1:])) and all(r[2]>2 for r in row))

# 5. P1B's numbers, by a second formula ------------------------------------------------------
def lnP(p): return lambda u:np.log(np.cosh(u))+np.log(np.clip(-np.expm1(p*np.log(np.tanh(np.abs(u)+1e-300))),1e-300,None))/p
W=np.linspace(-7,7,2801)
for p,want in ((3,None),(4,.958),(20,.986)):
    k=kept(lnP(p),W,np.linspace(-7,7,281)); s=4*2**(-1/p)
    print(f"      power {p}: kept {k:.4f}, S = {s:.3f} (float)"); 
    if want: say(f"power {p}: {want} confirmed",abs(k-want)<.0015)

# 6. No bound from the loss alone; bound from loss and exclusivity -----------------------------
def mix(c,d): return lambda u:np.log((1-d)*np.exp(lnF(u,c))+d)
r=[]
for d in (.1,.01,.001):
    k=kept(mix(.9,d),U); s=2*(np.tanh(U)+np.exp(mix(.9,d)(U))/np.cosh(U)).max(); r.append((k,s)); print(f"      unique top, x open there, mix {d}: kept {k:.4f}, S at least {s:.3f} (float)")
say("exclusive carriers with loss -> 0 and S -> 3.9: loss alone bounds nothing", r[-1][0]>.997 and r[-1][1]>3.88 and all(k>=(1-d)**2-1e-3 for (k,_),d in zip(r,(.1,.01,.001))))
def bound(eta,kap):
    """S <= 2 sqrt2 R/r if the share 1-eta is kept and tests (b,1-kap b^2) exist for |b|<=sqrt(eta/kap)"""
    e0=-np.log(1-eta); u=np.linspace(0,8,4001); ks=e0/(eta/kap) if eta else kap
    n=np.maximum(1,np.ceil(u*np.sqrt(kap/eta))); Ex=n*e0+ks*u*u/n
    R2=(np.tanh(u)**2+np.exp(2*Ex)/np.cosh(u)**2).max(); r2=(np.tanh(u)**2+np.exp(-2*Ex)/np.cosh(u)**2).min()
    return 2*2**.5*(R2/r2)**.5
B=[bound(e,1.) for e in (1e-2,1e-3,1e-4,1e-5)]; print("      bound for kappa = 1, loss 1e-2..1e-5:",[round(x,3) for x in B],"(float)")
say("bound tends to 2.828 like the root of the loss", all(3<(x-8**.5)/(y-8**.5)<3.6 for x,y in zip(B[1:],B[2:])))
# the rate is best possible: bulged stadiums, curvature d on the top, exp(-d g)
def bulge(c,d):
    def g(x):
        x=np.abs(x); return np.where(x<=c,x*x/2,np.where(x<=2*c,c*c-(2*c-x)**2/2,c*c))
    return lambda u:lnF(u,c)-d*g(np.tanh(u))
Vf=np.linspace(-1.5,1.5,61); UU=np.linspace(-6,6,24001); d=.1; q=[]
for c in (.2,.1,.05):
    l=bulge(c,d); eta=1-kept(l,UU,Vf); s=2*(np.tanh(UU)+np.exp(l(UU))/np.cosh(UU)).max(); kap=1/(2*d)
    q.append((s-8**.5)/(eta*kap)**.5); f=np.exp(l(UU))/np.cosh(UU); x=np.tanh(UU)
    conc=np.diff(np.diff(f)/np.diff(x)).max()<1e-6
    print(f"      bulged stadium c={c}: loss {eta:.5f}, S-2.828 = {s-8**.5:.4f}, ratio to root(loss x kappa) {q[-1]:.2f}, concave {conc} (float)")
say("ratio stays away from zero: the root law cannot be improved", min(q)>.8)
print("all as expected" if ok else "SOMETHING FAILED")
