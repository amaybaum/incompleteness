from sparse import *
from collections import Counter
# late second error
import itertools
bad=0;tot=0
for col in ((0,0),(1,0)):
  for t2 in range(0,16):
    for dz in range(-18,19):
        if t2==0 and dz==0 and col==(0,0): continue
        T=90; p,c=run([],[(0,0,0)],T,{t2:[(*col,dz)]} if t2 else {}) if t2 else run([],[(0,0,0),(*col,dz)],T)
        tot+=1
        if any(abs(z)<30 for _,_,z in c|p): bad+=1
print('pairs with late second error',tot,'not cleared',bad)
# message: right movers in column (0,0) on rays u=-8*i for bits
bits=[1,0,1,1,0,1]; U=[-8*i for i,b in enumerate(bits) if b]
def msg(T,errs): return run([(0,0,u-1) for u in U],[(0,0,u) for u in U],T,errs)
p,c=msg(100,{}); print('clean stream',movers(p,c,100),len(c))
res={}
for col in((0,0),(1,0)):
    r=Counter();ex={}
    for z in range(-60,40):
      for t0 in (0,1):
        T=200;p,c=msg(T,{t0:[(*col,z)]}); R=[m[2] for m in movers(p,c,T) if m[:2]==(0,0)]; R2=[m for m in movers(p,c,T) if m[:2]!=(0,0)]
        win=any(abs(q[2])<60 for q in c|p)
        sh=[s for s in range(-6,7) if set(R)>=set(u+s for u in U)]
        key=('window clean' if not win else 'window dirty', 'pattern present, shift %s'%sh if sh else 'spacing altered', 'extra right movers in A %d'%(len(R)-len(U)))
        r[key]+=1; ex.setdefault(key,(z,t0,R,R2))
    print('error in column',col); 
    for k,v in r.most_common(): print('  ',v,k,ex[k])
# two movers meet in adjacent columns
print('adjacent columns, two single movers')
def mv(col,z,sg): return (*col,z-sg),(*col,z)
for sg in (1,-1):
  for d in range(-5,6,1):
    a=mv((0,0),0,1); b=mv((1,0),d if sg==1 else 20+d,sg)
    p,c=run([a[0],b[0]],[a[1],b[1]],80)
    print(' same' if sg==1 else ' opposite',d,'right',movers(p,c,80,1),'left',movers(p,c,80,-1),len(c))
print('same column, head-on'); 
for d in range(20,24):
    a=mv((0,0),0,1);b=mv((0,0),d,-1);p,c=run([a[0],b[0]],[a[1],b[1]],80);print(d,movers(p,c,80,1),movers(p,c,80,-1))
print('three streams beside an empty middle column (gate)')
S=[(1,0),(-1,0),(0,1),(0,-1)]
for m in range(5):
    P=[(*s,-1) for s in S[:m]];C=[(*s,0) for s in S[:m]];p,c=run(P,C,60);print(m,'side movers in ->',len(c),'cells; right',movers(p,c,60,1),'left',movers(p,c,60,-1))
