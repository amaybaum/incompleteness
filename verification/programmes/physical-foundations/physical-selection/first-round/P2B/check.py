"""Checks for REPORT.md.  Needs numpy, g++.  Ends 'all as expected'."""
import numpy as np,subprocess,os,re
from rules import *
import gate,gas,joint,heat
os.chdir(os.path.dirname(os.path.abspath(__file__)))
rng=np.random.default_rng(20)
def ok(name,c,*info):
    print(('ok   ' if c else 'FAIL ')+name,*info); assert c,name
# 1 gate at the alphabet ends, rounded rule, warm background with a passing wave
def share(q,A,B,n=3):
    r=0;t=0
    for _ in range(n):
        ab,o,_=gate.run('sum',q,A,20,B,rng); r+=((o[:,0]<.025).astype(int)==ab.prod(1)).sum(); t+=len(ab)
    return r/t
ok('gate q=256 warm + wave',share(256,1,6)==1); s=share(16,1,0); ok('control: gate fails at q=16',s<.85,s)
# control: the same start without reduction mod q is additive
q=4096; d={}
for a in(0,1):
    for b in(0,1):
        X=np.zeros((16,)*3,int);P=X.copy();X[7,8,8]=a*1843;X[9,8,8]=b*1843;P[8,8,8]=-1126
        for _ in range(2): X,P=step_sum(X,P,q,False),X
        d[a,b]=X[8,9,8]
ok('control: without wrap no gate',abs(d[1,1]-d[1,0]-d[0,1]+d[0,0])<=2,d)
# 2 exact energies
X=rng.integers(-3,4,(12,)*3);P=rng.integers(-3,4,(12,)*3);e=heat.energy(X,P)
for _ in range(50): X,P=heat.step_reflect(X,P),X
ok('reflecting rule keeps the energy',heat.energy(X,P)==e)
X=rng.integers(-1,2,(12,)*3);P=rng.integers(-1,2,(12,)*3);e=heat.energy(X,P)
for _ in range(50): X,P=step_sum(X,P,0,False),X
ok('control: rounded rule heats',heat.energy(X,P)>2*e)
w={r:heat.pairs(r,32,16,3,1,160,np.random.default_rng(5)) for r in('sum','reflect')}
ok('wave stays under the rounded rule, dies under the reflecting rule',w['sum'][-1][1]>1 and w['reflect'][-1][1]<.2)
# 3 q=2 threshold sets
for s,b in(('q2.cpp','q2'),('q2b.cpp','q2b'),('q2c.cpp','q2c')): subprocess.run(['g++','-O3','-march=native','-o',b,s],check=True)
def run(*a): return subprocess.run(['./'+a[0]]+[str(x) for x in a[1:]],capture_output=True,text=True).stdout
m=lambda s:[float(x) for x in re.findall(r'm=(\S+)',s)]; en=lambda s:re.findall(r'e=(\S+)',s)
a=run('q2',48,8,.15,4096,1); ok('{3}: order survives 15 % wrong cells, energy fixed',m(a)[-1]>.5 and len(set(en(a)))==1,m(a)[-1])
a=run('q2',48,28,.02,4096,1); ok('{2,3,4}: order gone at 2 %',abs(m(a)[-1])<.05,m(a)[-1])
a=run('q2',48,8,.3,4096,1); ok('control: {3} at 30 % loses order',abs(m(a)[-1])<.05)
a=run('q2b',32,8,.13,16384,3,4); ok('{3}: order forms from none',abs(m(a)[0])<.02 and abs(m(a)[-1])>.35,m(a)[0],m(a)[-1])
f=lambda s:float(re.findall(r'(?:^| )256:(\S+)',s)[0])
ok('{3}: block of side 24 outlives side 12',f(run('q2c',48,8,.1,256,1,24))>.6 and f(run('q2c',48,8,.1,256,1,12))<.45)
ok('{2,3,4}: block gone',f(run('q2c',48,28,.02,256,1,24))<.6)
# 4 gas and joint law
g=[rng.random((8,)*3)<.5 for _ in range(6)]; h=gas.collide(gas.collide(gas.collide(g)))
ok('collision has order three (reversible) and moves something',all((x==y).all() for x,y in zip(g,h)) and any((x!=y).any() for x,y in zip(g,gas.collide(g))))
c=gas.collide(g); mom=lambda f:[int(f[2*i].sum())-int(f[2*i+1].sum()) for i in range(3)]
ok('particles and momentum kept',sum(x.sum() for x in g)==sum(x.sum() for x in c) and mom(g)==mom(c))
r=gas.fit(gas.wave((1,1,0),32,90,.15,rng)); k=2*np.pi/32*2**.5; ok('gas sound speed near 1/sqrt 3',abs(r[1]/k*3**.5-1)<.07,round(r[1]/k*3**.5,3))
b0=joint.beam(0,.1,50,rng);b1=joint.beam(1,.1,50,rng); ok('front reads the record',b1>.5 and b0<.2,b0,b1)
print('all as expected')
