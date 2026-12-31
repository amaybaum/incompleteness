"""X4: independent check of line B1. Own conventions, exact numbers u+v*sqrt2 with Fractions where it matters."""
import itertools, math, os, numpy as np
from fractions import Fraction as Fr
from scipy.optimize import linprog
import scipy.sparse as sp
ok=[]
def rep(n,v,c): ok.append(bool(c)); print(("ok   " if c else "FAIL ")+n,"|",v)
class R2:                                   # u + v sqrt2, exact
    __slots__=("u","v")
    def __init__(s,u,v=0): s.u=Fr(u); s.v=Fr(v)
    def __add__(s,o): o=o if isinstance(o,R2) else R2(o); return R2(s.u+o.u,s.v+o.v)
    __radd__=__add__
    def __mul__(s,o): o=o if isinstance(o,R2) else R2(o); return R2(s.u*o.u+2*s.v*o.v,s.u*o.v+s.v*o.u)
    __rmul__=__mul__
    def __neg__(s): return R2(-s.u,-s.v)
    def __sub__(s,o): return s+(-o if isinstance(o,R2) else R2(-o))
    def inv(s): n=s.u**2-2*s.v**2; return R2(s.u/n,-s.v/n)
    def __truediv__(s,o): return s*(o.inv() if isinstance(o,R2) else R2(1/Fr(o)))
    def sign(s):
        if s.u>=0 and s.v>=0: return int(s.u!=0 or s.v!=0)
        if s.u<=0 and s.v<=0: return -1
        d=s.u**2-2*s.v**2; return (1 if d>0 else -1)*(1 if s.u>0 else -1)
    def __eq__(s,o): o=o if isinstance(o,R2) else R2(o); return s.u==o.u and s.v==o.v
    def __float__(s): return float(s.u)+float(s.v)*2**.5
h=R2(0,Fr(1,2))                                                   # 1/sqrt2
Z=[[R2(1),R2(0)],[R2(0),R2(-1)]]; X=[[R2(0),R2(1)],[R2(1),R2(0)]]
def lin(a,P,b,Q): return [[a*P[i][j]+b*Q[i][j] for j in(0,1)] for i in(0,1)]
OB={'A':[Z,X],'D':[Z,X],'C':[Z,X],'B':[lin(h,Z,h,X),lin(h,Z,-h,X)]}
one=[[R2(1),R2(0)],[R2(0),R2(1)]]
def proj(M,s): return lin(R2(Fr(1,2)),one,R2(Fr(s,2)),M)
amp={(0,0,0,0):6,(0,0,1,1):7,(0,1,0,1):4,(0,1,1,0):8,(1,0,0,0):6,(1,0,0,1):2,(1,0,1,0):-2,(1,0,1,1):-6} # A D B C
S=(1,-1); PR={(l,y,s):proj(OB[l][y],s) for l in 'ADBC' for y in(0,1) for s in S}
def born(q):
    """chance: q = dict lab -> (question, answer +-1); the others are not asked. <psi|P|psi>/<psi|psi>"""
    P=[PR[l,q[l][0],q[l][1]] if l in q else one for l in 'ADBC']; t=R2(0)
    for i,ai in amp.items():
        for j,aj in amp.items():
            if any(P[k][i[k]][j[k]]==0 for k in range(4)): continue
            m=R2(ai*aj)
            for k in range(4): m=m*P[k][i[k]][j[k]]
            t=t+m
    return t/sum(a*a for a in amp.values())
for M in PR.values(): assert all(sum((M[i][k]*M[k][j] for k in(0,1)),R2(0))==M[i][j] and M[i][j]==M[j][i] for i in(0,1) for j in(0,1))
tB={(x,w,y,a,d,b):born({'A':(x,a),'D':(w,d),'B':(y,b)}) for x,w,y in itertools.product((0,1),repeat=3) for a,d,b in itertools.product(S,repeat=3)}
tC={(x,w,z,a,d,c):born({'A':(x,a),'D':(w,d),'C':(z,c)}) for x,w,z in itertools.product((0,1),repeat=3) for a,d,c in itertools.product(S,repeat=3)}
norm=all(sum((t[q+o] for o in itertools.product(S,repeat=3)),R2(0))==1 for t in(tB,tC) for q in itertools.product((0,1),repeat=3))
rep("Born tables: sum 1, none negative (exact)",f"smallest entries {min(map(float,tB.values())):.5f}, {min(map(float,tC.values())):.5f}",norm and all(v.sign()>=0 for t in(tB,tC) for v in t.values()))
f=os.path.join(os.path.dirname(os.path.abspath(__file__)),'lean_table.txt')
L=[l.split() for l in open(f) if l[:2] in('B ','C ')]; bad=0
for l in L:                                 # printed by Lean from numB, numC: kind x w y a d b re im
    k=tuple(int(t) for t in l[1:4])+tuple(1 if t=='1' else -1 for t in l[4:7]); u,v=int(l[7]),int(l[8])
    n=3920 if l[0]=='B' else 1960; bad+=not ((tB if l[0]=='B' else tC)[k]==R2(Fr(u,n),Fr(v,n)))
rep("numB/3920 and numC/1960 of the Lean file equal my tables, entry by entry",f"{len(L)} entries, {bad} different",len(L)==128 and bad==0)
def E(t,q,g): return sum((t[q+o]*g(*o) for o in itertools.product(S,repeat=3)),R2(0))
q=(E(tB,(1,0,0),lambda a,d,b:(1+d)*a*b)+E(tB,(1,0,1),lambda a,d,b:(1+d)*a*b)+E(tC,(1,0,0),lambda a,d,c:2*(1+d)*a*c)
  +E(tB,(0,1,0),lambda a,d,b:(1+a)*d*b)-E(tB,(0,1,1),lambda a,d,b:(1+a)*d*b)+E(tC,(0,1,1),lambda a,d,c:2*(1+a)*d*c)
  +E(tB,(0,0,0),lambda a,d,b:-3*a-3*d+a*d-b+a*d*b)+E(tB,(0,0,1),lambda a,d,b:d*b-a*b))
rep("quantum value of the sum, exact",f"{q.u}+{q.v} sqrt2 = {float(q):.6f}",q==R2(Fr(10864,3920),Fr(12928,3920)))
f1=all((1+d)*a*(b0+b1+2*c0)<=(1+d)*(2+(b0+b1)*c0) for a,d,b0,b1,c0 in itertools.product(S,repeat=5))
f2=all((1+a)*d*(b0-b1+2*c1)<=(1+a)*(2+(b0-b1)*c1) for a,d,b0,b1,c1 in itertools.product(S,repeat=5))
f3=max((1+d)*(2+(b0+b1)*c0)+(1+a)*(2+(b0-b1)*c1)+a*d-3*a-3*d-b0*(1-a*d)+b1*(d-a) for a,d,b0,b1,c0,c1 in itertools.product(S,repeat=6))
rep("bound 7: three pointwise facts, all sign choices",(f1,f2,f3),f1 and f2 and f3==7)
# ---------- linear programmes, own coding ------------------------------------------------------------------
PT=list(itertools.product(S,repeat=6)); CX=list(itertools.product((0,1),repeat=2)); NV=256
def col(ctx,test): i=CX.index(ctx); return [i*64+k for k,p in enumerate(PT) if test(p)]
TB=[]
for (x,w) in CX:
    for y in(0,1):
        for a,d,o in itertools.product(S,repeat=3):
            TB.append((col((x,w),lambda p:p[0]==a and p[1]==d and p[2+y]==o),float(tB[x,w,y,a,d,o])))
            TB.append((col((x,w),lambda p:p[0]==a and p[1]==d and p[4+y]==o),float(tC[x,w,y,a,d,o])))
PAIRS=[(who,y,z) for who in(0,1) for y in(0,1) for z in(0,1)]
n=NV+2*64+2; A=[];b=[];U=[];iE=n-2;iV=n-1; k=NV
for c,p in TB:                                # all chances of (a,d,b_y) and (a,d,c_z) = v*quantum + (1-v)/8
    r=np.zeros(n); r[c]=1; r[iV]=-(p-1/8); A.append(r); b.append(1/8)
for who,y,z in PAIRS:                         # who=0: A's question changes, seen by D,B,C
    ctx=(1,0) if who==0 else (0,1); u=np.zeros(n)
    for o in itertools.product(S,repeat=3):
        t=lambda p:(p[1-who],p[2+y],p[4+z])==o
        r=np.zeros(n); r[col(ctx,t)]+=1; r[col((0,0),t)]-=1
        r[k]=-1; r[k+1]=1; u[k]=u[k+1]=.5; k+=2; A.append(r); b.append(0)
    u[iE]=-1; U.append(u)
A=sp.csr_matrix(np.array(A)); U=sp.csr_matrix(np.array(U))
def least(v=None):
    c=np.zeros(n); bd=[(0,None)]*n
    if v is None: c[iV]=-1; bd[iE]=(0,0); bd[iV]=(0,1)
    else: c[iE]=1; bd[iV]=(v,v)
    return linprog(c,A_eq=A,b_eq=b,A_ub=U,b_ub=np.zeros(U.shape[0]),bounds=bd,method='highs').fun
e1=least(1.0); rep("least signal (total variation) with the exact table = (sum-7)/16, so the Lean bound is attained",(round(e1,7),round((float(q)-7)/16,7)),abs(e1-(float(q)-7)/16)<1e-7)
s0=-least(); rep("largest share of the state with silence",f"{s0:.5f} (7/7.43545={7/float(q):.5f}); noise {1-s0:.4f}",abs(s0-7/float(q))<1e-6)
tv=[(v,round(least(v),5),round(max(0,(v*float(q)-7)/16),5)) for v in(.99,.98,.96,.95,.94)]
rep("least signal with white noise: (share, LP, Lean bound (sum-7)/16)",tv,all(x>=y-1e-5 for _,x,y in tv) and tv[-1][1]<1e-6)
nr=lambda d,z=1.645: math.ceil((2*z)**2*.25/d**2)
rep("runs to tell x=0 from x=1, 5 % error each way, at most; one guess is right with chance",f"{nr(.025)} at 1/40, {nr(e1)} at {e1:.4f}; {.5+e1/2:.4f}",4000<nr(.025)<4500)
# ---------- a cellular law that meets every place hypothesis of must_signal ----------------------------------
"""Line of cells, reach 1. Cell = (table l, news of x, news of w, own question). l = answers (a,d,b0,b1,c0,c1) for each (x,w), the
same in all cells of the start. News spreads one cell per tick. A, D at cell 0, tick 0. B at -L, C at +L ask at tick L+2 or 4L."""
def step(s):
    n=len(s); g=lambda i,k:s[i][k] if 0<=i<n else None; o=[]
    for i in range(n):
        f=lambda k:next((v for v in(g(i,k),g(i-1,k),g(i+1,k)) if v is not None),None)
        o.append((s[i][0],f(1),f(2),s[i][3]))
    return o
def world(l,L,x,w,by,cz,tb,tc):
    m=2*L+2; s=[(l,None,None,None)]*(2*m+1); rec={}
    for t in range(4*L+1):
        if t: s=step(s)
        if t==0: s[m]=(l,x,w,None); rec['a'],rec['d']=l[x,w][0],l[x,w][1]
        for nm,pos,qq,tq,o in(('b',m-L,by,tb,2),('c',m+L,cz,tc,4)):
            if t==tq: s[pos]=s[pos][:3]+(qq,); rec[nm]=s[pos][0][s[pos][1],s[pos][2]][o+qq]
    return rec
def weights(x,w):                            # chance of (a,d,b0,b1,c0,c1): given a,d everything independent, right pairs
    r={}
    for a,d in itertools.product(S,repeat=2):
        m=tB[x,w,0,a,d,1]+tB[x,w,0,a,d,-1]
        if m==0: continue
        for b0,b1,c0,c1 in itertools.product(S,repeat=4):
            r[a,d,b0,b1,c0,c1]=tB[x,w,0,a,d,b0]*tB[x,w,1,a,d,b1]/m*tC[x,w,0,a,d,c0]/m*tC[x,w,1,a,d,c1]/m
    return r
good=True; Lw=3; T3={}; early,late=Lw+2,4*Lw
for x,w in CX:
    W=weights(x,w)
    for by,cz,tb,tc in [(y,0,early,late) for y in(0,1)]+[(0,z,late,early) for z in(0,1)]+[(y,z,early,early) for y in(0,1) for z in(0,1)]:
        tot={}
        for p,wt in W.items():
            r=world({c:p for c in CX},Lw,x,w,by,cz,tb,tc); k=(r['a'],r['d'],r['b'],r['c']); tot[k]=tot.get(k,R2(0))+wt
        mb={}; mc={}
        for (a,d,b_,c),v in tot.items(): mb[a,d,b_]=mb.get((a,d,b_),R2(0))+v; mc[a,d,c]=mc.get((a,d,c),R2(0))+v
        if tb==early: good&=all(tB[(x,w,by)+o]==mb.get(o,0) for o in itertools.product(S,repeat=3))
        if tc==early: good&=all(tC[(x,w,cz)+o]==mc.get(o,0) for o in itertools.product(S,repeat=3))
        if tb==tc: T3[x,w,by,cz]=tot
rep("cellular law, reach 1: exact quantum tables A,D,B with C late and A,D,C with B late",good,good)
def marg(t,who):
    r={}
    for k,v in t.items(): kk=(k[1-who],)+k[2:]; r[kk]=r.get(kk,0)+float(v)
    return r
def sgn(who): c=(1,0) if who==0 else (0,1); return max(sum(abs(marg(T3[c+(y,z)],who).get(o,0)-marg(T3[0,0,y,z],who).get(o,0)) for o in itertools.product(S,repeat=3))/2 for y in(0,1) for z in(0,1))
rep("   its signal when both ask early (A's question, D's question)",(round(sgn(0),4),round(sgn(1),4)),max(sgn(0),sgn(1))>1/40)
# ---------- is the signal faster than matter? exact bookkeeping on a line, hidden speed 1 ---------------
def fast(u,beta,dl=Fr(1,10**6)):
    """A at 0 (time 0), D at 1 (time 1), B,C at beta within dl, asked as soon as news of A and D is there. The question of A is read off at
    D's place, that of D at A's place. True if both readings end before ordinary matter of speed u could bring the question."""
    tb=max(beta,1+(1-beta))+dl
    return max(Fr(1),tb+(1-beta+dl)/u) < 1/u and tb+(beta+dl)/u < 1+1/u
g=lambda be:max([Fr(k,1000) for k in range(1,1000) if fast(Fr(k,1000),be)],default=0)
lim=[(str(be),float(g(be)),round(float(be/(2-be)),4)) for be in(Fr(1,2),Fr(3,4),Fr(9,10),Fr(99,100))]
rep("largest ordinary speed / hidden speed, B,C at share beta of the way A to D; formula beta/(2-beta)",lim,all(abs(x-y)<.002 for _,x,y in lim))
# ---------- safe families ------------------------------------------------------------------------------------
rng=np.random.default_rng(1); w2=0
I2=np.eye(2);sx=np.array([[0,1],[1,0]],complex);sy=np.array([[0,-1j],[1j,0]]);sz=np.diag([1,-1]).astype(complex)
def ro(): v=rng.normal(size=3); v/=np.linalg.norm(v); return v[0]*sx+v[1]*sy+v[2]*sz
for _ in range(200):
    v=rng.normal(size=4)+1j*rng.normal(size=4); v/=np.linalg.norm(v); O=ro()
    for s in S:
        lone=(v.conj()@np.kron((I2+s*O)/2,I2)@v).real; Q=ro()
        w2=max(w2,abs(sum((v.conj()@np.kron((I2+s*O)/2,(I2+t*Q)/2)@v).real for t in S)-lone))
rep("two labs, any state: connected and unconnected runs have the same single chances (so silent)",f"largest change {w2:.1e}",w2<1e-12)
Pa=[sx,sy,sz]; st=set(); nl=0; DET=np.array([np.outer((1,)+a,(1,)+c).ravel() for a in itertools.product(S,repeat=3) for c in itertools.product(S,repeat=3)]).T
G1=[np.kron(a,c) for a in[I2]+Pa for c in[I2]+Pa][1:]
for g1,g2 in itertools.combinations(G1,2):
    if abs(g1@g2-g2@g1).max()>1e-9: continue
    for s,t in itertools.product(S,repeat=2):
        r=(np.eye(4)+s*g1)@(np.eye(4)+t*g2)/4; T=np.array([[np.trace(r @ np.kron(a,c)).real for c in[I2]+Pa] for a in[I2]+Pa]).round(6)+0.
        if T.tobytes() in st: continue
        st.add(T.tobytes()); nl+=linprog(np.zeros(64),A_eq=DET,b_eq=T.ravel(),bounds=(0,None),method='highs').status!=0
rep("two-qubit stabiliser states with a nonlocal Pauli table",f"{nl} of {len(st)}",nl==0 and len(st)==60)
gz=np.zeros(8,complex); gz[0]=gz[7]=2**-.5; ev=lambda a,b,c:(gz.conj()@np.kron(np.kron(a,b),c)@gz).real
mq=ev(sx,sx,sx)-ev(sx,sy,sy)-ev(sy,sx,sy)-ev(sy,sy,sx); mc_=max(a*b_*c-a*e*g_-d*b_*g_-d*e*c for a,b_,c,d,e,g_ in itertools.product(S,repeat=6))
prs=[ev(a,b_,I2) for a in(sx,sy) for b_ in(sx,sy)]+[ev(a,I2,b_) for a in(sx,sy) for b_ in(sx,sy)]+[ev(a,I2,I2) for a in(sx,sy)]
rep("GHZ (questions X, Y), three labs mutually out of reach: quantum, best definite answers; largest pair correlation",(round(mq,9),mc_,max(map(abs,prs))),abs(mq-4)<1e-9 and mc_==2 and max(map(abs,prs))<1e-12)
# ---------- the lattice of the papers: reach / wave speed in direction n = sqrt3/|n|_1 --------------------------
v=np.random.default_rng(2).normal(size=(400000,3)); v/=np.linalg.norm(v,axis=1)[:,None]; r=3**.5/abs(v).sum(1)
rep("reach / wave speed over directions: least, mean, largest",tuple(float(t) for t in np.round([r.min(),r.mean(),r.max()],3)),1-1e-9<=r.min()<1.01 and 1.72<r.max()<=3**.5+1e-9)
rep("   share of directions out of reach for distance/(c x duration) = 1.02, 1.1, 1.2, 1.5, 1.7321",[round(float((r<k).mean()),3) for k in(1.02,1.1,1.2,1.5,1.7321)],True)
be=.00123; k=3**.5; rep("   sqrt3 seen from a laboratory moving at 370 km/s in the lattice",round((k+be)/(1+k*be),4),abs((k+be)/(1+k*be)-k)<.003)
print("all as expected" if all(ok) else "PROBLEM")
