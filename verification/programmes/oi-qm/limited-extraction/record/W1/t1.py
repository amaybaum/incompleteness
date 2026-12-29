from q import *
# every state: 3 particles on a line, first at 0, others in [-3,3]; p in -1..1 ; H in 0..1 each ; a=2,w=1 ; every bond set with degree<=2
import sys
def run(ctl,rng=3,Hm=1):
    types=[(2,)];prs=[(i,j,0) for i in range(3) for j in range(3) if i!=j]
    bs=[]
    for m in range(4):
        for c in itertools.combinations(prs,m):
            d=[0]*3
            for i,j,t in c:d[i]+=1;d[j]+=1
            if max(d)<=2: bs.append(c)
    n=badE=badP=badI=0;img=set();tg=0
    for x1 in range(-rng,rng+1):
     for x2 in range(-rng,rng+1):
      for p in itertools.product((-1,0,1),repeat=3):
       for H in itertools.product(range(Hm+1),repeat=3):
        for b in bs:
            q=Q([(0,),(x1,),(x2,)],[(v,) for v in p],types,1,H,b,ctl=ctl)
            s0=q.st();E=q.E2();P=q.P();tg+=q.step()
            n+=1;badE+=q.E2()!=E;badP+=q.P()!=P;img.add(hash(q.st()))
            if n%4==0:
                q.back();badI+=q.st()!=s0
    print('ctl',ctl,'states',n,'bond sets',len(bs),'distinct images',len(img),'E bad',badE,'P bad',badP,'inverse bad (every 4th)',badI,'bond changes',tg,flush=True)
run(None,3,1)
for c in('heat','conflict','deg'): run(c,2 if c!='x' else 3,0)
random.seed(1);bad=0;ch=0
for r in range(60):  # 2-d, 8 particles, long runs and back
    n=8;q=Q([(random.randrange(40),random.randrange(40)) for _ in range(n)],[(random.randint(-3,3),random.randint(-3,3)) for _ in range(n)],[(10,0),(0,10)],3,[random.randrange(30) for _ in range(n)])
    s=q.st();E=q.E2();P=q.P()
    for t in range(40): ch+=q.step(); bad+=(q.E2()!=E)or(q.P()!=P)or min(q.H)<0
    for t in range(40): q.back()
    bad+=q.st()!=s
print('2-d 60 runs of 40 steps and back: bad',bad,'bond changes',ch)
