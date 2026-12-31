# K3 check: raw 3-D rule in numpy (own code) against the statements of REPORT.md.  Tests fixed before the run.
import numpy as np, itertools, random, sys, time
sys.path.insert(0,'.')
import line as LN
from g2 import evolve,place,rl,at
import refresh as RF, lampper as LP
from many import alive
t00=time.time();bad=[]
def ck(n,ok,*i): print('ok  ' if ok else 'BAD ',n,*i,flush=True); bad.extend([] if ok else [n])
# ---- raw rule
def bgf(A,B,L):
    x,y,z=np.indices((A,B,L)); return lambda t:(t//2+x+y)%2
def step(p,c): return c,((sum(np.roll(c,s,a) for a in range(3) for s in(1,-1))+1)//3-p)%2
rng=random.Random(11)
# 1. one line: one flip = one inserted symbol; checksum decodes
def words(n): return [b for b in itertools.product((0,1),repeat=n) if not any(b[i]&b[i+1] for i in range(n-1))]
n=10;ok=True;seen={};amb=0;raw={};rawamb=0
for b in words(n):
    U=[-2*i for i in range(n) if b[i]]
    for z in range(-2*n-4,8,2):
        R,Lf=LN.final({u-1 for u in U},{u for u in U}^{z},0)
        r=[int(-2*i in R) for i in range(-4,n+4)];x=[0]*4+list(b)+[0]*4;i=-z//2+4
        s=int(x[i]==0 and x[i-1]==0)
        ok&= x[:i]+[s]+x[i:-1]==r and len(Lf)==1
        k=(sum((j+1)*b[j] for j in range(n))%(n+1),tuple(r[4:4+n+1])); amb|=seen.setdefault(k,b)!=b; rawamb|=raw.setdefault(k[1],b)!=b
ck('one flip among/beside in the same column = exactly one inserted symbol + one left mover',ok)
ck('checksum mod n+1 decodes every case; without it words collide (control)',not amb and rawamb)
sz=[max(sum(1 for b in words(m) if sum((j+1)*b[j] for j in range(m))%(m+1)==a) for a in range(m+1)) for m in (6,10,14)]
print('     best code sizes for n=6,10,14:',sz,'of',[len(words(m)) for m in(6,10,14)])
# 1b. an all-seeing reader: known tick -> one parity bit is enough; unknown tick -> two words can end in the same world
def hit(b,tick,z,T=60):
    P,C={-2*j-1 for j in range(len(b)) if b[j]},{-2*j for j in range(len(b)) if b[j]}
    for t in range(T+1):
        if t:P,C=LN.step(P,C)
        if t==tick:C=set(C)^{z}
    return frozenset(P),frozenset(C)
W=[b for b in words(7) if sum(b)%2==0];S={};same=False
for b in W:
    for z in range(-17,6):
        same|=S.setdefault(hit(b,0,z,0),b)!=b
ck('known tick: words of even weight, one flip each, never give the same world',not same)
S={};tw=None
for b in words(5):
    for tick in range(8):
        for z in range(-12+tick,8+tick):
            q=S.setdefault(hit(b,tick,z,30),(b,tick,z))
            if q[0]!=b and sum(b)==sum(q[0])>0 and abs(sum(b)-sum(q[0]))%2==0:tw=tw or (q,(b,tick,z))
ck('unknown tick: two words of equal parity end in exactly the same world',tw is not None,tw)
# 2. number of movers changes by at most one per flip, in any state
def NR(P,C): # right movers of the state (slice t, t+1)
    iso=sum(1 for z in P if z-1 not in C and z+1 not in C)+sum(1 for z in C if z-1 not in P and z+1 not in P)
    return sum(z+1 in C for z in P)+iso
ok=True;ch=set()
for bits in itertools.product((0,1),repeat=10):
    P={i for i in range(10) if i%2 and bits[i]};C={i for i in range(10) if i%2==0 and bits[i]}
    a=NR(P,C);ok&=a==NR(*LN.step(P,C));f=LN.final(P,C,0);ok&=a==len(f[0])
    for z in range(-1,11):
        P2,C2=set(P),set(C);(C2 if z%2==0 else P2).symmetric_difference_update({z});ch.add(NR(P2,C2)-a)
ck('right movers: formula conserved, equals the final count; one flip changes it by at most 1',ok and ch=={-1,0,1},ch)
# 3. copies, raw 3-D, torus 18x18x160
A,B,L=18,18,160;bg=bgf(A,B,L)
def start(cols,dens=.25):
    p,c=bg(0).copy(),bg(1).copy()
    for i,j in cols:
        for z in range(L):
            if rng.random()<dens:p[i,j,z]^=1
            if rng.random()<dens:c[i,j,z]^=1
    return p,c
cols=[(3*i+1,3*j+1) for i in range(6) for j in range(6)]
p,c=start(cols);P,C=p.copy(),c.copy();dirty=[(0,0),(1,0),(2,2),(3,2),(2,3),(4,4),(5,0)];M=np.zeros((A,B),bool)
for i,j in dirty:M[3*i:3*i+3,3*j:3*j+3]=True
nr=np.random.default_rng(3);ok=True;hurt=0
for t in range(150):
    p,c=step(p,c);P,C=step(P,C)
    fl=M[:,:,None]&(nr.random((A,B,L))<.02);C=C^fl
    d=(c!=C);ok&=not d[~M].any()
    if t==149:hurt=sum(d[3*i+1,3*j+1].any() for i,j in dirty)
ck('7 of 36 blocks rewritten at random at every tick for 150 ticks: the 29 others exactly right',ok and hurt==7,'spoilt',hurt)
def spoilt(sp,err,T=60):
    cols=[(sp*i,sp*j) for i in range(18//sp) for j in range(18//sp)]
    p,c=start(cols,.1);P,C=p.copy(),c.copy();C[err]^=1
    for t in range(T):p,c=step(p,c);P,C=step(P,C)
    d=(c!=C);return sum(d[k].any() for k in cols)
ck('control: at column distance 2 one error between two copies spoils both; at distance 3 one at most',max(spoilt(2,(7,6,z)) for z in range(70,80))>=2 and max(spoilt(3,(7,6,z)) for z in range(70,80))<=1)
# 4. the vote, raw 3-D, all 16 inputs, against the formula of Vote.lean
A,B,L=9,9,90;bg=bgf(A,B,L);o=(4,4,45);m=12
def V(a,b,c,d,t,x,y,z):
    f=a+b+c+d>=3
    if (x,y) in((1,0),(-1,0)): return (a if x==1 else b) and (z==t-m or f and t>=m+2 and z==m+2-t)
    if (x,y) in((0,1),(0,-1)): return (c if y==1 else d) and (z==m-t or f and t>=m+2 and z==t-m-2)
    return (x,y)==(0,0) and f and t==m+1 and z==0
def fld(inp,t):
    F=bg(t).copy()
    for x,y in((1,0),(-1,0),(0,1),(0,-1),(0,0)):
        for z in range(-44,45):
            if V(*inp,t,x,y,z):F[o[0]+x,o[1]+y,o[2]+z]^=1
    return F
ok=True
for inp in itertools.product((0,1),repeat=4):
    p,c=fld(inp,0),fld(inp,1)
    for t in range(2,40):p,c=step(p,c);ok&=np.array_equal(c,fld(inp,t))
ck('majority gate: exact for all 16 inputs, 40 ticks, whole box',ok)
# 5. the memory that votes on itself
n=5;F,st=RF.build(n)
c_,r_,t_=st[-1];P,C=RF.run(1,F,t_+30);R,Lf=rl(P,C,t_+30)
ck('5 periods, bit 1: carrier in place, all marks are free movers; bit 0: no carrier',RF.has(P,C,t_+30,c_,r_) and len(R)+len(Lf)==len(C)==len(P) and not RF.has(*RF.run(0,F,t_),t_,c_,r_))
rg=random.Random(2);seqs=[['p']*n,['q']*n,['l']*n]+[[rg.choice(['','p','q','l']) for _ in range(n)] for _ in range(12)]
ck('one wrong copy per period (any of the three, 15 sequences, both bits): carrier right after every period',all(all(RF.right(m_,F,st,ks)) for ks in seqs for m_ in(0,1)))
ck('control: two wrong copies in one period: carrier wrong',not any(RF.right(m_,F[:9],st[:2],[k])[0] for k in('pq','pl','ql') for m_ in(0,1)))
ck('the vote itself: only the counted mark of one copy flipped: still right after that period',all(RF.right(m_,F[:9],st[:2],[k])[0] for k in 'PQl' for m_ in(0,1)))
# translation (-1,-5) per period, 26 ticks, z+18; run started 40 ticks earlier; the 7 rows in the middle of the run
back=40;M=[((0,0),0,1)]+F;Pp,Cc=place([(q,z-s*(-back)*-1 if False else z-s*back,s) for q,z,s in M]);H={}
for t in range(-back,260):
    H[t]=frozenset(Cc);Pp,Cc=evolve(Pp,Cc,1)
win=lambda t,lo,hi:{q for q in H[t] if lo<=q[1]<=hi}
ok=all({(x-1,y-5,z+18) for x,y,z in win(t,-14,-8)}==win(t+26,-19,-13) for t in range(-back,233))
R=[q for q in win(259,-19,-8)];Rr=[q[2] for q in R if (q[0],q[1],q[2]-1) in H[258]];Ll=[q[2] for q in R if (q[0],q[1],q[2]+1) in H[258]]
ck('periods repeat: 7 rows at (t+26, x-1, y-5, z+18) equal the 7 rows before, at the end left and right movers are apart',ok and len(R)==len(Rr)+len(Ll) and max(Ll)<min(Rr)-3)
# 6. an error in the neighbouring column can defeat the one-line code (reader of that column only)
n=8;out={}
for b in words(n):
    P0,C0=place([((0,0),-2*j,1) for j in range(n) if b[j]])
    for z in range(-23,10,2):
        P,C=evolve(P0,C0,60,{0:[(1,0,z)]});k=(sum((j+1)*b[j] for j in range(n))%(n+1),tuple(int((0,0,-2*j+60) in C) for j in range(-3,n+6)))
        out.setdefault(k,{}).setdefault(b,z)
col=[(k,v) for k,v in out.items() if len(v)>1];(k,v)=col[0];(b1,z1),(b2,z2)=list(v.items())[:2]
A,B,L=9,9,200;bg=bgf(A,B,L)
def rawrun(b,z,T=60):
    p,c=bg(0).copy(),bg(1).copy()
    for j in range(n):
        if b[j]:p[4,4,100-2*j-1]^=1;c[4,4,100-2*j]^=1
    c[5,4,100+z]^=1
    for t in range(T):p,c=step(p,c)
    d=c!=bg(1+T);return [int(d[4,4,100-2*j+T]) for j in range(-3,n+6)],d
r1,d1=rawrun(b1,z1);r2,d2=rawrun(b2,z2)
ck('error beside: two words of equal checksum look alike in their column (raw 3-D), the worlds differ',r1==r2==list(k[1]) and (d1!=d2).any(),b1,z1,b2,z2)
# 7. the lamp
P0,C0=map(set,LP.LAMPS['A']);tot=off=0
from t3 import step3
P,C=P0,C0
for _ in range(50):P,C=step3(P,C)
for ph in range(2):
    for x in range(-1,4):
        for y in range(-1,4):
            for z in range(-2,3):
                if (x+y+z+51+ph)%2:continue
                tot+=1;off+=not alive(P,C^{(x,y,z)},60)
    P,C=step3(P,C)
par={(x+y+z+1)%2 for x,y,z in C0}|{(x+y+z)%2 for x,y,z in P0}
ck('lamp A (four cells): on for 400 ticks; no single flip near it switches it off',alive(P0,C0,400) and off==0 and par=={0},tot,'flips')
P1,C1=map(set,LP.LAMPS['pair of columns']);offs=0
for _ in range(60):P1,C1=step3(P1,C1)
offs=sum(not alive(P1,C1^{(x,y,z)},60) for x in(-1,0,1) for y in(-1,0,1,2) for z in range(-3,4))
ck('control: the two-column emitter can be switched off by one flip',offs>0,offs)
print('time %.0f s'%(time.time()-t00));print('all as expected' if not bad else 'FAILED '+str(bad))
