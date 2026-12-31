"""Checks of X12.  Raw rounded rule only.  LEAN = lean 4.37.1 (optional).  Needs g++."""
import os,subprocess,sys,re,numpy as np
H=os.path.dirname(os.path.abspath(__file__)); os.chdir(H); bad=[]
def ok(name,c):
    print(('ok   ' if c else 'FAIL ')+name,flush=True); bad.append(name) if not c else None
for p in('tube','line','gate'): subprocess.run(['g++','-std=c++17','-O3','-march=native','-o',p,p+'.cpp'],check=True)
def out(*a): return subprocess.run(['./'+a[0],*map(str,a[1:])],capture_output=True,text=True).stdout
med=lambda s:float(re.search(r'median (\S+)',s)[1]); alive=lambda s:eval(re.search(r'alive(?: at end)? (\S+)',s)[1])
# 1 layers around a rod with random content stay exact; a hole of two diagonal columns leaks
def leak(cols):
    g=np.random.default_rng(1);N,Z=16,64;x,y,z=np.indices((N,N,Z),sparse=True)
    bg=lambda s:((s//2+(x+y+z)//2)%2).astype(np.uint8); m=np.zeros((N,N),bool)
    for c in cols:m[c]=True
    A=[np.where(m[:,:,None],g.integers(0,2,(N,N,Z)),bg(s)).astype(np.uint8) for s in(0,1)];P,C=A
    for t in range(2,150):
        S=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1));P,C=C,P^((S>=2)&(S<=4))
    return ((C!=bg(149))&~m[:,:,None]).sum()
ok('random content of a 3x4 rod does not leak into diagonal layers',leak([(i,j) for i in range(5,8) for j in range(5,9)])==0)
ok('control: two columns touching along an edge do leak',leak([(5,6),(6,5)])>0)
# 2 trapping of ring marks
import trap
r=lambda kind:max(abs(np.argwhere(trap.run(kind,[(c[0],c[1],k)],[],80)[-1])[:,2]-trap.HZ).max(initial=0) for c in((1,0),(1,2),(0,2)) for k in range(4))
a,b=r(1),r(0); ok(f'a wrong ring cell stays within {a} cells in layers, runs {b} in stripes',a<=6 and b>70)
# 3 lifetimes
ok('AND gate without dirt never fails',alive(out('gate',0,1000,12,1,1))==1)
m1,m2=med(out('gate',.001,600,12,7,3)),med(out('gate',.0001,2500,12,7,2)); print('   AND medians',m1,m2); ok('AND life falls like 1/rho, not its root (ratio > 4.5 for ten times)',m2/m1>4.5)
s=out('tube',0,1,.05,3000,12,2,1,1,0); print('   ',s.strip()); ok('clean ring, dirty inside, rho 0.05: most sources alive at tick 2,900 (raw 3-D)',float(re.search(r'q25 (\S+)',s)[1])>2500)
s2=out('line',.05,10000,2,2,600,40,2); s3=out('line',.05,10000,2,2,600,15,0); print('   ',s2,'  ',s3,end=''); ok('the tracker that also asks for a quiet other half-world loses it far earlier',med(s2)<2500<med(s3)/1.5)
k0,k1=(med(out('tube',k,0,.002,2500,12,9,1,1,0)) for k in(0,1)); print('   all dirty: stripes, layers',k0,k1); ok('dirt in the rod itself: layers outside do not help (within factor 3)',1/3<k1/k0<3)
# 4 local cleaning and reversal
l=subprocess.run([sys.executable,'local.py'],capture_output=True,text=True).stdout; print(l,end='')
ok('a cell that is cleaner than at the start exists',float(re.search(r'/ rho (\S+)',l)[1])<.9); ok('reversed history cleans the box',float(re.search(r'back to (\S+)',l)[1])<.02)
if os.environ.get('LEAN'):
    q=subprocess.run([os.environ['LEAN'],'Mix.lean'],capture_output=True,text=True).stdout; ok('Lean',q.count('depends on axioms')==2 and 'sorry' not in q and 'error' not in q)
print('all as expected' if not bad else 'UNEXPECTED: '+str(bad))
