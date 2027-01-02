"""W1 check.  numpy only, raw rounded rule on a 3-D torus, written separately from sim.cpp.  LEAN / MLEAN (optional) = commands that compile a Lean file."""
import numpy as np, itertools, os, subprocess, sys
rng=np.random.default_rng(5); here=os.path.dirname(os.path.abspath(__file__))
def ok(n,c): print(("ok   " if c else "FAIL ")+n,flush=True); assert c,n
def step(o,n): return (((sum(np.roll(n,d,a) for a in(0,1,2) for d in(1,-1)))+1)//3-o)%2
def bg(k,t,sh):
    x,y,z=np.indices(sh); return {'stripes':(t//2+x+y)%2,'flat':0*x,'diag':(t//2+(x+y+z)//2)%2}[k]
def run(o,n,T):
    yield 0,o; yield 1,n
    for t in range(2,T+1): o,n=n,step(o,n); yield t,n
# 0 backgrounds are solutions; neighbour sums of the calm ones
sh=(8,8,8)
ok("stripes, flat, diag solve the raw rule",all((step(bg(k,t,sh),bg(k,t+1,sh))==bg(k,t+2,sh)).all() for k in('stripes','flat','diag') for t in range(8)))
S=lambda n:sum(np.roll(n,d,a) for a in(0,1,2) for d in(1,-1))
ok("neighbour sums: flat 0, diag 3, stripes 2 and 4",set(S(bg('diag',1,sh)).ravel())=={3} and set(S(bg('stripes',1,sh)).ravel())=={2,4})
# 1 never cleaner: exact on a small torus 2x2x2 (all 65536 patterns), and control: an irreversible rule does clean
def bits(m): return (np.arange(1<<16)[:,None]>>np.arange(16)&1).reshape(-1,2,2,2,2) if m is None else m
A=bits(None); w=A.reshape(-1,16).sum(1); r=.1; P=r**w*(1-r)**(16-w); best=9; b0,b1=(rng.integers(0,2,(2,2,2)) for _ in(0,1))
def st4(o,n): return (((sum(np.roll(n,d,a) for a in(1,2,3) for d in(1,-1)))+1)//3-o)%2
o,n=A[:,0]^b0,A[:,1]^b1; bo,bn=b0[None],b1[None]; m=[]
for t in range(12):
    m.append(float(P@((o^bo).sum((1,2,3))+(n^bn).sum((1,2,3))))); o,n=n,st4(o,n); bo,bn=bn,st4(bo,bn)
ok("mean number of wrong cells, 16 cells, rho 0.1, exact: never below 1.6 (min %.4f, max %.4f)"%(min(m),max(m)),min(m)>1.6-1e-9 and max(m)>1.7)
maj=(sum(np.roll(A[:,1],d,a) for a in(1,2,3) for d in(1,-1))>=4).sum((1,2,3)); ok("control, irreversible majority: mean falls to %.3f per slice of 0.8"%float(P@maj),float(P@maj)<.6)
# 2 copying: a row of upward movers is read out unchanged; control: ones at distance two
def train(w,T=60,Z=200):
    sh=(6,6,Z); D=[np.zeros(sh,int) for _ in(0,1)]
    for t in(0,1): D[t][2,2,:]=np.roll(w,t)
    rec=[int((s^bg('stripes',t,sh))[2,2,100]) for t,s in run(D[0]^bg('stripes',0,sh),D[1]^bg('stripes',1,sh),T)]
    return rec,[int(w[(100-t)%Z]) for t in range(T+1)]
w=np.zeros(200,int); 
for u in rng.permutation(200): 
    if w[(u+2)%200]==0 and w[u-2]==0: w[u]=1
a,b=train(w); ok("dense one-way row: record of a site = row read backwards (%d ones in 61)"%sum(a),a==b and sum(a)>15)
w2=w.copy(); i=[u for u in range(55,95) if w2[u]==0][3]; w2[i]=1; a,b=train(w2); ok("control, forbidden distance: record differs",a!=b)
# 3 wall: ring of 4x4 stripe columns, everything else fair random, inside too; two different outsides, same inside; control: one wrong wall cell
def world(seed,inside,hole):
    g=np.random.default_rng(seed); sh=(12,12,128); X=[g.integers(0,2,sh) for _ in(0,1)]
    for t in(0,1):
        B=bg('stripes',t,sh)
        for x in range(4,8):
            for y in range(4,8): X[t][x,y]=inside[t][x-4,y-4] if (5<=x<=6 and 5<=y<=6) else B[x,y]
        if hole and t==0: X[0][4,5,64]^=1
    return X
ins=[rng.integers(0,2,(4,4,128)) for _ in(0,1)]
def comp(h):
    d=0; wall=0
    for (t,p),(_,q) in zip(run(*world(1,ins,h),60),run(*world(2,ins,h),60)):
        d+=int((p[5:7,5:7]^q[5:7,5:7]).sum()); B=bg('stripes',t,p.shape); wall+=sum(int((p[x,y]^B[x,y]).sum()) for x in range(4,8) for y in range(4,8) if not(5<=x<=6 and 5<=y<=6))
    return d,wall
d,wl=comp(0); ok("wall between fair random matter: wall exact, inside does not depend on outside, 60 ticks",d==0 and wl==0)
d2,wl2=comp(1); ok("control, one wrong cell in the wall: outside leaks in (%d cell-ticks differ)"%d2,d2>50)
# 4 calm backgrounds: wrong cells stay in the threshold-2 closure; stripes: in the threshold-3 closure of columns
def clo(K):
    while 1:
        N=K|(sum(np.roll(K,d,a).astype(int) for a in(0,1,2) for d in(1,-1))>=2)
        if (N==K).all(): return K
        K=N
good=True; sizes=[]
for k in('flat','diag'):
    for tr in range(4):
        sh=(24,24,24); M=[rng.random(sh)<.004 for _ in(0,1)]; K=clo(M[0]|M[1]); sizes.append(K.mean())
        for t,s in run(bg(k,0,sh)^M[0],bg(k,1,sh)^M[1],80): good&=not ((s^bg(k,t,sh)).astype(bool)&~K).any()
ok("flat, diag: wrong cells never leave the threshold-2 closure (closure fills %.1f to %.1f %%)"%(100*min(sizes),100*max(sizes)),good and max(sizes)<.5)
good=True
for tr in range(6):
    sh=(16,16,40); C=rng.random((16,16))<.3; M=[(rng.random(sh)<.2)&C[:,:,None] for _ in(0,1)]; K=C.copy()
    for _ in range(300): K=K|(sum(np.roll(K,d,a).astype(int) for a in(0,1) for d in(1,-1))>=3)
    for t,s in run(bg('stripes',0,sh)^M[0],bg('stripes',1,sh)^M[1],80): good&=not (s^bg('stripes',t,sh)).astype(bool)[~K].any()
ok("stripes: wrong cells never leave the threshold-3 closure of columns",good)
# 5 rates and melting, second program
def dens(k,rho,sh,T,seed):
    g=np.random.default_rng(seed); W=[]
    for t,s in run(bg(k,0,sh)^(g.random(sh)<rho),bg(k,1,sh)^(g.random(sh)<rho),T): W.append((s^bg(k,t,sh)).mean())
    return np.array(W)
W=np.mean([dens('stripes',.002,(24,24,256),100,s) for s in range(4)],0); q=W[8:26].mean()/.002; ok("stripes, rho 0.002: rate/rho = %.2f for ticks 8 to 25 (4 expected)"%q,3.6<q<4.4)
W=np.mean([dens('stripes',.008,(24,24,256),90,s) for s in range(2)],0); T=int(np.argmax((W[1:]+W[:-1])/2>.1)); ok("stripes, rho 0.008: 10 %% wrong at tick %d (sim.cpp: 70)"%T,64<T<77)
W=dens('diag',.01,(24,24,256),90,3); ok("diag, rho 0.01: %.4f wrong at tick 90"%W[-1],W[-1]<.013)
W=dens('flat',.003,(24,24,256),90,3); ok("flat, rho 0.003: %.4f wrong at tick 90"%W[-1],W[-1]<.0045)
# 6 pairs on stripes: raw rule, sample
c=0;n_=0
for tr in range(40):
    sh=(8,8,128); M=[np.zeros(sh,int) for _ in(0,1)]; dx,dy=[(0,0),(1,0),(1,1),(2,0),(2,1)][rng.integers(5)]; s=rng.integers(2); dz=int(rng.integers(-8,9))
    if (dx+dy+dz+s)%2 or (dx,dy,dz)==(0,0,0): continue
    M[0][3,3,64]=1; M[s][3+dx,3+dy,64+dz]=1; f=[int((x^bg('stripes',t,sh)).sum()) for t,x in run(bg('stripes',0,sh)^M[0],bg('stripes',1,sh)^M[1],50)]; n_+=1; c+=max(f[40:])>4 or f[50]!=f[40]
ok("close pairs in the start slices: at most four movers per slice at the end, never a source (%d pairs)"%n_,c==0 and n_>8)
for var,fs in(("LEAN",("Quiet.lean","Wall.lean")),("MLEAN",("Never.lean",))):
    if var in os.environ:
        for f in fs:
            o=subprocess.run(os.environ[var].split()+[os.path.join(here,f)],capture_output=True,text=True,cwd=here); o=o.stdout+o.stderr; ok(f+" compiles, standard axioms",'error' not in o and 'sorry' not in o and o.count('depends on axioms')>=3)
print("all as expected")
