"""X3 check (< 60 s). Parts A-C: plain numpy, bytes, raw rule X(t+1) = floor((S+1)/3) - X(t-1) mod 2; independent of raw.cpp / eng.py. Parts D-E: raw.cpp (needs g++)."""
import subprocess, sys, itertools, os, numpy as np
here=os.path.dirname(os.path.abspath(__file__)); good=True
def ok(n,c):
    global good; good&=bool(c); print(("ok   " if c else "FAIL ")+n,flush=True)
def bg(t,sh): x,y=np.indices(sh[1:3]); return ((t//2+x+y)%2).astype(np.uint8)[None,:,:,None]
def run(W,T,cell):                       # walls: stripes kept; returns wrong/right of one cell for all worlds
    a,b=W[0]^bg(0,W[0].shape),W[1]^bg(1,W[1].shape); i=(slice(None),)+cell; g=lambda t:bg(t,b.shape)[0,cell[0],cell[1],0]; out=[a[i]^g(0),b[i]^g(1)]; I=(slice(None),)+(slice(1,-1),)*3
    for t in range(2,T+1):
        S=b[:,:-2,1:-1,1:-1]+b[:,2:,1:-1,1:-1]+b[:,1:-1,:-2,1:-1]+b[:,1:-1,2:,1:-1]+b[:,1:-1,1:-1,:-2]+b[:,1:-1,1:-1,2:]
        n=np.broadcast_to(bg(t,b.shape),b.shape).copy(); n[I]=((S+1)//3+a[I])%2; a,b=b,n; out.append(b[i]^g(t))
    return np.array(out)
P=lambda n,z:(z<0 and z+n>=0 and (z+n)%4==0) or (z>0 and z+2<=n and (n-z)%4==2) or (z==0 and n%2==0 and n>=2)
def reader(X,T,M=4,more=(),gate=None,req=(),L=None,Z=None):   # endless reader (three marks), contact (1,2), lane (2,2); two-place code, 18 ticks per bit
    L=L or T+6; Z=Z or 2*L+1; W=[np.zeros((len(X),8+2*M,7+2*M,Z),np.uint8) for _ in (0,1)]; W[0][:,M,M,L]^=1
    for n in (0,1):
        for z in range(-3,4):
            if P(n,z): W[n][:,M,M+2,L+z]^=1
            if P(n,-z): W[n][:,M+1,M+1,L+z]^=1
        for j in range(X.shape[1]):
            for v,e in ((1,0),(0,2)):
                z=L+n-2*(1+8*j+e)
                if z>0: W[n][:,M+2,M+2,z]^=(X[:,j]==v).astype(np.uint8)
        if gate:
            for x,y,z in (((4,2,0),(5,2,1),(5,2,-1)) if n==0 else ((5,2,0),(5,1,-1),(6,2,1))): W[n][:,M+x,M+y,L+gate+z]^=1
        for j in req:
            for i in (0,1): W[n][:,M+3,M+3,L+2*gate+2*(1+8*j+2*i+j)-n]^=1
    for s,x,y,z in more: W[s][:,M+x,M+y,L+z]^=1
    return run(W,T,(M+1,M+2,L))
rng=np.random.default_rng(9)
# A. one wrong cell ahead writes a past bit into the timing of all later readings
NF=12; fut=rng.integers(0,2,(2,NF)); X=np.array([np.r_[(p&1,p>>1&1,p>>2&1),f] for p in range(8) for f in fut]).astype(np.uint8); past=np.repeat(np.arange(8),2); T=18*(3+NF)+12
def shifts(C,j0=3): return [sorted({q for q in range(-8,28) if all(C[18*j+3+q,i]==X[i,j] for j in range(j0,X.shape[1]))}) for i in range(len(X))]
ok("clean ahead: every later bit read at 18j+3, for all pasts",all(0 in s for s in shifts(reader(X,T))))
for c,b,s0,s1 in (((0,1,0,5),0,0,2),((0,2,2,16),1,2,0),((0,0,2,12),1,0,6)):
    sh=shifts(reader(X,T,more=[c])); ok("wrong cell at slice %d (%d,%d,%d): all later bits read, delay %d if past bit %d is 0, delay %d if it is 1"%(*c,s0,b,s1),all(sh[i]==[[s0,s1][past[i]>>b&1]] for i in range(len(X))))
# B. recovery on request again and again
Y=rng.integers(0,2,(24,17)).astype(np.uint8); T=312; L=T+4; C=reader(Y,T,M=2,gate=28,req=(1,6,11),L=L,Z=L+345)
F=[[t for t in range(T+1) if (C[t]==Y[:,j]).all()] for j in range(17)]; print("    ",F)
ok("one mirror, bits 1, 6, 11 asked back: each shown again after 64 ticks, all 17 bits read at fixed ticks",all(F) and all(F[j][-1]-F[j][0]==64 for j in (1,6,11)))
F=[[t for t in range(T+1) if (c==Y[:,j]).all()] for c in (reader(Y,T,M=2,gate=28,req=(1,3),L=L,Z=L+345),) for j in range(17)]; ok("control: bits 1 and 3 (too close) spoil some later fixed ticks",not all(F))
# C. no device at all: the empty cell sees every bit, nothing differs below afterwards (Lane.lean)
W=[np.zeros((2,7,7,240),np.uint8) for _ in (0,1)]; wd=np.array([[0,1,1,0,1,1,0],[1,0,0,0,1,1,0]])
for t in (0,1):
    for j in range(7): W[t][:,3,3,110+t-12*j]^=wd[:,j].astype(np.uint8)
C=run(W,90,(3,3,110)); ok("empty lane: the empty cell shows bit j at tick 12j; after the last different bit both pasts agree",all((C[12*j]==wd[:,j]).all() for j in range(7)) and (C[25:,0]==C[25:,1]).all())
# D, E. own engine
E=subprocess.run([sys.executable,os.path.join(here,'surv.py'),'turn','1','648','5','2'],capture_output=True,text=True).stdout; ok("reader of W3, one wrong cell, wide box: 444 / 0 / 160 / 44","returns 0 (beside only 0), nothing returns 444 | misreads: returns 160, nothing returns 44" in E)
E=subprocess.run([sys.executable,os.path.join(here,'surv.py'),'endless','1','648','5','2'],capture_output=True,text=True).stdout; ok("endless reader, constant shift allowed: past returns and reading goes on in 50 of 206","constant shift allowed         reads: returns 50 (beside only 0), nothing returns 438 | misreads: returns 156, nothing returns 4" in E)
sys.path.insert(0,here); from exact5 import table,info
H=table(); k,u=info(*H,.1); ok("exact T = 5, rho = 0.1: known 0.35653, unknown 0.07942",abs(k-.35653)<1e-5 and abs(u-.07942)<1e-5)
if not os.path.exists(os.path.join(here,'info')): subprocess.check_call(['g++','-O3','-march=native',os.path.join(here,'info.cpp'),'-o',os.path.join(here,'info')])
o=subprocess.run([os.path.join(here,'info'),'0.1','5','11','1','1'],capture_output=True,text=True).stdout; v=float(o.split('known ')[1].split()[0]),float(o.split('unknown ')[1].split()[0]); ok("sampling program agrees with the exact law %.4f %.4f"%v,abs(v[0]-k)<.002 and abs(v[1]-u)<.002)
print("all as expected" if good else "FAILED")
