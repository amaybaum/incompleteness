"""World W (pair law) and world T (list law). Deterministic given the hidden digits. Exact arithmetic."""
import itertools
from fractions import Fraction as F
AX=[(s*5 if i==0 else 0,s*5 if i==1 else 0,s*5 if i==2 else 0) for i in range(3) for s in (1,-1)]
TILT=sorted({tuple(q) for p in itertools.permutations((3,4,0)) for sg in itertools.product((1,-1),repeat=3) for q in [[a*b for a,b in zip(p,sg)]]})
L=AX+TILT                                   # 30 directions, unit 1/5
def det(m): return (m[0][0]*(m[1][1]*m[2][2]-m[1][2]*m[2][1])-m[0][1]*(m[1][0]*m[2][2]-m[1][2]*m[2][0])+m[0][2]*(m[1][0]*m[2][1]-m[1][1]*m[2][0]))
REL=[]                                      # 24 relations: signed permutations with det -1
for p in itertools.permutations(range(3)):
    for s in itertools.product((1,-1),repeat=3):
        m=tuple(tuple(s[i] if p[i]==j else 0 for j in range(3)) for i in range(3))
        if det(m)==-1: REL.append(m)
mul=lambda a,b: tuple(tuple(sum(a[i][k]*b[k][j] for k in range(3)) for j in range(3)) for i in range(3))
tr=lambda a: tuple(zip(*a))
app=lambda a,v: tuple(sum(a[i][k]*v[k] for k in range(3)) for i in range(3))
dot=lambda a,b: sum(x*y for x,y in zip(a,b))
neg=lambda v: tuple(-x for x in v)
V=[((1,0,0),(0,1,0),(0,0,1)),((1,0,0),(0,-1,0),(0,0,-1)),((-1,0,0),(0,1,0),(0,0,-1)),((-1,0,0),(0,-1,0),(0,0,1))]
def basis(h): return [mul(h,v) for v in V]  # the four relations that one comparison tells apart
BASES=[]
for r in REL:
    b=frozenset(basis(r))
    if b not in BASES: BASES.append(b)
BASES=[sorted(b) for b in BASES]            # 6 comparisons
# content of a carrier: ('d',direction) or ('l',relation,partner);  relation as seen from the carrier: E(own a, partner b)=a.T b
def single(w,i,n,u):
    """question n on carrier i, digit u in 0..99; returns record +-1"""
    c=w[i]
    k = 50 if c[0]=='l' else 50+2*dot(c[1],n)        # number of digits that give +
    o = 1 if u<k else -1
    nn = n if o>0 else neg(n)
    if c[0]=='l': w[c[2]]=('d',app(tr(c[1]),nn))     # far act, no delay
    w[i]=('d',nn); return o
def compare(w,i,j,b,u):
    """comparison number b of carriers i,j in one place; record 0..3"""
    c,e=w[i],w[j]; B=BASES[b]
    if c[0]=='l' and c[2]==j: ks=[25*(1+dot(sum(map(list,c[1]),[]),sum(map(list,t),[]))) for t in B]
    elif c[0]=='d' and e[0]=='d': ks=[25+dot(c[1],app(t,e[1])) for t in B]
    else: ks=[25]*4
    v=0
    while u>=ks[v]: u-=ks[v]; v+=1
    t=B[v]
    if not (c[0]=='l' and c[2]==j):
        if c[0]=='l' and e[0]=='l':
            p,q=c[2],e[2]; r=mul(mul(tr(c[1]),t),e[1])        # partner p to partner q
            w[p]=('l',r,q); w[q]=('l',tr(r),p)
        elif c[0]=='l': w[c[2]]=('d',app(tr(c[1]),app(t,e[1])))
        elif e[0]=='l': w[e[2]]=('d',app(tr(e[1]),app(tr(t),c[1])))
    w[i]=('l',t,j); w[j]=('l',tr(t),i); return v
def act(w,op,u): return single(w,op[1],op[2],u) if op[0]=='s' else compare(w,op[1],op[2],op[3],u)
def table(w,ops):
    """all digits, all records: {records: chance}, every run counted"""
    out={}
    def go(w,k,p,rec):
        if k==len(ops): out[rec]=out.get(rec,0)+p; return
        op=ops[k](rec) if callable(ops[k]) else ops[k]
        br={}
        for u in range(100):
            x=dict(w); o=act(x,op,u); br.setdefault(o,[0,x]); br[o][0]+=1
        for o,(n,x) in br.items(): go(x,k+1,p*F(n,100),rec+(o,))
    go(dict(w),0,F(1),()); return out
# ---------------- world T: list of Pauli relations -------------------
# Pauli letters 0=I 1=X 2=Y 3=Z ; product phase in powers of i
PH={(1,2):1,(2,3):1,(3,1):1,(2,1):3,(3,2):3,(1,3):3}
def pm(a,b): return (0 if a==b else a if b==0 else b if a==0 else 6-a-b), PH.get((a,b),0)
class T:
    """rows: one letter per carrier and row, a sign per row; helper rows find the products."""
    def __init__(s,n):
        s.n=n; s.S=[[3 if i==j else 0 for j in range(n)] for i in range(n)]; s.sg=[0]*n
        s.D=[[1 if i==j else 0 for j in range(n)] for i in range(n)]
    def copy(s):
        t=T.__new__(T); t.n=s.n; t.S=[r[:] for r in s.S]; t.D=[r[:] for r in s.D]; t.sg=s.sg[:]; return t
    def anti(s,r,P): return sum(1 for j,p in P.items() if r[j] and r[j]!=p)%2
    def test(s,P,u):
        """P={carrier:letter}; u fresh fair digit; returns (record 0/1, digit used?)"""
        n=s.n; full=[P.get(j,0) for j in range(n)]
        A=[g for g in range(n) if s.anti(s.S[g],P)]
        if A:
            g=A[0]; old=s.S[g][:]; osg=s.sg[g]
            for h in A[1:]:
                ph=0; row=[]
                for j in range(n):
                    c,p=pm(s.S[h][j],old[j]); row.append(c); ph+=p
                s.S[h]=row; s.sg[h]=(s.sg[h]+osg+(ph%4)//2)%2
            for h in range(n):
                if h!=g and s.anti(s.D[h],P): s.D[h]=[pm(a,b)[0] for a,b in zip(s.D[h],old)]
            s.D[g]=old; s.S[g]=full; s.sg[g]=u; return u,True
        row=[0]*n; ph=0
        for g in range(n):
            if s.anti(s.D[g],P):
                ph+=2*s.sg[g]
                for j in range(n):
                    row[j],p=pm(row[j],s.S[g][j]); ph+=p
        assert row==full; return (ph%4)//2,False
