from c1lib import *
import re
src=open('c1.py').read(); exec(src[src.index('def modrun'):src.index("for f in('diag','h0_1','h0_2','w15')")])
b={(0,0,0):-1,(0,0,2):1};a={(0,0,1):-2};a0,b0=a,b
R=range(-3,4);D=[(i,j,k) for i in R for j in R for k in R]
G=[(p,s) for p in((0,1,2),(1,0,2)) for s in((1,1,1),(1,1,-1),(-1,1,1),(-1,1,-1))]
tr=lambda q,g:{tuple(g[1][i]*p[g[0][i]] for i in range(3)):v for p,v in q.items()}
wid=[99]*3+[-99]*3
for t in range(11):
    print(t,sorted(a.items()),"E %.2f"%E(a,b)); a,b=step(a,b)
    for g in G:
        for s in(1,-1):
            for d in D:
                if a==mv(tr(a0,g),d,s) and b==mv(tr(b0,g),d,s): print("  = start turned",g,"moved",d,"sign",s,"after",t+1)
f=lambda a,b:"\n".join("%d %d %d %d %d"%(t,*p,v) for t,q in((0,b),(1,a)) for p,v in q.items())
open('n2.txt','w').write("10 0 0 0 1\n"+f(a0,b0)+"\n")
for nm,(aa,bb) in(('n1',({(0,0,0):1,(0,0,4):-1},{(0,0,1):2,(0,0,3):2})),('n2',(a0,b0))):
    x,y=aa,bb
    for _ in range(10): x,y=step(x,y)
    k=min(x); d=[(i,j,l) for (i,j,l) in D if x==mv(aa,(i,j,l)) and y==mv(bb,(i,j,l))][0]
    ok={q:[c for c in range(q) if all((A==Bq).all() for A,Bq in zip(modrun(aa,bb,c,q,40),modrun(mv(aa,[4*i for i in d]),mv(bb,[4*i for i in d]),c,q,0)))] for q in range(3,10)}
    print(nm,"shift in 10 ticks",d,"backgrounds c that work by q",ok)
