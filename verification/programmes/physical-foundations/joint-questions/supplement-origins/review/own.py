"""SX: independent recount. Shares no code with supp.py."""
from itertools import product, permutations
from fractions import Fraction as F
from collections import Counter
import sys
# --- S1: linear contacts as matrices acting on spanning sets; spread = span (start q=0). Key = reduced basis.
def rref(rows,d):
    rows=[list(r) for r in rows]; out=[]; n=len(rows[0])
    for c in range(n):
        k=next((i for i,r in enumerate(rows) if r[c]%d),None)
        if k is None: continue
        r=rows.pop(k); inv=pow(r[c],-1,d); r=[x*inv%d for x in r]
        rows=[[(x-a[c]*y)%d for x,y in zip(a,r)] for a in rows]; out=[[(x-a[c]*y)%d for x,y in zip(a,r)] for a in out]+[r]
    return tuple(map(tuple,out))
def turn(v,i,d): w=list(v); w[2*i],w[2*i+1]=v[2*i+1],-v[2*i]%d; return w
def read(v,i,j,d): w=list(v); w[2*j]=(v[2*j]+v[2*i])%d; w[2*i+1]=(v[2*i+1]-v[2*j+1])%d; return w
for d in (2,3):
  for n in (2,3):
    s=rref([[int(k==2*i+1) for k in range(2*n)] for i in range(n)],d); seen={s}; todo=[s]; low=9
    while todo:
        S=todo.pop()
        low=min([low]+[len(rref([(v[2*i],v[2*i+1]) for v in S],d)) for i in range(n)])
        for T in [rref([turn(v,i,d) for v in S],d) for i in range(n)]+[rref([read(v,i,j,d) for v in S],d) for i,j in permutations(range(n),2)]:
            if T not in seen: seen.add(T); todo.append(T)
    print('S1 values',d,'bodies',n,'spreads',len(seen),'best guess of (q,p) = 1/',d**low)
def C(v,i,j,k,d):
    w=list(v); w[2*k]=(v[2*k]+v[2*i]*v[2*j])%d; w[2*i+1]=(v[2*i+1]-v[2*j]*v[2*k+1])%d; w[2*j+1]=(v[2*j+1]-v[2*i]*v[2*k+1])%d; return w
S=[(0,a,0,b,0,c) for a,b,c in product(range(3),repeat=3)]
for st in ('T0','R01','C012','C021','R10','R01','C012'):
    x=[int(c) for c in st[1:]]; S=[tuple(turn(v,*x,3) if st[0]=='T' else read(v,*x,3) if st[0]=='R' else C(v,*x,3)) for v in S]
print('S1 word: possible (q,p) per body',[len({(v[2*i],v[2*i+1]) for v in S}) for i in range(3)])
# --- S2: original ledger program itself, would-be and sequential
sys.path.insert(0,sys.argv[1]); import ledger
W=[(1,1),(2,2),(3,3)]
for unit in (1,0):
    first=Counter(); seqs=Counter(); table=[]
    for a,b in product((1,2,3),repeat=2):
      for s,t in product((0,1),repeat=2):
        def new(): L=ledger.Ledger(2,unit); L.E=[((a,0),s),((0,b),t)]; return L
        for h in product((0,1),repeat=3):
            v=tuple(new().ask(w,k)[0] for w,k in zip(W,h)); first[h[0]==h[1]==h[2],sum(v)%2]+=1; table.append(v)
            L=new(); seqs[sum(L.ask(w,k)[0] for w,k in zip(W,h))%2]+=1
    print('S2 unit',unit,'in one run',dict(seqs),'would-be first answers (same push?, odd?)',dict(first),hash(tuple(table))%10**6)
# --- S4: 96 contents; whole triples too
lines=[(0,1,2),(3,4,5),(6,7,8),(0,3,6),(1,4,7),(2,5,8)]; w=[1,1,1,0,0,0]
R=[(v,[c for c in range(6) if (v[lines[c][0]]+v[lines[c][1]]+v[lines[c][2]])%2!=w[c]]) for v in product((0,1),repeat=9)]
print('S4 broken rules per list of first answers',Counter(len(b) for _,b in R))
R=[(v,b[0]) for v,b in R if len(b)==1]
for c in range(6):
    V=[tuple(v[i] for i in lines[c]) for v,_ in R]; U=[(x[0],x[1],x[2]^(b==c)) for x,(_,b) in zip(V,R)]
    pr=all(Counter((u[i],u[j]) for u in U)==Counter((x[i],x[j]) for x in V) for i,j in ((0,1),(0,2),(1,2)))
    print('  run',c,'pairs same',pr,'whole triple same law as first answers',Counter(U)==Counter(V),'changed',F(sum(u!=x for u,x in zip(U,V)),96))
# --- S5 and the same count for law M (chances 1/2 + r d.a/50), fixed digits
P=[F(2*i+1,20) for i in range(10)]
def S(d,e,Bq):
    tot=0
    for a,x in (((5,0),0),((0,5),1)):
        r=1 if d<F(1,2) else -1
        for b,y in zip(Bq,(0,1)): q=F(1,2)+F(r*(a[0]*b[0]+a[1]*b[1]),50); tot+=(-1)**(x*y)*r*(1 if e<q else -1)
    return tot
for nm,Bq in (('toy/M',((4,3),(4,-3))),):
    T=Counter(S(d,e,Bq) for d in P for e in P); print('S5',nm,dict(T),'mean',F(sum(k*v for k,v in T.items()),100))
print('S5 uneven places also give 14/5: e.g. 60% at a place pair with S=4... 40% with S=1? values available',sorted(T),'; 0.4 x 4 + 0.6 x 2 =',F(4*4+6*2,10))
# --- place-steered lump: three comparisons of a fresh pair, place s in (0,1)
def share(a,b,c): return (1+a[c]*b[c])/F(2)
ax=[(0,0,1),(0,0,-1),(1,0,0),(-1,0,0),(0,1,0),(0,-1,0)]; odd=tot=0; runs=Counter()
for a,b in product(ax,repeat=2):
    for i in range(40):
        s=F(2*i+1,80); v=[1 if s<share(a,b,c) else -1 for c in range(3)]; tot+=1; odd+=v[0]*v[1]*v[2]==-1
        # one run XX,ZZ,YY: chances (1+s xx'+t zz'-st yy')/4, nested places
        p=share(a,b,0); r=1 if s<p else -1; q=s/p if r==1 else (s-p)/(1-p)
        pr=(1+r*a[0]*b[0]+a[2]*b[2]-r*a[1]*b[1])/F(4)/(p if r==1 else 1-p); t=1 if q<pr else -1
        runs[r*t*(-r*t)]+=1
print('lump, one place for all three devices: would-be product is -1 in',odd,'of',tot)
# --- coins
A=[(b,b,b) for b in (0,1)]; B=[(1-x,1-y,z) for x,y,z in A]
print('S3 joint law of coins 1,2 same',sorted(x[:2] for x in A)==sorted(x[:2] for x in B),'; joint law of 1,3 same',sorted((x[0],x[2]) for x in A)==sorted((x[0],x[2]) for x in B))
