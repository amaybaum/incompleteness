from core import *
import t1
# two one-level errors two sites apart on one slice, q=8, base 3
N=129;c=N//2
a=np.full((N,)*3,3);b=a.copy();b[c,c,c]+=1;b[c+2,c,c]+=1
s=Sim(8,a,b,0);out=[]
for t in(5,10,20,40,80,120,160):
    s.to(t);m=np.argwhere(s.b!=3)-c; out.append((t,int(abs(m).max()),len(m)))
print('two-cell seed: (tick, reach, changed cells)',out,flush=True)
# 1-D sheet-symmetric errors in the receiver: random one-level errors on the axis, applied to the whole infinite sheet
rng=np.random.default_rng(0);h=700;w=np.arange(-h,h)
for p in(0.003,0.03,0.2):
    good=0;mx=[]
    for k in range(20):
        A,B=t1.init([k%2],w,-1),t1.init([k%2],w,0)
        for z in(A,B): m=rng.random(z.shape)<p; z[m]+=rng.choice([-1,1],m.sum())
        for t in range(1628):
            A,B=B,step1(A,B)
            if t==659: v=3+B[h+72]
        good+= v==3+k%2; mx.append(int(abs(B).max()))
    print('sheet-symmetric noise',p,'reads right',good,'of 20; max displacement at 1628',max(mx),flush=True)
# free pulse sheet with a single +-1 error in its way
N=32;Lz=150
x,y=np.meshgrid(np.arange(N),np.arange(N),indexing='ij');mk=((-1)**(y%2))*((x+y)%4==0)
w=np.arange(Lz)
def fr(t): return 3+mk[:,:,None]*P(-60,w,t)[None,None,:]   # centred near w=20 at t=0
base=[]
for tr in range(24):
    A,B=fr(-1),fr(0); e=(int(rng.integers(-3,4)),int(rng.integers(-3,4)),int(rng.integers(30,42)));A[e]+=rng.choice([-1,1])
    s=Sim(8,A,B,0);s.to(120);d=int((s.b!=fr(120)).sum()); base.append(d)
print('free pulse, one inert error on its way: changed cells 60 ticks after passage',sorted(base))
