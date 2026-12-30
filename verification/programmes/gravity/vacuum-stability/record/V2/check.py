"""Re-verifies every computational claim of REPORT.md (about 40 s). `--lean` also compiles the Lean files."""
import subprocess, sys, os, math, re, numpy as np
H=os.path.dirname(os.path.abspath(__file__)); os.chdir(H); sys.path.insert(0,H)
import core, net, gates
from gates import *
bad=[]
def ck(n,ok,info=''): print(('ok   ' if ok else 'FAIL ')+n,info,flush=True); (None if ok else bad.append(n))
for f in ('faults','junction','bend'):
    if not os.path.exists(f) or os.path.getmtime(f)<os.path.getmtime(f+'.cpp'): subprocess.check_call(['g++','-O3','-march=native','-o',f,f+'.cpp'])
def sh(*a,**e): return subprocess.run([str(x) for x in a],capture_output=True,text=True,env={**os.environ,**e}).stdout
# 1. rod: closed form of Rod.lean against the raw rule, in 1-D and in 3-D
def rodf(A,B,L,t,z):
    if z<0 or z>=L: return 0
    f=(t+4)//3+(2 if A and B and 2*t>=3*L-21 else 0)
    if (z+t)%2==0: return 1 if z in(0,L-1) else val(t,(A and z<=f)+(B and L-1-z<=f))
    return 0 if z in(0,L-1) else 1 if z in(1,L-2) else val(t,0)
ok=True
for L in range(7,42,2):
    for A in(0,1):
        for B in(0,1):
            a=np.zeros(L+2,int);b=np.zeros(L+2,int);b[1:-1]=1;a[2]=A;a[-3]=B
            for t in range(0,3*L-17):
                ok&=all(b[z+1]==rodf(A,B,L,t,z) for z in range(L)); c=((np.roll(b,1)+np.roll(b,-1)+1)//3-a)%2; c[0]=c[-1]=0; a,b=b,c
ck('rod closed form, L=7..41, all inputs, ticks 0..3L-18',ok)
L=15;ok=True
for A in(0,1):
    for B in(0,1):
        a=np.zeros((9,9,L+8),int);b=a.copy();b[4,4,4:4+L]=1;a[4,4,5]=A;a[4,4,L+2]=B; s=core.Sim(2,a,b,0)
        X,Y=a.copy(),b.copy()
        for t in range(1,3*L-17):
            s.to(t); X,Y=Y,core.numpy_step(2,X,Y); w=np.zeros_like(a); w[4,4]=[rodf(A,B,L,t,z-4) for z in range(L+8)]
            ok&=(s.b==w).all() and (Y==w).all()
        ok&=all(w[4,4,4+z]==1-A*B for z in range(4,L-4) if (z+t)%2==0)
ck('same in 3-D with two kernels; NAND read at tick 3L-18',ok)
# 2. faults
o=sh('./faults','single',15,5,3); print(o.strip())
ck('all single faults, three rods 5 apart: 4962 of 58800 spoil the hit rod, none touches another','runs=58800 spoil_mid=4962 touch_other=0' in o)
ck('same, followed to tick 300','spoil_mid=4962 touch_other=0' in sh('./faults','single',15,5,3,300))
ck('CONTROL rods 4 apart: one fault can reach a second rod','touch_other=13288' in sh('./faults','single',15,4,3))
o=sh('./faults','pair',11,5,1); print(o.strip()); ck('all pairs of preparation faults near one rod','runs=1443300 spoil_mid=157840' in o)
# 3. firewall against a neighbour under full random control, and the control at q=8
rng=np.random.default_rng(3); n=24
def wall(q,b0,ticks=60):
    a=np.full((n,n,n),b0);b=a.copy();c=0
    for t in range(ticks):
        a[:4]=rng.integers(0,q,(4,n,n)); b[:4]=rng.integers(0,q,(4,n,n)); a,b=b,core.numpy_step(q,a,b); c+=int((b[4:n//2]!=b0).sum())
    return c
r={(q,b):wall(q,b) for q,b in ((2,0),(2,1),(3,1),(3,0),(4,1),(8,3))}
ck('flat wall holds for (2,0),(2,1),(3,1) against random driving, fails for (3,0),(4,1),(8,3)',all((r[k]==0)==(k in((2,0),(2,1),(3,1))) for k in r),r)
# 3b. q=3, level 1: the rod computes AND and the flat wall holds
ok=True
for L in range(9,46,2):
    r={}
    for k in((0,0),(1,0),(0,1),(1,1)):
        a=np.ones((9,5,L+4),int);b=a.copy();b[2,2,2:-2]=2;a[2,2,3]+=k[0];a[2,2,L]+=k[1]
        for t in range((3*L-15)//2): 
            a[5:]=rng.integers(0,3,a[5:].shape); b[5:]=rng.integers(0,3,b[5:].shape)   # layers x>=5 are driven at random; 8 wraps onto 0
            a[0]=1;b[0]=1; a,b=b,core.numpy_step(3,a,b)
        r[k]=b[2,2,2+(L-1)//2]
    ok&=r[0,0]==r[1,0]==r[0,1]!=r[1,1]
ck('q=3: centre cell at tick (3L-15)/2 depends on (A and B) only, L=9..45, beside randomly driven layers',ok)
# 4. junctions: search program, then independent rebuild
ck('bend search 2x1x2: signal turns','turns the corner 172' in sh('./bend',2,1,2,14))
E=dict(CAP='100000')
o=sh('./junction',4,1,4,12,66,0,2,'0,0,2,-x','3,0,2,+x','3,0,0,-z',**E); ck('inhibit gate found by exhaustive search','0102 0012 0100   x1  par=0 ph=001 patch=1110000000100000' in o,o.split('\n')[0])
o=sh('./junction',5,1,4,12,66,0,2,'0,0,0,-x','0,0,0,-z','4,0,0,+x',**E); ck('AND gate found by exhaustive search','0112 0112 0001' in o and '11100000000100100000' in o,o.split('\n')[0])
o=sh('./junction',3,2,3,12,66,0,2,'0,0,1,-x','2,0,1,+x','1,0,0,-z',**E); third=[l.split()[2] for l in o.split('\n')[1:] if l]
ck('NEGATIVE: no patch 3x2x3 in this layout gives a third arm that depends on both inputs',all(x in('0000','0011','0101') for x in third),o.split('\n')[0])
ck('AND: arms 12..30, arrival offsets -10..10, all clean',all(lone(AND,(p,p+d,24))[0][2]=='0001' and lone(AND,(p,p+d,24))[1] for p in(12,17,24,30) for d in(-10,-5,0,4,10) if p+d>=10))
ck('inhibit: offsets -10..6',all(lone(INH,(p,p+d,24))[0][2]=='0100' for p in(12,17,24,30) for d in(-10,-4,0,3,6) if p+d>=10))
x=[lone(INH,(p,p+10,24))[0][2] for p in(12,18,24,30)]; ck('CONTROL inhibit input 10 cells late: the block fails',all(v!='0100' for v in x),x)
ck('stored bit: B arrives 48 cells earlier and still blocks A',lone(INH,(60,12,20))[0][2]=='0100')
ck('fan-out works for arm length 0,1 mod 4 and fails for 2,3',all((lone(FAN,(k,18,24),nin=1)[0]==['01','01','01'])==(k%4<2) for k in range(12,30)))
ck('bend, rebuilt',all(lone(BEND,(k,20),nin=1)[0]==['01','01'] for k in(12,15,20,27)))
# raw replay of the inhibit gate with both slices and the C++ kernel
g={};ev=net.evolve
def tap(G,par,T,rec=None): g['i']=(G.copy(),par,T); r=ev(G,par,T,rec); g['f']=r; return r
net.evolve=tap; lone(INH,(20,20,20)); net.evolve=ev
G,par,T=g['i']; I=np.indices(G.shape[1:]).sum(0)%2; ok=True
for w in range(4):
    s=core.Sim(2,G[w]*(I!=par),G[w]*(I==par),0).to(T); cur=(I==(par+T)%2); ok&=(s.b==g['f'][w]*cur).all() and (s.a==g['f'][w]*~cur).all()
ck('raw two-slice replay of the inhibit gate',ok)
c=[circuit(X,14,16,k,24,3*(16+X)+40) for X in(25,27) for k in(14,20,26)]; ck('two joined gates give (A and B) and not C for all 8 inputs',all(x=='00010000' for x in c),c[0])
ck('CONTROL joining rod one cell longer: the circuit fails',circuit(26,14,16,14,24,166)!='00010000')
# 5. many faults in empty space: merged boxes contain all damage
def closure(P):
    B=[(p.copy(),p.copy()) for p in P]; ch=True
    while ch:
        ch=False;i=0
        while i<len(B):
            j=i+1
            while j<len(B):
                gap=np.maximum(0,np.maximum(B[j][0]-B[i][1],B[i][0]-B[j][1])).sum()
                if gap<=2: B[i]=(np.minimum(B[i][0],B[j][0]),np.maximum(B[i][1],B[j][1])); B.pop(j); ch=True
                else: j+=1
            i+=1
    return B
n=48
for p in(0.0005,0.002):
    a=np.zeros((n,)*3,int);b=a.copy()
    for s in(a,b): s[4:-4,4:-4,4:-4]=rng.random((n-8,)*3)<p
    B=closure([np.array(x) for x in np.argwhere((a|b)>0)]); m=np.zeros((n,)*3,bool)
    for l,h in B: m[l[0]:h[0]+1,l[1]:h[1]+1,l[2]:h[2]+1]=1
    s=core.Sim(2,a,b,0);out=0
    for t in range(1,201): s.to(t); out+=int((s.b*~m).sum())
    k=max(int((h-l).max())+1 for l,h in B); ck(f'fault density {p}: all damage stays in the merged boxes for 200 ticks',out==0,f'{len(B)} boxes, longest side {k}')
# 6. lifetime bound under lasting noise
def life(eps,q,L):
    t=0
    while 4*math.sqrt(math.exp(t*math.log(1-eps))*2*(2*t+L)**3*math.log(q))>0.1: t+=1
    return t
v={e:life(e,2,10) for e in(1e-2,1e-3,1e-4)}; ck('bound on any memory, q=2, reader of side 10: eps*t about',v=={0.01:3402,0.001:41677,0.0001:490937},{e:round(e*t,1) for e,t in v.items()}); print(v)
if '--lean' in sys.argv:
    for f,c in (('Rod.lean',['lean']),('Logic.lean',['lake','env','lean']),('Noise.lean',['lake','env','lean'])):
        o=subprocess.run(c+[H+'/'+f],capture_output=True,text=True).stdout; ck(f,'error' not in o and 'sorryAx' not in o and 'depends on axioms' in o)
print('all as expected' if not bad else ('FAILED: '+', '.join(bad))); sys.exit(bool(bad))
