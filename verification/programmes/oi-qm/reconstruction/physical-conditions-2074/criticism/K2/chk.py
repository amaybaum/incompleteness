from fractions import Fraction as F
from itertools import product
import random, math
random.seed(5)
# 1 single-round lemma: for EVERY setting pair, H(ab|xy)+sum s >= (S-2)/2, random deterministic mixtures; S sign +++-
T=list(product((0,1),repeat=8)); I=[(0,0),(0,1),(1,0),(1,1)]
def box(ts,w):
    p={}
    for t,q in zip(ts,w):
        for i,s in enumerate(I): p[s,t[i],t[4+i]]=p.get((s,t[i],t[4+i]),0)+q
    return p
slack=9
for n in range(6000):
    k=random.choice((1,2,3,4,8)); pool=T if n%2 else [t for t in T if all((t[i]^t[4+i])==(i==3) for i in range(4))]
    ts=[random.choice(pool) for _ in range(k)]; w=[random.randint(1,4) for _ in ts]; W=sum(w); w=[x/W for x in w]
    p=box(ts,w); g=lambda s,a,b:p.get((s,a,b),0)
    E=[g(s,0,0)+g(s,1,1)-g(s,0,1)-g(s,1,0) for s in I]; S=E[0]+E[1]+E[2]-E[3]
    a=[g(s,1,0)+g(s,1,1) for s in I]; b=[g(s,0,1)+g(s,1,1) for s in I]
    sig=abs(a[0]-a[1])+abs(a[2]-a[3])+abs(b[0]-b[2])+abs(b[1]-b[3])
    for s in I:
        H=-sum(x*math.log2(x) for x in (g(s,i,j) for i in(0,1) for j in(0,1)) if x>0)
        slack=min(slack,H+sig-(S-2)/2)
print("K2.2 min slack, every setting pair:",slack)
# 2 settings loophole: round1 a=b=0; round2 r=x1; condition on earlier OUTCOMES only, settings uniform; start has 1 state
def r2(cond):
    P={}
    for x1,y1 in I:
        if cond is not None and (x1,y1)!=cond: continue
        for x,y in I:
            r=x1; P.setdefault((x,y),[]).append((r,r^(x&y)))
    S=sum((-1 if s==(1,1) else 1)*sum(F(1 if a==b else -1,len(P[s])) for a,b in P[s]) for s in I)
    m=lambda s,i:sum(F(o[i],len(P[s])) for o in P[s])
    return S,[abs(m((0,0),0)-m((0,1),0)),abs(m((1,0),0)-m((1,1),0)),abs(m((0,0),1)-m((1,0),1)),abs(m((0,1),1)-m((1,1),1))]
print("H(start)=0, given outcomes only:",r2(None)," given settings too:",r2((0,0)))
# 3 K2.9 dimension of solution space on window by exact rank mod prime (g,h,k,l on range)
p=1000003;N=5;idx={}
def v(n,i): return idx.setdefault((n,i),len(idx))
rows=[]
for a in range(-N,N+1):
    for b in range(-N,N+1):
        rows.append({v('g',a+b):1,v('h',a-b):1,v('k',a):-1,v('l',b):-1})
n=len(idx);M=[[r.get(j,0)%p for j in range(n)] for r in rows];rk=0
for c in range(n):
    q=next((i for i in range(rk,len(M)) if M[i][c]),None)
    if q is None: continue
    M[rk],M[q]=M[q],M[rk];inv=pow(M[rk][c],-1,p);M[rk]=[x*inv%p for x in M[rk]]
    for i in range(len(M)):
        if i!=rk and M[i][c]: f=M[i][c];M[i]=[(x-f*y)%p for x,y in zip(M[i],M[rk])]
    rk+=1
print("K2.9 kernel dim",n-rk,"(formula: alpha,beta,beta',gamma,gamma',delta =6, plus k/l constant =7)")
# 4 triadic step: density 3/2 on [0,2/3): signal nonzero for all n
print("K2.3 step at 2/3:",[ (lambda n:abs(sum((-1)**i*(min(F(i+1,2**(n+1)),F(2,3))-F(i,2**(n+1))) for i in range(2**(n+1)) if F(i,2**(n+1))<F(2,3)))*F(3,2))(n) for n in range(7)])
# 5 C for regular polygons
def C(m):
    V=[(math.cos(2*math.pi*k/m),math.sin(2*math.pi*k/m)) for k in range(m)]
    nr=lambda z:max(z[0]*math.cos(2*math.pi*(k+.5)/m)+z[1]*math.sin(2*math.pi*(k+.5)/m) for k in range(m))/math.cos(math.pi/m)
    return max(nr((f[0]+g[0],f[1]+g[1]))+nr((f[0]-g[0],f[1]-g[1])) for f in V for g in V)
print("C(polygon):",{m:round(C(m),5) for m in (4,6,8,10,12,16)})
