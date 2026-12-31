"""W7 checks.  Needs g++; uses CADICAL and LEAN if set.  Ends with 'all as expected'."""
import os,random,subprocess,itertools,sys
import numpy as np
os.chdir(os.path.dirname(os.path.abspath(__file__))); ok=True
def say(name,c):
    global ok; ok&=bool(c); print(('ok   ' if c else 'FAIL ')+name,flush=True)
def step(A,B):                      # raw rule on a cube; rim cells are not trusted
    S=sum(np.roll(B,s,a) for a in range(3) for s in (1,-1)); return A^((S+1)//3%2)
rng=np.random.default_rng(7)
R=16; ax=np.arange(-R,R+1); G=np.meshgrid(ax,ax,ax,indexing='ij'); dist=sum(abs(g) for g in G)
def wave(v,f,t): return f[(t+v[0]*G[0]+v[1]*G[1]+v[2]*G[2])+60]
def run(A,B,T):
    L=[A,B]
    for t in range(2,T+1): L.append(step(L[-2],L[-1]))
    return L
def inside(T): return np.max([abs(g) for g in G],axis=0)<=R-T       # cells that no rim error can have reached
# 1 exact waves, 2 blind to a random box, control: a non-box content (two cells seen by one outer cell) is noticed
good=blind=True
for v in itertools.product((1,-1),repeat=3):
    f=rng.integers(0,2,121); L=run(wave(v,f,0),wave(v,f,1),12); good&=all((L[t]==wave(v,f,t))[inside(12)].all() for t in range(13))
    A,B=wave(v,f,0).copy(),wave(v,f,1).copy(); box=(abs(G[0])<=1)&(abs(G[1])<=2)&(abs(G[2])<=1)
    A[box]=rng.integers(0,2,box.sum()); B[box]=rng.integers(0,2,box.sum()); L=run(A,B,12)
    blind&=all((L[t]==wave(v,f,t))[inside(12)&~box].all() for t in range(13))
say('plane waves f(t+-x+-y+-z) with random f are exact, all 8 directions',good); say('they stay exact around a box with random content',blind)
f=np.zeros(121,int); A=wave((1,1,1),f,0).copy(); B=A.copy(); A[R,R,R]=A[R+1,R+1,R]=B[R,R,R]=B[R+1,R+1,R]=1; L=run(A,B,8); s=(abs(G[0]-.5)<1)&(abs(G[1]-.5)<1)&(G[2]==0)&(A==0)
say('control: a content that is not a box is noticed outside itself',any(L[t][s].any() for t in range(9)))
# 3 stacks of slabs (thickness 2..4) with independent waves and directions
st=True
for _ in range(20):
    lab=np.zeros(4*R,int); i=k=0
    while i<4*R: w=rng.integers(2,5); lab[i:i+w]=k; k+=1; i+=w
    F=rng.integers(0,2,(k,121)); V=rng.choice((1,-1),(k,3)); W=lambda t:sum((lab[G[2]+R]==j)*wave(V[j],F[j],t) for j in range(k)); L=run(W(0),W(1),10); st&=all((L[t]==W(t))[inside(10)].all() for t in range(11))
say('stacks of independent waves in slabs of thickness >= 2 are exact',st)
# 4 the line 1?1 : resists all waves, is reached by some other outside
def hist(A,B,T): return [L[R,R,R] for L in run(A,B,T)[0::2]]
res=True
for _ in range(200):
    v=rng.choice((1,-1),3); f=rng.integers(0,2,121); A,B=wave(v,f,0).copy(),wave(v,f,1).copy()
    A[R,R,R]=0
    for d in (1,-1): B[R,R,R+d]=1-B[R,R,R+d]
    res&=hist(A,B,14)==[0,1]*4
say('line of three with ends opposite to the wave: middle toggles for ever (200 waves)',res)
res=0
for v in itertools.product((1,-1),repeat=3):
    for _ in range(20):
        f=rng.integers(0,2,121); f[57:64]=0; A,B=wave(v,f,0).copy(),wave(v,f,1).copy(); A[R,R,R]=0; B[R,R,R+1]=B[R,R,R-1]=1; res+=hist(A,B,14)!=[0,1]*4
say('the FIXED content 1?1: not reached by 160 waves that arrive later',res==0)
hit=0
for _ in range(200):
    A,B=rng.integers(0,2,(2,)+G[0].shape); A[R,R,R]=0; B[R,R,R+1]=B[R,R,R-1]=1; hit+=hist(A,B,10)!=[0,1]*3
say('the same content is reached by random outsides (%d of 200)'%hit,hit>100)
# 5 depth theorems: exhaustive second program (no SAT solver)
subprocess.run(['g++','-std=c++17','-O3','-march=native','exh.cpp','-o','exh'],check=True)
for a in ((0,0,0,0,2),(0,0,0,1,3),(0,0,1,1,3),(0,0,1,0,4)):
    fn='o%d%d%d%d%d.txt'%a; r=subprocess.run(['./exh',*map(str,a),fn],capture_output=True,text=True); print('     '+r.stdout.replace('\n',' | ')); say('every content is reached: depth %s, tick %d'%(a[:3],a[4]),r.returncode==0)
if os.environ.get('CADICAL'):
    import octant; sys.setrecursionlimit(10000)
    for a in ((0,0,1,0,4),(0,0,2,0,4),(0,0,2,1,5),(0,0,3,1,5)):
        r=octant.run(*a,limit=30,pre='o%d%d%d%d%d.txt'%a,verbose=False); say('SAT: depth %s tick %d %s'%(a[:3],a[4],r[0]),r[0]=='UNSAT')
    r=octant.run(0,0,1,0,2,limit=20,verbose=False); say('control: depth (0,0,1) is NOT always reached at tick 2: '+r[0],r[0]=='SAT')
if os.environ.get('LEAN'):
    r=subprocess.run(['sh','lean.sh'],capture_output=True,text=True).stdout; say('Lean: 5 theorems, standard axioms only',r.count('depends on axioms: [propext, Classical.choice, Quot.sound]')==5 and 'error' not in r and 'sorry' not in r)
print('all as expected' if ok else 'SOMETHING FAILED')
