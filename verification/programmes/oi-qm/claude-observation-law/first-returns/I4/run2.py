from ent import *
from lin import *
# control: linear rule, ring 4, q 3; compare entropies with ranks
q,n=3,4; nb=[((i+1)%n,(i-1)%n) for i in range(n)]
al=range(q); half={i:((al),(0,)) for i in range(1,n)}; full={i:((0,),(0,)) for i in range(1,n)}
Rs=[[0],[1],[2],[0,1],[0,2]]; ts=[0,1,2,3,5]
S=step(torus(4,1),1,q)
for nm,s in (('c',half),('full',full)):
    o=run(ringF(n,1,q,nb),q,n,[0],s,ts,Rs,'control linear ring4 q3 '+nm); bad=0
    K=supply(nm,n,[0],q,None)
    for (e,t,R,a,b) in o:
        St=np.linalg.matrix_power(S,t)%q
        bad+= abs(len(FR(St,R,K,[0],q))-a)>1e-9 or abs(len(FR(St,[i for i in range(n) if i not in R],K,[0],q))-b)>1e-9
    print('  entropy versus rank mismatches',bad,'of',len(o))
# rounded rule floor(sum/d) on 2x3?  use d=2 torus 3x3 is 9 cells: 3^(2+8) half known = 59049
L=3;n=9;nb2=[[((x+1)%L)*L+y,((x-1)%L)*L+y,x*L+(y+1)%L,x*L+(y-1)%L] for x in range(L) for y in range(L)]
half9={i:(range(q),(0,)) for i in range(1,n)}
F=lambda c: tuple(sum(c[j] for j in nb2[i])//2 for i in range(n))
F1=lambda c: tuple(sum(c[j] for j in nb2[i]) for i in range(n))
Rs9=[[0],[1],[0,1],[0,1,2],[1,2,3,6],[0,1,2,3]]
run(F1,q,n,[0],half9,[1,2,3],Rs9,'control linear 3x3 q3 half')
run(F,q,n,[0],half9,[1,2,3],Rs9,'rounded 3x3 q3 half')
