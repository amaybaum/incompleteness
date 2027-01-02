import itertools
q=3
al=[[0,-1,1,0,0],[0,0,-1,1,0],[0,0,0,-1,1],[1,0,0,0,-1]]; be=[[1,0,0,-1,0],[0,1,0,0,-1],[-1,0,1,0,0],[0,-1,0,1,0]]
w=lambda a,b:sum(a[2*j]*b[2*j+1]-a[2*j+1]*b[2*j] for j in range(5))%q
vec=lambda A,B:[x%q for j in range(5) for x in(A[j],B[j])]
e=[vec([1]*5,[0]*5)]+[vec(al[k],be[k]) for k in range(4)]
f=[vec([0]*5,[-1]*5)]
assert w(e[0],f[0])==1
import random; random.seed(1)
def ok(v,k): return all(w(e[i],v)==(1 if i==k else 0) for i in range(5)) and all(w(f[i],v)==0 for i in range(len(f)))
allv=list(itertools.product(range(q),repeat=10))
for k in range(1,5):
    c=[v for v in allv if ok(v,k)]; f.append(list(min(c,key=lambda v:sum(x!=0 for x in v))))
def coef(v): return [(w(v,f[i]),(-w(v,e[i]))%q) for i in range(5)]
CX=[];CP=[]
for j in range(5):
    u=[0]*10;u[2*j]=1;CX.append(coef(u)); u=[0]*10;u[2*j+1]=1;CP.append(coef(u))
for n,C in(("cx",CX),("cp",CP)):
    print(n,"![" + ",\n  ".join("!["+", ".join(str(x) for x in r)+", (0, 0)]" for r in C)+"]")
