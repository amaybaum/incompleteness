"""Re-verifies every computational claim of REPORT.md.  python3 check.py  (< 60 s, one process, numpy + g++)."""
import time,itertools,io,contextlib; T00=time.time()
from core import *
import importlib
def say(*a): print(f'[{time.time()-T00:5.1f}s]',*a,flush=True)
with contextlib.redirect_stdout(io.StringIO()): import t1
rng=np.random.default_rng(5)
# 0 kernel
a,b=(rng.integers(0,8,(6,5,7)) for _ in 'ab'); s=Sim(8,a,b,0).to(9)
for _ in range(9): a,b=b,numpy_step(8,a,b)
assert (s.b==b).all() and (s.a==a).all(); say('C++ kernel = numpy six-neighbour rule')
# 1 scattering + receiver, full 3-D on 4x4xL, four rounds
say('scattering identity recomputed (in t1)')
bits=[1,0,0,1];n=4;h=(n*1628+600)//3+60;w=np.arange(-h,h)
s=Sim(8,t1.field(t1.init(bits,w,-1)),t1.field(t1.init(bits,w,0)),0);c=slice(h-90,h+91);read=[]
for i in range(n):
    read.append(int(s.to(i*1628+660).b[0,0,h+72])); s.to((i+1)*1628)
    assert (s.b[:,:,c]==t1.field(t1.init([],w,0))[:,:,c]).all() and (s.a[:,:,c]==t1.field(t1.init([],w,-1))[:,:,c]).all() or i<n-1 and (s.b[:,:,c]==t1.field(t1.init(bits,w,0))[:,:,c]).all()
assert read==[4,3,3,4]; say('1628 receiver, full 3-D, four rounds, reads',read,'and resets')
# 2 finite transverse extent
def patch(d,N,K):
    x=np.arange(N)-N//2;m=((-1)**(x%2))[None,:]*(x[:,None]+x[None,:]==0)*(abs(x)[:,None]<=K); return 3+m[:,:,None]*d[None,None,:]
hh=110;w2=np.arange(-hh,hh);out=[]
for K in (4,8,16,32):
    N=2*K+24;A,B=t1.init([1],w2,-1),t1.init([1],w2,0);s=Sim(8,patch(A,N,K),patch(B,N,K),0);t=0
    while True:
        A,B=B,step1(A,B);t+=1;s.to(t)
        if (s.b[N//2,N//2,20:-20]!=3+B[20:-20]).any(): break
    out.append((K,t))
assert [t for _,t in out]==[25,49,95,173]; say('sheet cut to half-width K: axis first wrong at tick',out)
# 3 single errors in the receiver
N=16;h=350;w=np.arange(-h,h);bad=spoil=0;nn=12
F0=[(t1.field(t1.init([k],w,-1),N,N),t1.field(t1.init([k],w,0),N,N)) for k in(0,1)]
ref=[Sim(8,*F0[k],0).to(660).b.copy() for k in(0,1)]
for k in range(nn):
    z=[v.copy() for v in F0[k%2]]; e=(int(rng.integers(-3,4)),int(rng.integers(-3,4)),h+int(rng.integers(-90,91))); z[int(rng.integers(2))][e]+=rng.choice([-1,1])
    B=Sim(8,*z,0).to(660).b; d=int((B[:,:,h-90:h+91]!=ref[k%2][:,:,h-90:h+91]).sum()); bad+=B[0,0,h+72]!=ref[k%2][0,0,h+72]; spoil+=d>1
say('receiver, one one-level error within the core: spoiled runs',spoil,'wrong reads',bad,'of',nn); assert spoil>0
# 4 vacuum melts / confined
N=97;c=N//2;row=[]
a=np.full((N,)*3,3);b=a.copy();b[c,c,c]+=1;b[c+2,c,c]+=1;s=Sim(8,a,b,0)
for t in(20,40,80,120): s.to(t);m=np.argwhere(s.b!=3)-c;row.append((t,int(abs(m).max()),len(m)))
assert row==[(20,3,42),(40,10,662),(80,21,9410),(120,34,44006)]; say('two one-level errors in the flat 8-level vacuum: (tick, reach, cells)',row)
N=64;row=[]
for p in(1e-3,1e-2):
    a=np.full((N,)*3,3);b=a.copy()
    for z in(a,b): m=rng.random(z.shape)<p;z[m]+=rng.choice([-1,1],m.sum())
    s=Sim(8,a,b,0);row.append([p]+[round(float((abs(s.to(t).b-3)>=2).mean()),3) for t in(50,100,200,350)])
say('density of one-level errors -> fraction with |d|>=2 at t=50,100,200,350 (uniform = 0.625)',row); assert all(abs(r[-1]-.625)<.03 for r in row[-1:]) and row[0][-1]>.3
N=49;c=N//2;conf={}
for q in range(2,9):
    for b0 in range(q):
        A=np.full((N,)*3,b0);B=A.copy()
        for z in(A,B): z[c-2:c+3,c-2:c+3,c-2:c+3]=rng.integers(0,q,(5,5,5))
        m=np.argwhere(Sim(q,A,B,0).to(60).b!=b0)-c;conf[q,b0]=int(abs(m).max()) if len(m) else 0
quiet=[k for k,v in conf.items() if v<=2]; assert quiet==[(2,0),(2,1),(3,1)]; say('uniform static media q=2..8 that confine a random blob:',quiet)
# 5 slabs
N=48;y=np.arange(N);B=np.broadcast_to(((y%4)>=2).astype(int)[None,:,None],(N,)*3).copy();A,D=B.copy(),B.copy()
for z in(A,D): z[20:26,24:26,20:26]=rng.integers(0,2,(6,2,6))
m=np.argwhere(Sim(2,A,D,0).to(20).b!=B);assert set(m[:,1])<={24,25}; say('two-level slab medium: damage stays in its slab, in-plane reach',int(abs(m[:,0]-23).max()))
# 6 scanner, delay = angle, timing
def capture(mod):
    f_=io.StringIO()
    with contextlib.redirect_stdout(f_): importlib.import_module(mod)
    return f_.getvalue()
o=capture('t8'); assert "p_d: [1.0, 0.75, 0.25, 0.0, 0.25, 0.75]" in o and 'four clicks True' in o and 'distinct 11,12: 46 48' in o and '{np.int64(0)}' in o; say('scanner tables, 3-D run, four clicks, index step = 8-tick delay')
o=capture('t9'); assert 'together clicks ({1: (0, 49), 4: (49, 49)}, 0.625)' in o and 'always clicks ({1: (1176, 1176), 4: (1176, 1176)}, 1.0)' in o; say('timing: co-launched analyser certifies B never (s=1); free-running analyser always')
o=capture('t10'); assert 'lead clicks [False, True, True, True' in o and 'min/max 0 17' in o and 'source 0 fires [0, 0]' in o; say('one-tick lead suffices; the 75% reader fires on 1,2,4 only')
assert max(.5+3/8*p1+1/8*p4-1/4*(p0+p2) for p0,p1,p2,p4 in itertools.product(np.linspace(0,1,11),repeat=4) if p1<=p0+p2+1e-12)<=.75+1e-9
# 7 front, ray
o=capture('t11'); print(o); assert '(8, 3): 8' in o and 'speed 1/2 plane pulse exact' in o; say('front bound, sharpness, nine-level ray')
o=capture('t14'); assert 'all 16' in o; say('5152 cycle and 4x4 comparison table')
# 8 handedness
from t16b import odd,nb,Fold,chiral
F=chiral();mir=F[:,(-np.arange(4))%4,:];tot=lambda G,T:int(sum(x-y for x,y in odd(G,(1,2,4),T)))
assert [tot(F,1),tot(F,3),tot(mir,3),tot(Fold,3)]==[0,19,-19,0]; say('no-wrap mirror-odd response: chiral +19, mirror -19, old template 0')
# 9 Maxwell decoder
from t15 import experiment
r=experiment((2,2,1),24,24**6);e=experiment((2,2,1),24,24**6,False);v=experiment((2,2,1),24,1,False,2/3**.5)
assert r[0]==.3092 and e[0]==.3078 and r[2]<1e-12 and v[2]<1e-12 and v[1]>1; say('Maxwell readout: rounded',r[:2],'no lattice rule at all',e[:2],'; Gauss zero also at speed 2c, residual',v[1])
o=capture('t13'); assert 'F [(832, 820), (832, 820), (832, 820), (832, 820)]' in o and 'mirror [(820, 832)' in o and 'q=64 same probe: True' in o and 'analyser table ok' in o; say('handed counts 832/820 (gone at q=64), four-corner analyser table; '+o.strip().split('ok\n')[-1].replace('\n','; '))
o=capture('t12'); assert 'broadcast ok' in o; say('octahedral broadcast rebuilt, q=2,8, N=8,16')
say('all as expected')
