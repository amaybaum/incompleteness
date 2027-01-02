# Second program: raw two-slice law on sets of sites in Z^3 (no box, no half-lattice trick). Run with "lean PATH" to recheck Lean.
import itertools, random, sys, time, subprocess
t0=time.time(); bad=0
def ok(name,c):
    global bad; print(('ok   ' if c else 'FAIL ')+name); bad+=not c
E6=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(old,new,act):           # act: counts of deviating neighbours at which a cell changes
    cnt={}
    for (x,y,z) in new:
        for (a,b,c) in E6:
            k=(x+a,y+b,z+c); cnt[k]=cnt.get(k,0)+1
    return old ^ {k for k,n in cnt.items() if n in act}
def split(sites,odd_first=True):  # one half of the world: slice 0 holds one parity, slice 1 the other
    o={s for s in sites if sum(s)%2}; e=set(sites)-o
    return (o,e) if odd_first else (e,o)
def first_diff(A,B,r,T,acts=((2,3,4),)):
    (a,b),(c,d)=A,B
    for n in range(T):
        if (r in a)!=(r in c): return n
        act=acts[n%len(acts)]
        a,b=b,step(a,b,act); c,d=d,step(c,d,act)
    return None
row=lambda D:{(0,0,0),(2,0,0)}|{(x,0,0) for x in range(3,D+2,2)}
# 1 even D: attained, time 3D-7
good=True
for D in range(4,62,2):
    S=row(D); n=first_diff(split(S),split(S-{(0,0,0)}),(D,0,0),3*D)
    good&= len(S)==D//2+2 and n is not None and n<=3*D-7
ok('even D=4..60: N=D/2+2 sites carry the difference by tick 3D-7',good)
S={(0,0,0),(2,0,0),(3,0,0)}; ok('D=2, N=3',first_diff(split(S),split(S-{(0,0,0)}),(2,0,0),20) is not None)
ok('D=1, N=2',first_diff(split({(0,0,0),(2,0,0)}),split({(2,0,0)}),(1,0,0),9) is not None)
S={(0,0,0),(2,0,0),(4,0,0)}; ok('D=3, N=3',first_diff(split(S),split(S-{(0,0,0)}),(3,0,0),20) is not None)
# 2 odd D
good=True
for D in list(range(9,62,2))+[101,201]:
    S={(0,0,0),(1,1,0),(3,1,0),(D,1,0)}|{(x,0,0) for x in range(5,D-1,2)}
    n=first_diff(split(S),split(S-{(0,0,0)}),(D,0,0),3*D); good&= len(S)==(D+3)//2 and n is not None
ok('odd D=9..61, 101, 201: N=(D+3)/2',good)
S={(0,0,0),(5,0,0),(7,0,0),(1,1,0),(3,1,0)}; ok('D=7, N=5',first_diff(split(S),split(S-{(0,0,0)}),(7,0,0),200) is not None)
# 3 D=5: with one sending cell on the axis of the receiver 4 sites fail (both boxes, orbits followed to their return); one step off the axis they suffice
def one(cells,D,N):
    hits=0
    for R in itertools.combinations([c for c in cells if c!=(0,0,0)],N-1):
        for of in (True,False):
            (a,b),(c,d)=split(set(R)|{(0,0,0)},of),split(R,of); s=(a,b,c,d)
            while True:
                if ((D,0,0) in a)!=((D,0,0) in c): hits+=1;break
                a,b=b,step(a,b,(2,3,4)); c,d=d,step(c,d,(2,3,4))
                if (a,b,c,d)==s: break
    return hits
bx=lambda D:([(x,0,0) for x in range(D+2)],[(x,y,0) for x in range(D+1) for y in(0,1)])
ok('D=5, sender on the axis: no signal with 4 sites',sum(one(c,5,4) for c in bx(5))==0)
ok('control: same search finds D=3 (3 sites) and D=7 (5 sites)',sum(one(c,3,3) for c in bx(3))>0 and one(bx(7)[1],7,5)==6)
ok('D=5, sender on the axis: 5 sites suffice',one(bx(5)[0],5,5)+one(bx(5)[1],5,5)>0)
S={(0,1,0),(1,0,0),(3,0,0),(5,1,0)}; ok('D=5, sender beside the axis: 4 sites suffice',first_diff(split(S),split(S-{(0,1,0)}),(5,0,0),20)==8)
# 4 other laws: the same row works iff 2 is an acting count
A=[set(c) for k in range(6) for c in itertools.combinations((2,3,4,5,6),k)]
D=20;S=row(D);res={}
for a in A: res[tuple(sorted(a))]=first_diff(split(S),split(S-{(0,0,0)}),(D,0,0),3*D,(a,)) is not None
ok('row carries for exactly the 16 of 32 sets that contain 2',all(v==(2 in k) for k,v in res.items()) and sum(res.values())==16)
# 5 rows with side rods: counts 5 and 6
def rods(s,D): return {(x,)+l for x in range(0,D+2) for l in [(1,0),(-1,0),(0,1),(0,-1)][:s]}
for a,s in (((5,),3),((5,6),3),((6,),4)):
    S=row(D)|rods(s,D); ok('acting %s: row with %d full rods'%(a,s),first_diff(split(S),split(S-{(0,0,0)}),(D,0,0),3*D,(a,)) is not None)
# 6 tubes for smallest acting count 3 and 4 (from tube.cpp), random change at one end
random.seed(1)
def tube(cells,p,Lx,a,D,tries=60):
    M={(x,y,z) for x in range(Lx) for (q,y,z) in cells if x%p==q}
    for t in range(tries):
        N=M^{(x,y,z) for x in range(-3,1) for y in(0,1) for z in(0,1) if random.random()<.5}
        for of in (True,False):
            if first_diff(split(M,of),split(N,of),(D,0,0),500,(a,)) is not None or first_diff(split(M,of),split(N,of),(D,1,0),500,(a,)) is not None: return True
    return False
c3=[(0,1,0),(1,0,0)] ; 
for a in itertools.chain(*[itertools.combinations((3,4,5,6),k) for k in range(1,5)]):
    if a[0]==3: ok('acting %s: 1 site per cell of way carries over 24'%(a,),tube([(0,0,0),(1,1,0)],2,28,a,24) or tube([(0,0,0),(1,1,1)],2,28,a,24) or tube([(0,0,0),(1,0,0)],2,28,a,24))
    if a[0]==4: ok('acting %s: 2 sites per cell of way carry over 24'%(a,),tube([(0,0,0),(0,1,1),(1,0,1),(1,1,0)],2,28,a,24))
# 7 census of (law, uniform history)
def hist(T):
    f0,f6=0 in T,6 in T; seen=set(); out=[]
    for s in itertools.product((0,1),repeat=2):
        if s in seen: continue
        h=[];z=s
        while z not in seen: seen.add(z);h.append(z[1]); z=(z[1],z[0]^(f6 if z[1] else f0))
        out.append(h)
    return out
def acts(T,c): return tuple(k for k in range(1,7) if (((6-k) in T)!=(6 in T) if c else (k in T)!=(0 in T)))
laws=[{k for k in range(7) if m>>k&1} for m in range(128)]; cl={'silent':0,'loud':0,'mixed':0}; conf=[]; inert=0; grow=0; g_ok=0
random.seed(3)
for T in laws:
    for h in hist(T):
        A=[acts(T,c) for c in h]; L=[1 in a for a in A]
        k='loud' if all(L) else 'silent' if not any(L) else 'mixed'; cl[k]+=1
        if k=='silent' and not any(A): inert+=1
        if k=='mixed':
            if len(h)==2 and all(not(set(a)&{1,2,3}) for a in A if 1 not in a): conf.append((T,h))
            else:
                grow+=1
ok('256 pairs: 96 silent, 96 loud, 64 mixed',cl=={'silent':96,'loud':96,'mixed':64})
ok('4 silent pairs are inert',inert==4)
ok('mixed and confined: {1},{1,2},{5},{4,5} in 0,1',sorted(sorted(T) for T,_ in conf)==[[1],[1,2],[4,5],[5]])
good=True
for T,h in conf:
    A=[acts(T,c) for c in h]; ph=[1 in a for a in A].index(True)
    for tr in range(30):
        R=3; S={s for s in itertools.product(range(-R,R+1),repeat=3) if sum(map(abs,s))<=R and random.random()<.3}
        a,b=split(S)                      # slice 1 is read by the loud tick
        for n in range(30):
            a,b=b,step(a,b,A[(ph+n)%2]); good&=all(sum(map(abs,s))<=R+1 for s in b)
ok('they stay in the octahedron',good)
# 8 loud: one cell reaches every distance
good=True
for T in laws:
    for h in hist(T):
        A=[acts(T,c) for c in h]
        if all(1 in a for a in A):
            a,b=set(),{(0,0,0)}
            for n in range(5): a,b=b,step(a,b,A[n%len(A)]); good&=(n+1,0,0) in b
ok('loud: front on the axis after 5 ticks, 96 pairs',good)
# 8b one wrong cell near the row: at how many places does it spoil the reading at tick 3D-7?
hurt=[]
for D in (20,30,40):
    S=row(D); T=3*D-7; c=0
    for x in range(-2,D+4):
        for y in range(-2,3):
            for z in range(-2,3):
                for sl in (0,1):
                    A=[set(q) for q in split(S)]; B_=[set(q) for q in split(S-{(0,0,0)})]
                    A[sl]^={(x,y,z)}; B_[sl]^={(x,y,z)}; (a,b),(e,d)=A,B_
                    if (x+y+z+sl)%2==0: continue   # the other half of the world cannot matter
                    for n in range(T): a,b=b,step(a,b,(2,3,4)); e,d=d,step(e,d,(2,3,4))
                    c+= ((D,0,0) in a) or ((D,0,0) not in e)
    hurt.append(c)
print('     spoiling places for D=20,30,40:',hurt)
ok('spoiling places grow in proportion to D',hurt[0]<hurt[1]<hurt[2])
# 9 lower bound at random: no violation of D+3<=2N
random.seed(8); viol=0; tight=0
for tr in range(4000):
    n=random.randint(2,6); S=set(); p=(0,0,0); S.add(p)
    while len(S)<n:
        q=random.choice(sorted(S)); d=random.choice([(2,0,0),(1,1,0),(1,0,1),(1,0,0),(1,-1,0)]); S.add(tuple(i+j for i,j in zip(q,d)))
    (a,b),(c,d)=split(S),split(S-{(0,0,0)}); far=0
    for t in range(40):
        a,b=b,step(a,b,(2,3,4)); c,d=d,step(c,d,(2,3,4)); far=max([far]+[s[0] for s in b^d])
    viol+= far+3>2*len(S) and far>0; tight+= far+3==2*len(S) or far+4==2*len(S)
ok('4000 random starts: no violation, %d times the bound is reached'%tight,viol==0 and tight>0)
if len(sys.argv)>1:
    r=subprocess.run([sys.argv[1],'Row.lean'],capture_output=True,text=True).stdout
    ok('Lean: Row.lean, standard axioms only','error' not in r and 'sorry' not in r and r.count('depends on axioms: [propext, Classical.choice, Quot.sound]')==3)
print('%.0f s'%(time.time()-t0)); print('all as expected' if not bad else '%d FAILED'%bad)
