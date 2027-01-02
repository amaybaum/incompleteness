"""Re-verifies the computational claims of REPORT.md (about 50 s). `--lean` also compiles Gun.lean (about 65 s more)."""
import subprocess, sys, os, re, numpy as np
H=os.path.dirname(os.path.abspath(__file__)); os.chdir(H)
from gun import step, glider, RING, R as R1
from core import Sim, R, numpy_step
bad=[]
def ok(name,cond,info=''):
    print(('ok   ' if cond else 'FAIL ')+name,info,flush=True); bad.extend([] if cond else [name])
def build(n): subprocess.check_call(['g++','-O3','-march=native','-w','-o',n,n+'.cpp'])
for n in('flat','small2','collide'): build(n)
def out(*a): return subprocess.run(['./'+a[0]]+[str(x) for x in a[1:]],capture_output=True,text=True).stdout
# 1 closed forms against the dictionary program
r=subprocess.run([sys.executable,'gun.py'],capture_output=True,text=True).stdout
ok('closed form of glider and gun, 240 ticks, dictionary program','glider ok' in r and 'gun ok [6, 12, 18, 24, 30, 36] [0, 8, 16, 24, 32, 40]' in r)
# 2 raw wrapped rule in a full 3-D box (second program), against the dictionary history on integers
def raw(q,c,a,b,T,N=64):
    A=np.full((N,)*3,c,np.int32);B=A.copy()
    for arr,d in((A,a),(B,b)):
        for (x,y,z),v in d.items(): arr[x+N//2,y+N//2,z+N//2]=(c+v)%q
    return Sim(q,A,B,0).to(T).b
def hist(a,b,T):
    for _ in range(T): a,b=b,step(a,b)
    return b
six={r:-1 for r in RING}
four=({(0,-1,0):-1,(0,-1,-2):1,(0,0,-1):-1},{(-1,-1,0):1})
def same(q,c,a,b,T=100,N=64):
    X=raw(q,c,a,b,T,N); E=np.full((N,)*3,c,np.int32)
    for (x,y,z),v in hist(a,b,T).items(): E[x+N//2,y+N//2,z+N//2]=(c+v)%q
    return np.array_equal(X,E)
ok('six and four unit errors: raw 3-D rule = integer history at q=5,c=2; 6,3; 8,2; 8,3; 1000,500',
   all(same(q,c,{},six) and same(q,c,*four) for q,c in((5,2),(6,3),(8,2),(8,3),(1000,500))))
ok('control: levels 0 or q-1 too close (q=8,c=1; q=4,c=1) break it',not same(8,1,{},six) and not same(4,1,{},six))
f=hist(*four,152); ok('four units: one glider and at most two blinkers left',max(f)[0]>=28 and len(f)<=6,len(f))
f5=dict(six);f5.pop(RING[0]);n5=len(hist({},f5,100)); ok('control: gun with one corner missing is not a gun (chaotic)',n5>1000,n5)
# 3 classification of flat backgrounds
L=[l for l in out('flat',2,8).splitlines()]; good=True
for l in L:
    q,c=map(int,re.match(r'q=(\d+) c=(\d+)',l).groups()); g=dict(re.findall(r'(\S+):(\S+)',l)); inert=int(re.search(r'inert (\d+)',l)[1])
    s1,s2=map(int,re.search(r'six: (\d+) -> (\d+)',l).groups())
    if q==2: want=l.count('G')==0 and s1==s2==6
    elif q==3 and c==1: want=l.count('G')==0 and s1==s2==6 and inert==272
    elif c==0: want=l.count(':G')==6 and inert==0
    elif c==1: want=l.count(':G')==2 and inert==272 and s1>10**4
    else: want=l.count(':G')==2 and inert==272 and (s1,s2)==(132,164)
    good&=want
ok('five regimes of flat space, q=2..8, all c (up to c -> q-1-c)',good and len(L)==19,len(L))
# 4 all patterns of 3 and 4 unit errors in a 3x3x3 box
o=out('small2',0,0,3,30,3); ok('3 units in a 3-box: inert, bounded or chaotic, no glider','classes 259' in o and 'RESOLVED' not in o and 'THIN' not in o)
o=out('small2',0,0,4,30,3); ok('4 units in a 3-box: 22 of 3035 classes send off one glider, no gun','classes 3035' in o and o.count('RESOLVED osc')-2==22 and 'THIN' not in o)
# 5 glider meets one unit error
o=out('collide',0,0); ok('glider meets one unit error: 1230 pass, 5 reflect, 335 chaotic',all(k in o for k in('total 1570',' 1230 M10(+++)x1',' 5 M10(---)x1',' 335 chaos')))
# a glider kept between two one-cell mirrors: exact periodic signal loop
A={(0,0,-1):-1,(0,-1,0):-1,(-1,0,0):-1};B={(0,0,0):-2,(4,4,4):-1,(-12,-12,-12):-1};x,y=A,B;n=0
while n<200:
    x,y=y,step(x,y);n+=1
    if x==A and y==B: break
ok('glider between two one-cell mirrors at distance 16 returns exactly after 156 ticks',n==156,n)
# 6 silent backgrounds: gun on top of an exact diagonal wave
N=60; g=np.arange(N); u=(g[:,None,None]+g[None,:,None]+g[None,None,:])
rng=np.random.default_rng(1); prof=rng.integers(-3,4,N); W=lambda t:prof[(u-t)%N].astype(np.int32)
def addd(A,d):
    A=A.copy()
    for (x,y,z),v in d.items(): A[x+N//2,y+N//2,z+N//2]+=v
    return A
S=Sim(0,W(0),addd(W(1),six),0).to(100); ok('gun on a random diagonal wave = wave + gun, 101 ticks',np.array_equal(S.b,addd(W(101),hist({},six,100))))
S=Sim(0,W(0),W(1),0).to(100); ok('control: the wave itself is exact',np.array_equal(S.b,W(101)))
# a non-silent background: neighbour sums +-1 present; the same six errors do not follow the gun
code=((g[:,None,None]+3*g[None,:,None]+5*g[None,None,:])%12<=1); u1=np.where(rng.random((N,)*3)<.5,1,-1)*code; u2=np.where(rng.random((N,)*3)<.5,1,-1)*code
S=Sim(0,u1,addd(u2,six),0).to(40); T=Sim(0,u1,u2,0).to(40); D=S.b-T.b; ok('control: on the (non-silent) code vacuum the six errors do something else',np.count_nonzero(D)>1000,np.count_nonzero(D))
# 7 random errors
from melt import melt
t={}
for p,Nb in((.03,64),(.01,80),(.003,112),(.001,144)):
    o=melt(Nb,p,5); t[p]=o[-1][0]; assert o[-1][1]>.5
print('   half-melting time',t); y=[t[p]*p**(2/3) for p in t]
ok('half-melting time over p^(-2/3) lies in 1.5..3.7, and above the proved 0.36',all(1.5<v<3.7 for v in y),[round(v,2) for v in y])
rg=np.random.default_rng(3); Nb=96
def nb(a): return sum(np.roll(a,d,ax) for ax in range(3) for d in(1,-1))
def noise(p):
    a=((rg.random((Nb,)*3)<p)*np.where(rg.random((Nb,)*3)<.5,1,-1)).astype(np.int32)
    while True:
        hot=np.abs(nb(a))>1
        if not hot.any(): return a
        a[nb(hot.astype(np.int32))>0]=0
a,b=noise(.03),noise(.03); d=[np.count_nonzero(a)/Nb**3,np.count_nonzero(b)/Nb**3]
S=Sim(0,a,b,0).to(400); ok('control: noise with every |neighbour sum|<=1 stays frozen for 400 ticks',np.array_equal(S.a,a) and np.array_equal(S.b,b),'density %.4f %.4f'%tuple(d))
# kernel control
A=rg.integers(0,8,(12,14,16)).astype(np.int32);B=rg.integers(0,8,(12,14,16)).astype(np.int32);S=Sim(8,A,B,0).to(7);x,y=A,B
for _ in range(7): x,y=y,numpy_step(8,x,y)
ok('fast 3-D kernel = numpy step',np.array_equal(S.b,y))
if '--lean' in sys.argv:
    r=subprocess.run(['lean','Gun.lean'],capture_output=True,text=True).stdout
    ok('Lean',r.count('depends on axioms: [propext, Classical.choice, Quot.sound]')==9 and 'error:' not in r and 'sorry' not in r)
print('all as expected' if not bad else 'NOT as expected: %s'%bad)
