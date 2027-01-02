"""AX: independent recount of A2's key numbers, and new checks. Exact fractions except where 'numerical' is printed. Shares no code with A2.
Directions 0,60,120 are numbered 0,1,2; a pattern x=(x0,x1,x2) lists the answers a content would give (1 = yes)."""
from fractions import Fraction as F
from itertools import product,combinations
import math,random
CH=[[F(0),F(1,4),F(3,4)],[F(1,4),F(0),F(1,4)],[F(3,4),F(1,4),F(0)]]
PAT=list(product((0,1),repeat=3))
def lp(A,b,c,eps=0):
    """min c.x, A x = b, x>=0 (two phases, Bland's rule); exact if eps=0 and entries are fractions. None if impossible."""
    m,n=len(A),len(A[0]); T=[]
    for i in range(m):
        s=-1 if b[i]<0 else 1; T.append([s*v for v in A[i]]+[s*b[i]]); 
    B=[None]*m; cost1=[-sum(T[i][j] for i in range(m)) for j in range(n)]+[-sum(T[i][n] for i in range(m))]
    def pivot(r,j,rows):
        p=T[r][j]; T[r]=[v/p for v in T[r]]
        for R in rows:
            if R is not T[r] and R[j]!=0:
                f=R[j]; R[:]=[u-f*v for u,v in zip(R,T[r])]
        B[r]=j
    def go(z,other):
        while True:
            j=next((j for j in range(n) if z[j]<-eps),None)
            if j is None: return
            best=None
            for i in range(m):
                if T[i][j]>eps:
                    q=(T[i][n]/T[i][j],B[i] if B[i] is not None else -1,i)
                    if best is None or q<best: best=q
            pivot(best[2],j,T+[z]+other)
    c2=list(c)+[0*b[0]]; go(cost1,[c2])
    if abs(cost1[n])>(eps*1000 if eps else 0): return None
    for i in range(m):                      # drive artificial variables out
        if B[i] is None:
            j=next((j for j in range(n) if abs(T[i][j])>eps),None)
            if j is not None: pivot(i,j,T+[c2])
    go(c2,[]); return -c2[n]

def system(ch,note,npat=PAT,N=3):
    """variables: nu_i(x) for x in patterns (spread after an unused reading i, which repeats), then M(a,x), slack.  M >= nu_i placed at note a=x_i.
    note: None (no note) | 'even' (note's two values equally likely in M) | 'each' (note independent of every single answer) | 'free' (independent of contents)"""
    K=len(npat); notes=(0,) if note is None else (0,1); nm=K*len(notes); nv=N*K+nm+N*K
    A=[];b=[]
    def row(d,r): v=[F(0)]*nv if isinstance(ch[0][1],F) else [0.0]*nv; \
        [v.__setitem__(k,v[k]+w) for k,w in d]; A.append(v); b.append(r)
    for i in range(N):
        for s in (0,1):
            idx=[k for k,x in enumerate(npat) if x[i]==s]
            row([(i*K+k,1) for k in idx],ch[0][0]+F(1,2) if isinstance(ch[0][1],F) else .5)
            for j in range(N):
                if j!=i: row([(i*K+k,1) for k in idx if npat[k][j]!=s],ch[i][j]/2)
    for i in range(N):
        for k,x in enumerate(npat):
            a=0 if note is None else x[i]
            row([(N*K+a*K+k,1),(i*K+k,-1),(N*K+nm+i*K+k,-1)],0*ch[0][0])
    z=0*ch[0][0]
    if note=='even': row([(N*K+k,1) for k in range(K)]+[(N*K+K+k,-1) for k in range(K)],z)
    if note=='each':
        for j in range(N):
            for c in (0,1): row([(N*K+k,1) for k,x in enumerate(npat) if x[j]==c]+[(N*K+K+k,-1) for k,x in enumerate(npat) if x[j]==c],z)
        for a in (0,1):
            for j in range(N): row([(N*K+a*K+k,1 if x[j] else -1) for k,x in enumerate(npat)],z)
    if note=='free':
        for k in range(K): row([(N*K+k,1),(N*K+K+k,-1)],z)
    c=[z]*nv
    for k in range(nm): c[N*K+k]=1+z
    return A,b,c
def qt(N): return [[math.sin(math.pi*(i-j)/(2*N))**2 for j in range(N)] for i in range(N)]
Q3=[[math.sin(math.pi*(i-j)/8)**2 for j in range(3)] for i in range(3)]

print("1. LEAST FACTOR between start and balance, by linear programme over all spreads on answer patterns")
for name,ch,eps in (("0,60,120 (exact)",CH,0),("0,45,90 (numerical)",Q3,1e-10)):
    r=[lp(*system(ch,n),eps) for n in (None,'even','each','free')]
    print(f"   {name}: no note {r[0] if not eps else round(r[0],4)}; with a yes/no note: note only EVEN in the balance {r[1] if not eps else round(r[1],4)}; note independent of each single answer {r[2] if not eps else round(r[2],4)}; note independent of the contents {r[3] if not eps else round(r[3],4)}")
bits=[[F(0)]*3 for _ in range(3)]
print("   one ordinary bit (all readings the same) with an independent note:",lp(*system(bits,'free')),"- quantum theory, body half/half, one pure blank spin as note: 2, since rho = I/2 x |0><0| <= 2 (I/4)")
print("   directions 180/N apart, N=3,4,5:",[round(lp(*system(qt(N),None,list(product((0,1),repeat=N)),N),1e-10),4) for N in (3,4,5)],"(numerical; A2: 1.5, 1.4142, 1.4271)")

print("2. A START NEEDN'T LEAVE ANY PART OF THE BALANCE EMPTY: six arcs, after an unused reading along 0")
SIX=[(1,1,0),(1,1,1),(0,1,1),(0,0,1),(0,0,0),(1,0,0)]; yes=lambda d,c:SIX[c][d]     # arc c at 60c degrees
up={0:0,1:1,2:2}
def after(c0): return [F(1,2) if c==c0%6 else F(1,4) if (c-c0)%6 in (1,5) else F(0) for c in range(6)]
LAB={}                                                                                 # label of a prepared 'yes along d': the arc whose neighbourhood says yes
for d in range(3): LAB[d]=next(c for c in range(6) if all(yes(d,(c+e)%6) for e in (-1,0,1)))
nu=[[(u+v)/2 for u,v in zip(after(LAB[d]),after(LAB[d]+3))] for d in range(3)]
tv=lambda p,q:sum(abs(u-v) for u,v in zip(p,q))/2
ev=[F(1,6)]*6
print("   spread",[str(v) for v in nu[0]],": largest share over balance",max(nu[0])*6,"; part of the balance it fills: all of it")
print("   chances right:",all(sum(after(LAB[i])[c]*(1-yes(j,c)) for c in range(6))==CH[i][j] for i in range(3) for j in range(3)),"; distances between the three:",[str(tv(nu[i],nu[j])) for i,j in ((0,1),(0,2),(1,2))],"; each from even:",[str(tv(n,ev)) for n in nu],"; bound 2*excess/3 =",F(2,3)*F(1,4))

print("3. HOW MANY CONTENTS, answers read off: which sets of answer patterns can carry the chances at all")
def can(S):
    for i in range(3):
        for s in (0,1):
            X=[x for x in S if x[i]==s]
            if not X: return False
            A=[[F(1)]*len(X)]+[[F(x[j]!=s) for x in X] for j in range(3) if j!=i]; b=[F(1)]+[CH[i][j] for j in range(3) if j!=i]
            if lp(A,b,[F(0)]*len(X)) is None: return False
    return True
print("   possible sets by size:",{n:sum(can(S) for S in combinations(PAT,n)) for n in range(1,9)},"of",{n:math.comb(8,n) for n in range(1,9)})

print("4. COPIES WITH ONE COMMON SOURCE: two bodies with the SAME arc; read one along 60 and its copy along 120, once each")
d=[sum(n[c] for c in range(6) if yes(1,c)!=yes(2,c)) for n in nu]
print("   chance that the two answers differ, for the mixtures along 0,60,120:",[str(v) for v in d],"; gain",max(d)-min(d),"; one body alone: 0; the whole hidden distance:",tv(nu[0],nu[1]))
ind=[sum(n[c]*n[e] for c in range(6) for e in range(6) if yes(1,c)!=yes(2,e)) for n in nu]
print("   the same with two INDEPENDENT bodies:",[str(v) for v in ind])

print("5. SAME-MATTER WORLD, rebuilt")
off=(0,0,1,-1); tn=lambda y,s:y if s else ((y[0]+3)%6,y[1]); place=lambda b:(b[0]+off[b[1]])%6
near=lambda l,c:(c-l)%6 in (0,1,5)
def meet(x,y): s=near(y[0],place(x)); return tn(y,s),x,s
Bd=[(l,j) for l in range(6) for j in range(4)]
print("   one-to-one with note:",len({meet(x,y) for x in Bd for y in Bd})==576)
def fairm(l): return {(k,j):F(1,8) for k in (l,l+3) for j in range(4)}
def leftover(l,q,k):
    t=F(0)
    for x,w in fairm(l).items():
        for j in range(4):
            nb,left,s=meet(x,(q,j))
            for j2 in range(4): t+=w/16*(meet(left,(k,j2))[2]==s)
    return t
best=max(abs(leftover(a,q,k)-leftover(b,q,k)) for a in range(3) for b in range(3) for q in range(3) for k in range(3))
def asreader(l): return sum(w/4*F(1,4)*meet(meet((0,i),y)[0],(0,j))[2] for y,w in fairm(l).items() for i in range(4) for j in range(4))
print("   leftover read again, best difference:",best,"; used as reader, still yes:",[str(asreader(l)) for l in range(3)])
def seqs(mu,ds):
    st={(x,()):w for x,w in mu.items()}
    for q in ds:
        n={}
        for (x,r),w in st.items():
            for j in range(4):
                nb,_,s=meet(x,(q,j)); n[(nb,r+(s,))]=n.get((nb,r+(s,)),0)+w/4
        st=n
    o={}
    for (x,r),w in st.items(): o[r]=o.get(r,0)+w
    return o
print("   fresh readers, all rows of up to 3: mixtures alike:",all(seqs(fairm(0),d)==seqs(fairm(1),d)==seqs(fairm(2),d) for n in (1,2,3) for d in product(range(3),repeat=n)))

print("6. MOORE'S THEOREM 8 + ONE-TO-ONE: one single adaptive plan reads off the class of the START (random worlds)")
random.seed(7); P=2**31-1
def classes(n,acts):
    c=[0]*n
    while True:
        k={}; new=[k.setdefault((c[x],)+tuple((e[x],c[T[x]]) for e,T in acts),len(k)) for x in range(n)]
        if len(k)==len(set(c)): return c
        c=new
def split(a,b,c,acts):                       # shortest row that separates a and b
    todo=[(a,b,())]; seen={(a,b)}
    for x,y,w in todo:
        for i,(e,T) in enumerate(acts):
            if e[x]!=e[y]: return w+(i,)
            p=(T[x],T[y])
            if p not in seen: seen.add(p); todo.append((*p,w+(i,)))
def moore(n,acts):
    c=classes(n,acts); worst=0; ok=True
    def go(live,used):                       # live: start -> present contents, all with the same record so far
        nonlocal worst,ok
        xs=list(live)
        ws=[split(live[a],live[b],c,acts) for a in xs for b in xs if c[a]!=c[b]]
        if not ws: worst=max(worst,used); return
        if None in ws: ok=False; return
        w=min(ws,key=len)
        g={}
        for a in xs:
            z=live[a]; r=()
            for i in w: r+=(acts[i][0][z],); z=acts[i][1][z]
            g.setdefault(r,{})[a]=z
        for h in g.values(): go(h,used+len(w))
    go({x:x for x in range(n)},0); return ok,worst
def rank(rows):
    piv={}
    for v in rows:
        v=[a%P for a in v]
        for j in range(len(v)):
            if v[j]:
                if j in piv: f=v[j]; v=[(p-f*q)%P for p,q in zip(v,piv[j])]
                else: i=pow(v[j],P-2,P); piv[j]=[p*i%P for p in v]; break
    return len(piv)
def numbers(n,acts,chance):                  # dimension of accessible numbers; looks may be by chance (weights mod P)
    basis=[[1]*n]; piv={}; todo=[[1]*n]
    def add(v):
        v=[a%P for a in v]
        for j in range(n):
            if v[j]:
                if j in piv: f=v[j]; v=[(p-f*q)%P for p,q in zip(v,piv[j])]
                else: i=pow(v[j],P-2,P); piv[j]=[p*i%P for p in v]; return True
        return False
    add(todo[0])
    for f in todo:
        for e,T in acts:
            for w in (e,[(1-a)%P for a in e]):
                g=[w[x]*f[T[x]]%P for x in range(n)]
                if add(g): todo.append(g)
    return len(piv)
N=600; good=0; long=True; eq=0; eqc=0; some=0
for _ in range(N):
    n=random.randint(2,8); acts=[]
    for _ in range(random.randint(1,3)):
        T=list(range(n)); random.shuffle(T); acts.append(([random.randint(0,1) for _ in range(n)],T))
    o,w=moore(n,acts); good+=o; long&=w<=n*(n-1)//2; k=len(set(classes(n,acts))); eq+=numbers(n,acts,0)==k
    vals=[0,1,pow(2,P-2,P),pow(3,P-2,P)]
    ac=[([random.choice(vals) for _ in range(n)],T) for e,T in acts]; kc=len(set(classes(n,ac))); eqc+=numbers(n,ac,1)==kc; some+=kc<n
print(f"   {N} one-to-one worlds: start class found by one plan on one copy in {good}; always within n(n-1)/2 steps: {long}; accessible numbers = classes in {eq}")
print(f"   the same worlds with looks BY CHANCE (chances 0, 1/3, 1/2, 1), movement definite: accessible numbers = classes in {eqc} (worlds with twins: {some})")

print("7. QUANTUM CONTROL for no_erasure: body and device two spins, contents = the 60 stabiliser waves")
def norm(v):
    f=next(a for a in v if a!=0); v=[a*f.conjugate() for a in v]; m=max(abs(a) for a in v); return tuple(complex(round((a/m).real),round((a/m).imag)) for a in v)
def H(v,q): b=1<<q; return [v[i&~b]+(-1 if i&b else 1)*v[i|b] for i in range(4)]
def S(v,q): return [a*(1j if i>>q&1 else 1) for i,a in enumerate(v)]
def CX(v): return [v[i^((i&1)<<1)] for i in range(4)]
st={norm([1+0j,0,0,0])}; todo=list(st)
for v in todo:
    for g in (lambda v:H(v,0),lambda v:H(v,1),lambda v:S(v,0),lambda v:S(v,1),CX):
        u=norm(g(list(v)))
        if u not in st: st.add(u); todo.append(u)
def pauli(v,x,z):                            # <v|X^x Z^z|v> up to the phase making it hermitian, times 4/norm
    s=sum(v[i^x].conjugate()*(-1)**bin(i&z).count("1")*v[i] for i in range(4))*(1j)**bin(x&z).count("1")
    return round((s*4/sum(abs(a)**2 for a in v)).real)
def W(states): return [[pauli(v,x,z) for v in states] for x in range(4) for z in range(4)]
L=sorted(st,key=str); w=W(L); w2=W([norm(CX(list(v))) for v in L]); sq=[[a*b for a,b in zip(w[i],w[j])] for i in range(16) for j in range(i,16)]
print("   waves:",len(L),"; accessible numbers:",rank(w),"; after the contact (controlled flip) still the same space:",rank(w+w2)==rank(w),"; with products:",rank(w+sq))

print("8. ASKING BOTH WITHOUT SPOILING: quantum body, 0,45,90; the middle question asked with strength t, then k (numerical)")
def total(t): r=math.sqrt(1-t*t); return (1-t)*(math.sqrt(.5)/2+.5)+.25*(1-r)
bt=min((total(i/10000),i/10000) for i in range(10001))
print("   sum of departures from the four usual chances: sharp (t=1)",total(1),"; least",round(bt[0],4),"at t =",bt[1],"; bound (excess)",round(.5-2*math.sin(math.pi/8)**2,4))
