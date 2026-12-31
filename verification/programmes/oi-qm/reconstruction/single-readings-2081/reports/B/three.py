# smallest list world: part in {0,a,b}={0,1,2}; free reading "0 or not"; preparations 0 and m=(a+b)/2
from fractions import Fraction as F
from itertools import product
def g(l): # one-to-one, own inverse: aa<->0a, bb<->0b
    return {(1,1):(0,1),(0,1):(1,1),(2,2):(0,2),(0,2):(2,2)}.get(l,l)
L=list(product(range(3),repeat=2)); assert sorted(map(g,L))==L and all(g(g(l))==l for l in L)
flip={0:0,1:2,2:1}; assert all(g((flip[x],flip[y]))==tuple(flip[t] for t in g((x,y))) for x,y in L)
z=[F(1),F(0),F(0)]; m=[F(0),F(1,2),F(1,2)]
pr=lambda p,q:{(x,y):p[x]*q[y] for x,y in L}
act=lambda G,d:{G(k):v for k,v in d.items()}
read=lambda d:[sum(v for k,v in d.items() if (k[0]>0,k[1]>0)==r) for r in product((False,True),repeat=2)]
show=lambda d:{k:str(v) for k,v in d.items() if v}
C=act(g,pr(z,m)); mm=pr(m,m)
print("C=g(0,m)",show(C)); print("readings C",*read(C)," mm",*read(mm)); print("after g: C",*read(act(g,C))," mm",*read(act(g,mm)))
# single cell effects in three-cell circuits: any circuit of g on ordered pairs + readings is flip invariant -> check span of pair effects
sw=lambda G:(lambda l:tuple(reversed(G(tuple(reversed(l))))))
gs=[g,sw(g)]; cl={tuple(L)}; todo=[tuple(L)]
while todo:
    p=todo.pop()
    for G in gs:
        q=tuple(G(l) for l in p)
        if q not in cl: cl.add(q); todo.append(q)
print("laws of the pair built from g and exchanged g:",len(cl))
import sympy as S
eff=[[1]*9]
for p in cl:
    for r in product((0,1),repeat=2): eff.append([int((x>0,y>0)==(bool(r[0]),bool(r[1]))) for x,y in p])
loc=[[(x>0)**i*(y>0)**j for x,y in L] for i in (0,1) for j in (0,1)]
print("numbers of pair (with 1): visible",S.Matrix(eff).rank()," by single cells",S.Matrix(loc).rank())
# laws that fix every product of preparations visibly but move C (failure of NC)?
E=S.Matrix(eff).T.columnspace(); 
vec=lambda d:[d[l] for l in L]
vis=lambda d:[sum(int(e[i])*vec(d)[i] for i in range(9)) for e in E]
P=[pr(p,q) for p in(z,m) for q in(z,m)]; bad=0
for p in cl:
    G=dict(zip(L,p)).get
    if all(vis(act(G,d))==vis(d) for d in P) and vis(act(G,C))!=vis(C): bad+=1
print("covert laws on pair:",bad)
# CHSH of real pair, state (00+11)/sqrt2, correlation u.w
a,a1,b,b1=(1,0),(0,1),(F(4,5),F(3,5)),(F(4,5),F(-3,5)); d=lambda u,w:u[0]*w[0]+u[1]*w[1]
print("CHSH",d(a,b)+d(a,b1)+d(a1,b)-d(a1,b1))
