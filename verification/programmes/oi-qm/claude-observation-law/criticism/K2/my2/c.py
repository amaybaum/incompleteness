import sys;sys.path.insert(0,'my2')
from b import *;import numpy as np
R=random.Random(3);orb=orbit(one)
# F3 inference: two carriers close in time, and trains on one line
allg=[(q,d) for q,d in GL.items()]
res=collections.Counter();ex=None
for _ in range(500):
    s=one
    for j in(0,1):
        q,d=R.choice(allg);b=R.randint(-3,3);n=R.randint(4,8);s=add(s,shift(f(q),(-n*d[0]//2+b,-n*d[1]//2)))
    e=E(s);t,n,ob,s2,_=outcome(s,orb,240)
    if n in('none','big'):
        C=cluster(s2);k='no standing cell left' if not any(norm(c)[1] in orb for c in C) else 'other/unsettled'
        res[k]+=1
        if k[0:2]=='no' and ex is None:ex=(s,[norm(c) for c in C],E(s))
    else:res['object + %d carriers'%n]+=1
print('two carriers at once on single cell:',dict(res));print('example start',ex)
hits=[(q,d,b) for q,d in GL.items() if d==(2,2) for b in range(-4,5) if (lambda r:r[1]==1)(outcome(add(one,shift(f(q),(-8+b,-8))),orb,300))]
print('single-hit configurations used for trains',len(hits))
tr=collections.Counter()
for sp in(4,6,10,20):
    for q,d,b in hits[:24]:
        s=one
        for j in range(3):s=add(s,shift(f(q),(-8-sp*j+b,-8-sp*j)))
        t,n,ob,s2,_=outcome(s,orb,400);tr[(sp,n if isinstance(n,int) else ('none: standing cells %d'%sum(norm(c)[1] in orb for c in cluster(s2)) if n=='none' else n))]+=1
print('trains of 3 on one line, (spacing in cells, carriers out)',dict(tr))
# F6
def W(u,v,n):
    for _ in range(n):
        S=sum(np.roll(v,k,a) for k in(1,-1) for a in(0,1));u,v=v,np.where(S%2==0,S//2-u,u)
    return u,v
L=60;I,J=np.indices((L,L));rng=np.random.default_rng(1);h=rng.integers(-9,10,L);pl=(I+J)%L
u,v=h[(pl+1)%L],h[pl];a,b=W(u,v,500);print('F6 arbitrary diagonal plane wave exact after 500 ticks',np.array_equal(b,h[(pl-500)%L]))
r2=((I-30)**2+(J-30)**2)/50.;T=24
from fractions import Fraction
base=np.rint(40*np.exp(-r2)).astype(np.int64)
for mult,name in((1,'amp 40'),(2**T,'amp 40*2^24')):
    u,v=W(base*mult,base*mult,T);c=v[30,30]/mult;ring=np.array([v[30+r,30] for r in range(0,24,3)])/mult
    print(name,'profile along axis after',T,'ticks',ring.round(1))
x0=x1=base*1.
for _ in range(T):x0,x1=x1,sum(np.roll(x1,k,a) for k in(1,-1) for a in(0,1))/2-x0
print('real wave rule            ',np.array([x1[30+r,30] for r in range(0,24,3)]).round(1),'start',np.array([base[30+r,30] for r in range(0,24,3)]))
# warm: mean obeys m_{t+1}=average of neighbours? 
m=0;K=2*np.pi/L
for _ in range(60):
    n1=rng.normal(0,3,(2,L,L));cs=6*np.cos(K*I);u,v=np.rint(n1+cs).astype(int);o=[]
    for t in range(0,241,60):
        o.append((v*np.cos(K*I)).mean()*2);u,v=W(u,v,60)
    m=m+np.array(o)/60
print('warm ripple amplitude every 60 ticks',m.round(2),'diffusion D=1/4:',(6*np.exp(-K*K/4*np.arange(0,241,60))).round(2))
