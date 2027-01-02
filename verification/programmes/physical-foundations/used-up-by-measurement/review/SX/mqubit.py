# Law M of stage 3 against ordinary two-level quantum theory: random histories on 4 carriers, all chances along the way.
# usage: mqubit.py STAGE3_FOLDER   (floating point; error printed)
import sys,random,numpy as np
sys.path.insert(0,sys.argv[1]); import between as M
I=np.eye(2);Z=np.diag([1.,-1]);X=np.array([[0,1.],[1,0]])
def op(d):
    r=np.eye(1)
    for i in range(1,5): r=np.kron(r,d.get(i,I))
    return r
def proj(c,r):
    if c[0]=='ask': return (op({})+r*op({c[1]:(c[2][0]*Z+c[2][1]*X)/5}))/2
    i,j=c[1],c[2]; return (op({})+r[0]*op({i:Z,j:Z}))@(op({})+r[1]*op({i:X,j:X}))/4
random.seed(4); err=0; n=0
for h in range(1500):
    # two fresh pairs 1-2, 3-4, or settled carriers
    w={1:('l',2,(1,1)),2:('l',1,(1,1)),3:('l',4,(1,1)),4:('l',3,(1,1))}
    rho=(proj(('joint',1,2),(1,1))@proj(('joint',3,4),(1,1))); rho/=np.trace(rho)
    for k in range(7):
        c=('ask',random.randint(1,4),random.choice(M.AX)) if random.random()<.55 else ('joint',*random.sample((1,2,3,4),2))
        o=M.act(w,c); d={r:p/100 for p,r,_ in o}
        for r in ((1,-1) if c[0]=='ask' else M.V):
            n+=1; err=max(err,abs(d.get(r,0)-np.trace(proj(c,r)@rho)))
        p,r,w=random.choices(o,[x[0] for x in o])[0]; E=proj(c,r); rho=E@rho@E; rho/=np.trace(rho)
print('chances compared',n,', largest difference from the quantum rule',float(err))
# countermodel to "must link the far partners": correlated settled far answers give the same means for b0,b1 (S of the four sorted tables <= 2)
from fractions import Fraction as F
c={'Z':(F(4,5),F(4,5)),'X':(F(3,5),F(-3,5))}; worst=0
for s in (1,-1):
    for t in (1,-1):
        e=[[s*c['Z'][b]*c['Z'][d]+t*c['X'][b]*c['X'][d] for d in (0,1)] for b in (0,1)]
        for m in ((0,0),(0,1),(1,0),(1,1)):
            worst=max(worst,abs(sum((-1 if (b,d)==m else 1)*e[b][d] for b in (0,1) for d in (0,1))))
print('far answers to b0,b1 sorted by (s,t): largest Bell value of any sorted table',worst,'-> an ordinary list for both far answers does it')
