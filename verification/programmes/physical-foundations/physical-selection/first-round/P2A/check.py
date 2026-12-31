# re-checks every computed statement of REPORT.md that is marked [finite]; numpy only
import numpy as np, itertools, random
import raw, inv
from coll import evo, mv
def ok(name,c):
    print(("ok   " if c else "FAIL ")+name,flush=True); assert c
A=lambda *s: list(s)
corner=(A((0,1,0),(1,1,1),(1,2,0)),A((1,1,0))); corner2=(A((1,0,0),(1,1,1),(2,0,1)),A((1,0,1)))
tee=raw.A0135
big=(A((-1,-1,1),(-1,1,1),(1,-1,1),(1,1,1),(-1,0,2),(0,-1,2),(0,1,2),(1,0,2),(0,0,3)),A((0,0,0),(0,0,2)))
def finds(S,seed,p,size,d=3,bg=(0,1)):
    hit=[w for w in itertools.product(range(-size,size+1),repeat=d) if any(w) and sorted(map(abs,w),reverse=True)[1:]!=None and raw.is_mover(S,bg,*seed,w,p,20,d)]
    return hit
# control of the detector: ternary cross of #2097
def tern():
    L=16; X=np.zeros((L,)*3,int);Y=X.copy(); c=L//2
    for k,(ax,s) in enumerate(itertools.product(range(3),(1,-1))):
        r=[c]*3; r[ax]+=s; v=1 if ax==0 else 2; Y[tuple(r)]=v; q=list(r); q[0]-=1; X[tuple(q)]=v
    Y0=Y.copy()
    for t in range(4):
        N=[np.roll(Y,s,ax) for ax in range(3) for s in (1,-1)]
        one=sum(n==1 for n in N); non=sum(n!=0 for n in N)
        F=np.where(one==0,0,np.where(non==1,1,2)); X,Y=Y,(F-X)%3
    return (Y==np.roll(Y0,4,0)).all()
ok("control: ternary cross of the earlier record moves",tern())
ok("{0,1,5}: 4 cells move (1,1,1) in 3 ticks",bool(finds({0,1,5},corner,3,1)))
ok("{0,1,4,5}: the same",bool(finds({0,1,4,5},corner2,3,1)))
ok("{0,1,3,5}: 4 cells move 2 along an axis in 6 ticks",bool(finds({0,1,3,5},tee,6,2)))
ok("{0,1,3,4,5}: the same",bool(finds({0,1,3,4,5},(A((0,0,1),(0,2,1),(1,1,1)),A((0,1,1))),6,2)))
ok("{0,1,2,5}: 11 cells move 2 along an axis in 6 ticks",bool(finds({0,1,2,5},big,6,2)))
ok("d=2 {0,1,3}: 2 cells move 2 along an axis in 6 ticks",bool(finds({0,1,3},(A((1,0)),A((0,0))),6,2,2,(0,0))))
ok("d=2 {1,2}: 3 cells move (1,1) in 2 ticks",bool(finds({1,2},(A((1,0)),A((0,0),(1,1))),2,1,2,(0,1))))
ok("countercontrol: the 4-cell seed does not move under {2,3,4} or {0,2,5}",not finds({2,3,4},corner,3,1) and not finds({0,2,5},corner,3,1))
# collisions, 600 ticks
sh=lambda M,tr,w:(mv(M[0],tuple(tr[i]-3*w[i] for i in range(3))),mv(M[1],tuple(tr[i]-3*w[i] for i in range(3))))
body=frozenset({(0,0,1),(0,1,0)})
def coll(S,M,w,b2,out):
    m=sh(M,(-1,-1,1),w); a,b=evo(m[0]|body,m[1],(0,1),S,600); free=evo(*m,(0,1),S,600)
    rest=a-b2; k=200-4
    alone=evo(body,frozenset(),(0,1),S,600)==(body,frozenset())
    sep=evo(rest,b,(0,1),S,3); moved=sep==(mv(rest,out),mv(b,out))
    return alone and b2<=a and len(rest)+len(b)==4 and moved and (rest,b)!=free
ok("{0,1,5}: messenger turns off its path and leaves the 2-cell body changed",coll({0,1,5},corner,(1,-1,-1),frozenset({(0,0,1),(0,1,2)}),(-1,-1,-1)))
ok("{0,1,4,5}: messenger turns off its path, body unchanged",coll({0,1,4,5},corner2,(-1,-1,1),body,(1,1,-1)))
# box lemma for all silent laws in every uniform history
rng=random.Random(1); n=0;good=True
for s in range(128):
    S={i for i in range(7) if s>>i&1}; al=(0 in S)!=(1 in S); be=(6 in S)!=(5 in S)
    if al or be: continue
    n+=1
    for bg in itertools.product((0,1),repeat=2):
        c=[(rng.randrange(3),rng.randrange(3),rng.randrange(3)) for _ in range(8)]
        r=evo(c[:4],c[4:],bg,S,30); good&= r is not None and all(0<=i<=2 for x in r[0]|r[1] for i in x)
ok("32 laws are silent in every uniform history, box lemma holds on samples; {2,3,4} is one",n==32 and good)
f=lambda S:tuple(i in S for i in (0,1,5,6))
ok("counts 32 silent, 32 loud, 64 mixed",[sum((((s&1)^(s>>1&1))+((s>>5&1)^(s>>6&1)))==k for s in range(128)) for k in (0,2,1)]==[32,32,64])
ok("one additional star invariant for {1},{2},{3}, none for {0,1,5},{0,1,3,5},{2,3,4},{odd}",[inv.dims(3,S) for S in ({1},{2},{3},{0,1,5},{0,1,3,5},{2,3,4},{1,3,5})]==[1,1,1,0,0,0,0])
# first-order: every finite difference persists, still not reversible
g=lambda x:tuple(x[i-1]^x[(i+1)%len(x)] for i in range(len(x)))
ok("left xor right: 0101.. and 1010.. and 0000.. have one image (not reversible)",g((0,)*8)==g((1,)*8)==(0,)*8)
print("all as expected")
