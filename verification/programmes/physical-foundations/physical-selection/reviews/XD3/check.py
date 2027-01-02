"""Repeats the main findings of XD3 on small samples.  Needs g++, numpy."""
import time
t0=time.time()
from own import *
from big import bodies,share
from help import two,noise
from bias import lost
bad=[]
def T_(name,ok): print(('ok   ' if ok else 'FAIL ')+name,round(time.time()-t0,1),flush=True); bad.append(name) if not ok else None
c=(ctypes.c_uint8*64)();q=(ctypes.c_uint8*448)();L.tables(c,q);P=np.array(q[:]).reshape(7,64)
T_('second program: same cell tables',all(collide(g)==c[g] for g in range(64)) and all(PAYT.get((k,g),255)==P[k+3][g] for k in range(-3,4) for g in range(64)))
W=rnd((8,4,12),5);S=[getattr(W,v).copy() for v in 'msrgpc'];ok=True
for t in range(18): step(S,t,W.sh);W.run(1);ok&=all((x==getattr(W,v)).all() for x,v in zip(S,'msrgpc'))
T_('second program: same states for 18 ticks',ok)
T_('nothing changed together touches: sides 4, 8, 12',touch((4,8,12))==(0,0) and touch((8,8,8))==(0,0))
T_('sides 6, 5 and 10: touching',all(sum(touch((a,)*3))>0 for a in(5,6,10)))
def back(l):
    W=rnd((l,)*3,l,.3);a=[getattr(W,v).copy() for v in 'msrgpc'];W.run(200);W.run(200,inv=1);return all((x==getattr(W,v)).all() for x,v in zip(a,'msrgpc'))
T_('run back exact for sides 8, 12; not for 6, 10',back(8) and back(12) and not back(6) and not back(10))
W=rnd((8,)*3,1);cnt=np.array([bin(i).count('1') for i in range(64)]);k=lambda:(int(cnt[W.p].sum()),int((W.s*(1-W.m)).sum()));a=k();W.run(500)
T_('further conserved: number of signals, idle spin bits of the vacuum',a==k())
W=start(24,.15,.2,.1,7101);W.run(20000);s=state(W);T_(f'sealed box 24^3: matter gathers, spin test of D3 fails {s}',s['share']>.45 and abs(s['mag'])<.6)
r=[(lost(12,.1,.5,s,4000),lost(12,.1,.64,s,4000)) for s in(1,2)];T_(f'record: balanced kept, 64 % up lost {r}',all(x is None and y is not None for x,y in r))
u,d,ok=two(.05,3,0);T_(f'write and read, values {u} {d}',ok==2 and min(u)>.8 and max(d)<.6)
n=noise(0.,.001,1,0,2000)[0];T_(f'rare errors that keep coming (0.1 % of cells every 50 ticks): record held {n}',n<-.6)
print('all as expected' if not bad else 'NOT as expected: %s'%bad)
