"""Own program for the rounded construction of #2117, round 8. Dense arrays, rule written as floor((S+1)/3) - before (mod 2); positions copied from their text, code not."""
import numpy as np, itertools
L=24; O=L//2
def at(a,s): return a[s[0]+O,s[1]+O,s[2]+O]
def put(a,l,v=1):
    for s in l: a[s[0]+O,s[1]+O,s[2]+O]=v
def step(now,old,shift=1):
    S=sum(np.roll(now,d,ax) for ax in range(3) for d in(1,-1)); return ((S+shift)//3-old)%2, now
D=[(-2,0,0),(2,0,0),(-2,1,1),(2,1,1)]; PORT=[(-1,0,0),(1,0,0),(-1,1,1),(1,1,1)]
F0=[(-2,2,0),(2,-1,1)]
C=[(-2,2,1),(-2,-1,0),(-2,0,-1),(2,-1,0),(2,2,1),(2,1,2)]
R=[(0,1,0),(-1,2,2),(-1,-1,-1),(-1,-1,1),(-1,2,0),(-1,0,2),(1,-2,0),(1,-1,1),(1,0,2),(1,1,-1)]
SW=[(0,-1,0),(0,1,2)]; EX=[(-1,-2,0),(1,2,0)]
def run(bits,ab,extra=(),T=7,shift=1):
    now=np.zeros((L,)*3,int); old=now.copy()
    for s,b in zip(D,bits): put(now,[s],b)
    put(now,F0); put(old,C+R+list(extra))
    for s,b in zip(SW,ab): put(old,[s],b)
    h=[now]
    for _ in range(T): now,old=step(now,old,shift); h.append(now)
    return h
rd=lambda a,l:tuple(int(at(a,s)) for s in l)
sec=lambda l,t:{(sum(s)+t)%2 for s in l}
print('sector (coordinate sum + tick) of data, fixed ones, contact, detector, switches, extra, ports at 3:',sec(D,0),sec(F0,0),sec(C,-1),sec(R,-1),sec(SW,-1),sec(EX,-1),sec(PORT,3))
for shift,name in((1,'floor((S+1)/3)'),(0,'floor(S/3), control')):
    good=True; tab={}
    for ab in itertools.product((0,1),repeat=2):
        hs={}
        for b in itertools.product((0,1),repeat=4):
            x,p,u,v=b; h=run(b,ab,shift=shift); hs[b]=[rd(h[t],PORT) for t in range(1,8)]
            good&= rd(h[2],D)==(1-x,p^v,u^x,1-v)
            if ab==(1,0):
                r=hs[b][2]; good&= (1^r[2]^u,1^r[1]^v)==(x,p)
        tab[ab]=[len({tuple(v[:t]) for v in hs.values()}) for t in(3,5,7)]
    ex=len({rd(run(b,(1,0),EX,3,shift)[3],PORT) for b in itertools.product((0,1),repeat=4)})
    print(name,'| contact and known-partner reading right for all 64 starts:',good,'| distinct histories ticks 3,5,7:',tab,'| two extra detector bits, port states at tick 3:',ex)
# their digits seen as our cells: does an independent change in the OTHER world alter anything? (same run plus random filling of the other world)
rng=np.random.default_rng(1); I=np.indices((L,)*3).sum(0)%2; ok=True
for _ in range(20):
    b=rng.integers(0,2,4); ab=rng.integers(0,2,2); h=run(b,ab,T=5)
    now=h[0].copy(); old=np.zeros((L,)*3,int); put(old,C+R); [put(old,[s],k) for s,k in zip(SW,ab)]
    now=now|(rng.integers(0,2,now.shape)*(I==1)); old=old|(rng.integers(0,2,now.shape)*(I==0))
    for t in range(1,6):
        now,old=step(now,old); ok&= all(at(now,s)==at(h[t],s) for s in D+PORT if (sum(s)+t)%2==0)
print('random filling of the other world changes no reading of data or ports:',ok)
