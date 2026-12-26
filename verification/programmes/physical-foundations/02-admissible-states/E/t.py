import random, itertools
from collections import defaultdict
random.seed(5)
# 1 toy entangled pair, p=3: nobody ever knows both partners of a cell, yet the rest fixes the cell
p=3; C=[((a,b),(a,(-b)%p)) for a in range(p) for b in range(p)]
print("pair: values of cell1 given cell2:",max(sum(1 for x in C if x[1]==y) for y in {x[1] for x in C}),
      "; cell1 alone:",len({x[0] for x in C}))
# 2 leak on a long ring: isolated violation, opposite one far away. R'=R+mu Lap R
N=400;mu=.15;R=[0.]*N;R[0]=1.;R[N//2]=-1.
for t in range(1,40001):
    R=[R[i]+mu*(R[i-1]+R[(i+1)%N]-2*R[i]) for i in range(N)] if t<=1500 else R
    if t in(100,500,1500): print("t",t,"in |x|<=5: %.3f"%sum(R[i] for i in range(-5,6)),"in half world: %.4f"%sum(R[i] for i in range(-99,100)))
    if t>1500: break
# 3 own check of A finding 5, torus 5^3, q=7
n=5;q=7;P=list(itertools.product(range(n),repeat=3))
def sh(x,i,s): y=list(x);y[i]=(y[i]+s)%n;return tuple(y)
def D(f,i): return {x:(f[sh(x,i,1)]-f[x])%q for x in P}
def Db(f,i): return {x:(f[x]-f[sh(x,i,-1)])%q for x in P}
def curl(w,d):
    r=[]
    for i in range(3):
        j,k=(i+1)%3,(i+2)%3; a=d(w[k],j); b=d(w[j],k); r.append({x:(a[x]-b[x])%q for x in P})
    return r
def div(w,d):
    a=[d(w[i],i) for i in range(3)]; return {x:sum(z[x] for z in a)%q for x in P}
al=pow(3,-1,q)
w=[[{x:random.randrange(q) for x in P} for _ in range(3)] for _ in range(2)]
for t in range(2):
    w.append([{x:(al*sum(w[-1][c][sh(x,i,s)] for i in range(3) for s in(1,-1))-w[-2][c][x])%q for x in P} for c in range(3)])
G=[curl(v,Db) for v in w]; B=[curl(g,D) for g in G]
E=[[{x:(G[t][c][x]-G[t+1][c][x])%q for x in P} for c in range(3)] for t in range(3)]
bad=sum(any(div(e,Db).values()) for e in E)+sum(any(div(b,D).values()) for b in B)
for t in(1,2):
    cb=curl(B[t],Db); bad+=sum((E[t][c][x]-E[t-1][c][x]-al*cb[c][x])%q!=0 for c in range(3) for x in P)
    ce=curl(E[t],D); bad+=sum((B[t+1][c][x]-B[t][c][x]+ce[c][x])%q!=0 for c in range(3) for x in P)
print("Maxwell-form failures:",bad,"  nonzero B:",sum(v!=0 for b in B[1] for v in b.values()))
# 4 merging law: does invariance alone supply a constraint? ring 4, one charge register, own leak of B T7(h)
S=4; cnt=0; cons=0; merged=defaultdict(int); mx=0
for qv in itertools.product((-1,0,1),repeat=S):
  if sum(qv): continue
  for r in itertools.product((-1,0,1),repeat=S):
    if sum(r): continue
    h=[0]
    for i in range(1,S): h.append(h[-1]+qv[i]+r[i])
    m=h[0]; k=0
    while True:
        RR=[h[i]-h[i-1]-qv[i] for i in range(S)]
        if not any(RR): break
        h=[h[i]-(RR[i]>0 or RR[(i+1)%S]<0) for i in range(S)]; k+=1
        assert k<20
    cnt+=1; mx=max(mx,k); merged[(qv,tuple(x-h[0] for x in h))]+=1
print("starts",cnt,"max ticks",mx,"final classes",len(merged),"charge patterns",sum(1 for z in itertools.product((-1,0,1),repeat=S) if sum(z)==0))
