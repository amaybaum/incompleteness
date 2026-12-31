"""Repeats the main claims on small samples (about 40 s).  Needs g++, numpy.  LEAN=/path/to/lean also runs Cell.lean."""
import os,subprocess,time
from form import *
from trials import device,gate,copy
from closed import world
from q2r import formation,transport
t0=time.time();bad=[]
def T_(name,ok): print(('ok   ' if ok else 'FAIL ')+name,round(time.time()-t0,1),flush=True); bad.append(name) if not ok else None
# 1 exactness: random dirty start, 300 ticks forth and back
W=start(24,.2,.2,.1,3,.15);a=[getattr(W,v).copy() for v in 'msrgpc'];q=(W.energy(),W.momentum(),W.colour(),int(W.m.sum()));W.run(300)
moved=any((x!=getattr(W,v)).any() for x,v in zip(a,'msrgpc'));T_('energy, momentum, colour, matter exact after 300 ticks',moved and q==(W.energy(),W.momentum(),W.colour(),int(W.m.sum())))
W.run(300,inv=1);T_('run back gives the start',all((x==getattr(W,v)).all() for x,v in zip(a,'msrgpc')))
# 2 cell tables
c=(ctypes.c_uint8*64)();p=(ctypes.c_uint8*448)();L.tables(c,p);P=np.array(p[:]).reshape(7,64);cnt=[bin(i).count('1') for i in range(64)]
T_('collision table one-to-one, keeps the number',sorted(c)==list(range(64)) and all(cnt[c[g]]==cnt[g] for g in range(64)))
T_('payment tables: inverse of each other, 2k units',all(P[3-k][P[3+k][g]]==g and cnt[P[3+k][g]]==cnt[g]-2*k for k in range(-3,4) for g in range(64) if P[3+k][g]<255))
# 3 device
for w in(0.,.15): r=np.sum([device(w,50+s)[0] for s in range(2)],0);T_(f'write, hold, read with rewriting, w={w}: {r.tolist()} of 8',(r==8).all())
r=np.sum([device(.1,50+s,ctrl='mixed')[0] for s in range(1)],0);T_('control: pulse of mixed colours writes nothing',r[0]==0)
g=sum(gate(.05,70,x,y,ref) for ref in(0,1) for x in(0,1) for y in(0,1));T_(f'AND and OR, w=.05: {g} of 8',g>=7)
g=[copy(.1,80,a_,1-a_) for a_ in(0,1)];T_('copy by a pulse of mixed colours through a body',g==[(1,1)]*2)
W,k=world(1,0,.1,1);m0=W.mag(k);q=(W.energy(),W.momentum(),W.colour());W.run(540);T_('closed world: written from 125 to 525 cells away, conserved exactly',m0<-.5 and W.mag(k)>.5 and q==(W.energy(),W.momentum(),W.colour()))
# 4 formation
W=start(24,.15,.2,.1,1000);s0=state(W);W.run(10000,open_=2);s=state(W);T_(f'a body and a cleared vacuum form (matter only; the spin needs up to 20,000 ticks, see formrun.log): {s}',s0['share']<.1 and s['share']>.6 and s['vac']<.05)
W=start(24,.15,.4,.1,1000);W.run(3000,open_=2);s=state(W);T_(f'too much energy, none: {s}',s['share']<.3)
x=formation((2,3,4),32,'blocks',np.random.default_rng(0),1000);T_(f'rounded rule from block start: no order {x}',x[1]<.01)
x=formation((3,),32,'blocks',np.random.default_rng(0),4000);T_(f'T=3 from block start: order {x}',x[1]>.3)
if os.environ.get('LEAN'):
    o=subprocess.run([os.environ['LEAN'],os.path.join(D,'Cell.lean')],capture_output=True,text=True).stdout;T_('Lean: no error, no sorry','error' not in o and 'sorry' not in o)
print('all as expected' if not bad else 'NOT as expected: %s'%bad)
