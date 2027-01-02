"""W2 check, numpy only (< 60 s).  Set LEAN=/path/to/lean (core 4.37.1) to compile the Lean files too.  Ends with "all as expected"."""
import itertools, os, random, shutil, subprocess, tempfile, numpy as np
from lang import step
from raw3d import world, core
def ok(name,c,*m):
    print('ok  ' if c else 'BAD ',name,*m); assert c,name
# reference core of the source on the line u
o,n=[0]*301,[0]*301;o[150]=1;n[150]=n[151]=1;REF=set()
for t in range(96):
    o,n=step(o,n)
    if t>=84: REF.add(tuple(o[148:153]+n[148:153]))
def line(up,dn,T,src=True,sh=0):
    L=2*T+60;c=L//2;o=[0]*L;n=[0]*L
    if src: o[c]=1;n[c]=n[c+1]=1
    for z in up:o[c-z-sh]^=1;n[c-z-sh+1]^=1
    for z in dn:o[c+z]^=1;n[c+z-1]^=1
    for t in range(T):o,n=step(o,n)
    return o,n,c
def cores(o,n,c,R): return [p for p in range(-R,R+1) if tuple(o[c+p-2:c+p+3]+n[c+p-2:c+p+3]) in REF]
N=4;bad=ctl=phase=0;T=90
base=line([],[],T)
for w in range(256):
    U=[5+2*j for j in range(N) if w>>j&1];D=[4+2*j for j in range(N) if w>>(N+j)&1];p=len(D)-len(U)
    o,n,c=line(U,D,T);bad+=cores(o,n,c,8)!=[p]
    # use: the outgoing train above the device is shifted by p (period 3), so it shows p mod 3
    seg=[o[c+z] for z in range(25,43)];phase+=seg!=[base[0][c+z-p%3] for z in range(25,43)]
    if w%8==0: o,n,c=line(U,D,T,sh=1);ctl+=cores(o,n,c,8)!=[p]
ok('counter: all 256 dense words (gap 2, four from each side): height = (from above) - (from below)',bad==0)
ok('use: the train sent upwards shows height mod 3',phase==0)
ok('control: up signals in the other class break the law',ctl>0,ctl,'of 32')
ok('control: without the source no core',all(cores(*line([5+2*j for j in range(4) if w>>j&1],[4+2*j for j in range(4) if w>>(4+j)&1],T,src=False),8)==[] for w in range(0,256,17)))
r=random.Random(2)
for k in range(4):
    U=[5+2*j for j in range(60) if r.random()<.4];D=[4+2*j for j in range(60) if r.random()<.6];o,n,c=line(U,D,420)
    ok('random word of 60+60 places',cores(o,n,c,60)==[len(D)-len(U)],len(D)-len(U))
rng=np.random.default_rng(7);good=True
for k in range(4):
    up=rng.integers(0,2,6);dn=rng.integers(0,2,6);A0=[4+4*j for j in range(6) if dn[j]];B0=[-(5+4*j) for j in range(6) if up[j]]
    h,c,f=world(112,100,3,rng,A0,B0,[z-1 for z in A0],[z+1 for z in B0]);good&=core(h,c,99)==[dn.sum()-up.sum()] and f is None
ok('raw rule in 3-D: rod of 12 columns, outside and beyond both ends random (one half): ring exact, height right',good)
bad=[world(112,100,3,rng,[],[],[],[],ring_err=.05)[2] for _ in range(4)]
ok('control: 5 % wrong cells in the ring, the ring near the device is spoiled',any(b is not None for b in bad),bad)
# no finite set in which every cell has 4 neighbours in the set: the extreme cell has at most 3 (sample)
for k in range(200):
    S={tuple(int(v) for v in rng.integers(0,4,3)) for _ in range(40)};e=max(S);ne=sum((e[0]+a,e[1]+b,e[2]+c) in S for a,b,c in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)));assert ne<=3
ok('extreme cell of a finite set has at most 3 neighbours in it (200 sets)',True)
if os.environ.get('LEAN'):
    d=tempfile.mkdtemp();src=os.path.join(os.path.dirname(os.path.abspath(__file__)),'lean');out=''
    for f in 'Copies Gate GateRod Eternal Word Word4 Cover4 Endless Armour Line2 AndSafe'.split():
        p=os.path.join(src,f+'.lean');shutil.copy(p if os.path.exists(p) else os.path.join(src,'..','..','from-2146',f+'.lean'),d);q=subprocess.run([os.environ['LEAN'],'-o',f+'.olean',f+'.lean'],cwd=d,env=dict(os.environ,LEAN_PATH=d),capture_output=True,text=True);out+=q.stdout+q.stderr
        assert q.returncode==0,out
    shutil.rmtree(d);print(out.replace(d,''));ok('Lean: 11 files, no sorry','sorry' not in out and 'ofReduceBool' not in out)
print('all as expected')
