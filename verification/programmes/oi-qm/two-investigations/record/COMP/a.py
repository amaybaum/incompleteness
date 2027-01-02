import sys,random
sys.path.insert(0,'THEIRS/complex-operations/round8'); sys.dont_write_bytecode=True
import replay as R
from itertools import product
sec=lambda q,t:(sum(q)+t)%2
print('sectors: data',{sec(q,0) for q in R.DATA},'bias',{sec(q,0) for q in R.BIAS},'contact',{sec(q,-1) for q in R.CONTACT},'reader',{sec(q,-1) for q in R.READER},'switch',{sec(q,-1) for q in R.SWITCH},'extra',{sec(q,-1) for q in R.EXTRA},'ports at 3,5,7',{sec(q,t) for q in R.PORTS for t in(3,5,7)},'data at 2',{sec(q,2) for q in R.DATA},'selected x,p,u,v',[sec((0,0,0),0),sec((0,0,0),-1),sec((1,0,0),-1),sec((1,0,0),0)])
rnd=random.Random(1); B=[q for q in product(range(-12,13),repeat=3) if sum(map(abs,q))<=14]
# other sector filled at random: start fixes exactly one digit of each cell
bad=0;n=0;nz=0
for ab,tog in [((0,0),set()),((0,1),set()),((1,0),set()),((1,1),set()),((1,0),R.EXTRA)]:
  for bits in R.FOUR:
    h0=R.run(bits,ab,tog,7); h=R.setup(bits,ab,tog)
    for t in(-1,0): h[t]=h[t]|{q for q in B if sec(q,t)==1 and rnd.random()<.4}
    for t in range(1,8): h[t]=R.step(h[t-2],h[t-1])
    for t in(3,5,7): n+=1; bad+=R.read(h[t],R.PORTS)!=R.read(h0[t],R.PORTS)
    bad+=R.read(h[2],R.DATA)!=R.physical(bits); nz+=any(R.read(h[2],R.PORTS))
print('random other sector: port readings',n,'changed',bad,'; other sector really noisy in',nz,'runs')
# the two transfers separately: wipe or randomise one side
bad=0
for bits in R.FOUR:
  for side in(-1,1):
    h=R.setup(bits,(1,0),set())
    for t in(-1,0): h[t]={q for q in h[t] if q[0]*side<=0 }|{q for q in B if q[0]*side>0 and rnd.random()<.4}
    for t in(1,2): h[t]=R.step(h[t-2],h[t-1])
    keep=[i for i,q in enumerate(R.DATA) if q[0]*side<0]
    r=R.read(h[2],R.DATA); w=R.physical(bits); bad+=any(r[i]!=w[i] for i in keep)
print('one side of the contact replaced by noise: other transfer changed in',bad,'of 32')
# shared pair for x,p at two sites, half-known (sector 0 fixed, sector 1 noise), both laws
def f(rounded):
  bad=0
  for x,p in product((0,1),repeat=2):
    for _ in range(20):
      A,C=(-4,0,0),(4,0,0)
      ones={(-6,0,0),(-2,0,0),(2,0,0),(6,0,0)} if rounded else set()
      now=ones|({A} if x else set())|({C} if p else set()); old=set()
      now|={q for q in B if sec(q,0)==1 and rnd.random()<.5}; old|={q for q in B if sec(q,-1)==1 and rnd.random()<.5}
      o=R.step(old,now,rounded)
      for s in(-1,1): bad+=R.read(o,[(-4+s,0,0),(4+s,0,0)])!=(x,p)
  return bad
print('T-type pair, two disjoint 2-cell regions after 1 tick, wrong: rounded',f(True),'additive',f(False),'of 160')
