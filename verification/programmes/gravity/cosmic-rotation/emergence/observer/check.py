"""Re-verifies every computational claim of REPORT.md (run: python3 check.py)."""
import time,random,itertools,sys
import numpy as np
from base import pulse,osc,run,parse
from observer import *
from gate import gate
from g3 import *
import lag
t0=time.time(); bad=[]
def ok(name,c):
    print(('ok   ' if c else 'FAIL ')+name, f'[{time.time()-t0:.0f}s]',flush=True)
    if not c: bad.append(name)
z=np.arange(-300,301)
# 1 collision table
def hit(c,s=1):
    f=lambda t: pulse(z,t,c,s)+osc(z,t,0,0)
    return parse(z,*run(f(-90),f(-89),180),91)
ok('pulse x oscillator: class 2 passes and moves it by -4, class 0 reflects with lag -8',
   all(hit(c)==[('O',-4,-1,0),('R',c,1)] for c in (2,6,-2)) and all(hit(c)==[('L',c-8,1),('O',0,-1,0)] for c in (0,4,8)))
def head(c):
    f=lambda t: pulse(z,t,c)+pulse(-z,t,0)
    return dict((q[0],q[1]) for q in parse(z,*run(f(-90),f(-89),180),91))
ok('head-on rule: difference 0,2,4 mod 6 -> both +26 / right -4 / left -4',
   all(head(c)==dict(zip('RL',lag.cross(c,0))) for c in range(-6,18,2)))
import clusters
sc=[r for L in range(1,8) for r in clusters.scan(L)]
def rigid(r):
    w,lag,d=r; ps,cl=d; lo=min(cl); return len(ps)==1 and tuple(cl.get(lo+i,0) for i in range(max(cl)-lo+1))==w and lo in (0,-4)
ok(f'all {len(sc)//2} resting clusters up to length 7, both classes: one pulse out, cluster keeps its shape, moves by 0 or -4',len(sc)==816 and all(map(rigid,sc)))
ok('each of them reflects one class (lag 0 if first cell +, lag 2 if -)',all(d[0][0][0]=='L' for w,lag,d in sc if (lag==0)==(w[0]==1)))
# 2 single rounds
ok('one round, all launch residues, both messages, three outgoing lags, record dwell',
   all(trial(30,GO if o else GE,GQ,T)[0]==tuple(sorted((e,1) for e in EXIT[cls(T),o])) and
       (any(s[0]<=390 and s[1]>=590 for s in trial(30,GO if o else GE,GQ,T)[1])==bool(o)) for T in range(4) for o in (0,1)))
ok('global sign flip of the signal = launch two ticks later',
   all(tuple((e,-s) for e,s in trial(30,G,GQ,T,(-1,-1,-1))[0])==tuple((e,1) for e in sorted(EXIT[cls(T+2),int(G==GO)])) for T in range(4) for G in (GE,GO)))
def parity(D,Gs):
    r=True
    for G in Gs:
        for T in (0,2):
            x=trial(D,G,None,T); late=[s for s in x[1] if s[0]>G-60] if x and len(x)>1 else None
            r&= late is not None and len(x[0])==2 and bool(late)==(G%12==6)
    return r
ok('longer storage: D=20,30,60 and gaps G=6D+90..6D+150 step 6',all(parity(D,range(6*D+90,6*D+151,6)) for D in (20,30,60)))
# 3 full rule
ok('full six-neighbour raw rule mod 8, 4x4x325 torus, all eight cases on four lines at once',
   all(torus(c)==(True,True) for c in ([(0,0),(1,1),(2,0),(3,1)],[(0,1),(1,0),(2,1),(3,0)])))
# 4 streams
random.seed(11); good=True
for _ in range(3):
    T=[random.randint(0,11)]
    for k in range(4): T.append(T[-1]+1260+random.randint(0,40))
    w=[random.randint(0,1) for _ in T]; good&=inject(w,T)==(True,True,5)
ok('sender at layer -100: random messages, random gaps >= 1260',good)
ok('prepared train, period 908: all 16 four-round words, four launch residues',all(batch(4,908,T)==(16,16) for T in range(4)))
ok('prepared train, period 906 fails (control)',batch(3,906,0)[0]<8)
ok('lag arithmetic reproduces the exits',all(sorted(lag.train((o,),908,T)[1][0])==sorted(e+2*T for e in EXIT[T,o]) for T in (0,1) for o in (0,1)))
ok('lag arithmetic: all 8-round words, periods 908 and 904',all(lag.train(w,P,T)[0] for P in (908,904) for w in itertools.product((0,1),repeat=8) for T in (0,1)))
# 5 controls
ok('control: gap 2 mod 6 gives an answer that depends on the launch phase',
   [bool([s for s in trial(30,G,None,T)[1] if s[0]>300]) for G in (362,368) for T in (0,2)]==[True,False,False,True])
late=lambda T,G,o: any(q[0]>300 for q in trial(30,G,None,T,osc=o)[1])
ok('control: without the record oscillator there is no dwell at layer -4',not any(late(T,G,[(30,1),(31,-1),(35,1)]) for T in (0,2) for G in (GE,GO)))
ok('control: plain mirror instead of the composite one -> answer depends on launch phase',
   [late(T,G,[(0,1),(36,-1)]) for T in (0,2) for G in (GE,GO)]==[False,True,True,False])
x=torus([(0,0),(1,1),(2,0),(3,1)],err=(1,0,10))
ok('control: one-level error in one cell (repeated on the 4x4 torus) destroys the reset',x[1] is False)
ok('control: opposite signs inside one signal are not handled',trial(30,GE,GQ,0,(1,-1,1))==('mess',))
# 6 wires
ok('finite wire carries a one-column pulse; other cells return exactly',gate([])==([('R',2,1)],2,True))
ok('resting cell at (1,1) delays it by 8, twice gives 16, cells unchanged',
   gate([(1,1,1,1)])==([('R',10,1)],2,True) and gate([(1,1,1,1),(1,1,12,1)])==([('R',18,1)],2,True))
ok('control: no guide match (other phase class) -> avalanche',gate([],lag=0)[0]!=[('R',0,1)])
ok('control: one-level error beside the wire -> pulse lost',gate([],err=(1,0,5))[0]!=[('R',2,1)])
def coupler(d):
    bx=Box(-7,9,-7,7,-40,60); G=[(-1,1,-38,58,1,0),(1,-1,-38,58,1,0),(3,1,-38,58,1,0)]
    f=lambda t: bx.field(G,[(0,0,'R',2,1),(2,0,'R',2+d,1)],t); t=-90;a,b=f(t-1),f(t)
    while t<130: a,b=step3(a,b);t+=1
    return findlag(bx,a,b,t,0,0)==[('R',2,1)] and findlag(bx,a,b,t,2,0)==[('R',2+d,1)]
ok('two wires sharing a guide: independent for lag difference >= 8, avalanche for 0,4',[coupler(d) for d in (0,4,8,-8)]==[False,False,True,True])
print('all as expected' if not bad else 'FAILURES: '+str(bad)); sys.exit(bool(bad))
