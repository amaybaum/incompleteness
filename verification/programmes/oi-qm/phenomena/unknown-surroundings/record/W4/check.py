"""W4 check. Exact runs only; no random errors anywhere, random starts only."""
import numpy as np, random, itertools
import mirror
def ok(n,c): print(("ok   " if c else "FAIL ")+n,flush=True); assert c,n
rng=np.random.default_rng(1)
# 1 the reversible world with one mirror
R=[mirror.test(1200,s) for s in range(4)]
ok("mirror world: exactly reversed by the inverse map, 4 random starts",all(k for _,k in R))
ok("mirror world: d(2t+6)=n(t), d(2t+7)=d(t) for all late t: every past pair is seen again at twice its time, without end; no other shift fits",all(mirror.delay(r,1200)==[6] for r,_ in R))
ok("control: without the mirror nothing returns (no shift fits)",mirror.delay(mirror.test(1200,7,False)[0],1200)==[])
tag=[]                                                        # follow ONE bit: flip it at the start and list the ticks at which the observer's register differs
for s in range(3):
    g=random.Random(s); L=4000; b=lambda:[g.randint(0,1) for _ in range(L)]; w=[b(),b(),b(),b(),(0,1),1,0]; v=[x[:] if isinstance(x,list) else x for x in w]; v[0][40]^=1
    d=[]
    for t in range(1,1900):
        w,v=mirror.tick(w),mirror.tick(v)
        if w[4]!=v[4]: d.append(t)
    tag.append(d)
ok("one flipped far message bit: the register differs at ticks %s and at no other tick up to 1899"%tag[0],tag[0]==tag[1]==tag[2] and len(tag[0])==6 and all(1.9<b/a<2.3 for a,b in zip(tag[0],tag[0][1:])))
# 2 the best schedule: a door of 1 bit per place, half new, half old; bound N+n <= L is reached
def echo(n): return n//2 if n%2==0 else echo(n//2)           # which bit stands at place n
for n in (8,64,1000):
    W=[echo(j) for j in range(n,2*n)]; new=[echo(j) for j in range(n,2*n) if j%2==0]; old=[echo(j) for j in range(n,2*n) if j%2==1]
    assert sorted(old)==list(range(n//2)) and new==list(range(n//2,n))
ok("places n..2n-1 bring every old bit exactly once and as many new ones: the window law is met with equality",True)
# 3 brute force: small machines never beat the window law (all maps state x word -> state, 2 states, 2 arrivals)
best=0
for f in itertools.product(range(2),repeat=4):               # f[2s+i] = next state
    for L in (1,2,3):
        words=list(itertools.product((0,1),repeat=L)); seen=set()
        for s in (0,1):
            for w in words:
                q=s; h=[q]
                for i in w: q=f[2*q+i]; h.append(q)
                seen.add(tuple(h))
        best=max(best,len(seen)/(2*2**L))
ok("all 16 machines with 2 states: distinguishable histories / (|O| |I|^L) at most 1, reached",best==1)
# 4 endless function needs function under all arrivals: exact lifetimes of all 3-state machines, 2 arrivals, state 0 bad, a reacting law with chance >= 1/4
good=True; uni=0
for f in itertools.product(range(3),repeat=6):
    S=[s for s in (1,2)]                                      # largest set of good states closed under every arrival
    while True:
        T=[s for s in S if f[2*s] in S and f[2*s+1] in S]
        if T==S: break
        S=T
    p={1:1.,2:0.}                                             # start in 1; chance of arrival 1 depends on the state (friendly law: 3/4 for the better arrival)
    v=[0.,1.,1.]
    for _ in range(400): v=[0.]+[max(.25*v[f[2*s]]+.75*v[f[2*s+1]],.75*v[f[2*s]]+.25*v[f[2*s+1]]) for s in (1,2)]
    reach={1}
    for _ in range(3): reach|={f[2*s+i] for s in reach if s for i in (0,1)}
    u=any(s in S for s in reach); uni+=u; good&=(v[1]>1e-9)==u
ok("all 729 machines with 3 states, friendliest law: lasting with a chance that does not fade iff a universal state is reachable (%d do)"%uni,good and 0<uni<729)
# 5 raw rounded rule, 3-D: an endless line that passes the same window three times
def step(o,n): m=sum(np.roll(n,d,a) for a in (0,1,2) for d in (1,-1)); return ((m+1)//3-o)%2
Q=np.load('nline.npz'); g=Q['g'].astype(np.int64); P=[tuple(p) for p in Q['path']]; L=len(P); s=sum((np.roll(g,d,a)!=g).astype(int) for a in (0,1,2) for d in (1,-1))
bg=lambda t:(g+t//2)%2
ok("background: every cell has 2, 3 or 4 unlike neighbours (so it runs unchanged); line of %d cells, box %s, periodic"%(L,g.shape),s.min()>=2 and s.max()<=4)
def line(word,t): D=np.zeros_like(g); [D.__setitem__(P[(p+t)%L],1) for p in word]; return D
M=[p for p in range(0,L-3,4) if rng.random()<.6]; o,n=bg(0)^line(M,0),bg(1)^line(M,1); T=6*L; exact=True; rec=[[],[],[]]; zw=8
cols=[i for i,p in enumerate(P) if p[2]==zw]
for t in range(2,T):
    o,n=n,step(o,n); D=n^bg(t); exact&=(D==line(M,t)).all()
    for k,i in enumerate(cols): rec[k].append(int(D[P[i]]))
d1,d2=cols[1]-cols[0],cols[2]-cols[0]
ok("random message on the line runs unchanged for %d ticks; the window z=%d shows it at three cells, delays 0, %d, %d ticks"%(T,zw,d1,d2),exact and len(cols)==3 and rec[0][:T-60]==rec[1][d1:T-60+d1]==rec[2][d2:T-60+d2] and sum(rec[0])>0)
def crash():
    o,n=bg(0)^line(M,0),bg(1)^line(M,1); n[P[3]]^=1; n[tuple(np.add(P[3],(0,1,0)))]^=1
    for t in range(2,60): o,n=n,step(o,n)
    return ((n^bg(59))!=line(M,59)).any()
ok("control: two extra wrong cells destroy the picture",crash())
# 6 raw rounded rule: the endless reader (three marks on stripes) reads its own past again
K=10
def reader(a,q,T):
    H=T+4; x,y,z=np.indices((K,K,2*H+1)); b=lambda t:(t//2+x+y)%2; S=[]; pp=lambda n,z:(z<0 and z+n>=0 and (z+n)%4==0) or (z>0 and z+2<=n and (n-z)%4==2) or (z==0 and n%2==0 and n>=2)
    for n in (0,1):
        D=np.zeros((K,K,2*H+1),np.int64)
        if n==0: D[4,4,H]=1
        for h in range(-3,4):
            if pp(n,h): D[4,6,H+h]^=1
            if pp(n,-h): D[5,5,H+h]^=1
        for j,c in enumerate(a):
            h=n-2*(1+j*q)
            if c and -H<h: D[6,6,H+h]^=1
        S.append(D^b(n))
    out=[]
    for n in range(2,T+1): S=[S[1],step(*S)]; out.append(int((S[1]^b(n))[5,6,H]))
    return [0,0]+out
new=[int(v) for v in rng.integers(0,2,24)]; w=[new[echo(j)] for j in range(40)]; T=2*(1+39*2+sum(w))+4; c=reader(w,2,T); t=[2*(1+2*j+sum(w[:j]))+1 for j in range(40)]
ok("reader with the word w(2t)=a(t), w(2t+1)=w(t): 40 readings right, contact silent otherwise; bit a(1) read at places 2, 5, 11, 23",[c[k] for k in t]==w and sum(c)==sum(w) and [j for j in range(40) if echo(j)==1]==[2,5,11,23])
print("all as expected")
