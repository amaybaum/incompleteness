import sys, itertools, random, time
sys.path.insert(0,'../BUILD'); sys.dont_write_bytecode=True
import numpy as np
from world import World
from law import W
import dig
class BW(World):
    def bounce(w,rev=False):
        at={}
        for c in w.c: at.setdefault(c['pos'],[]).append(c)
        P=[(m,h) for p in sorted(at) for m in at[p] for h in at[p] if m['kind']=='M' and h['kind']=='R' and m['mask']>>h['lab']&1]
        for m,h in (P[::-1] if rev else P):
            if m['v']==-h['v']: m['v'],h['v']=h['v'],m['v']
    def step(w): World.step(w); w.bounce()
    def untouch(w,r,l):
        g=w.g
        for e,h in ((w.c[l],w.c[r]),(w.c[r],w.c[l])):
            K,H=e['kind'],h['kind']
            if K=='T' and H=='C' and e['listen'] and e['listen']==h['lab']: e['u']^=g.x[h['i']]
            if K=='C' and H=='N' and e['mask']>>h['lab']&1: g.add(h['i'],e['i'])
            if K=='S' and H=='R' and e['lab']==h['lab']: g.add(e['i'],h['i'])
            if H in 'RS' and e['mask']>>h['lab']&1:
                if K=='T' and e['u']: e['t'],e['m']=g.turn(h['i'],e['t'],e['m'])
                elif K=='P': g.shift(h['i']);g.shift(h['i']);g.shift(h['i'])
                elif K=='N': g.add(h['i'],e['i'])
                elif K=='H': g.add(e['i'],h['i'])
    def back(w):
        w.bounce(True); at={}
        for i,c in enumerate(w.c): at.setdefault(c['pos'],([],[]))[c['v']<0].append(i)
        for p in sorted(at)[::-1]:
            for r in at[p][0][::-1]:
                for l in at[p][1][::-1]: w.untouch(r,l)
        for c in w.c: c['pos']=(c['pos']-c['v'])%w.L
    def snap(w): return (str(w.c),w.g.key(),tuple(w.g.x))
def build(sa,sb,co,d=0,e=0,early=False):
    # d: A's train starts d places farther away; e: B's; early: pairs parted later
    w=BW(400);co=iter(co);c=w.cell; z=lambda:next(co,0); k0=6 if early else 0
    c('S',104+k0,-1,lab=1);c('S',116+k0,-1,lab=0);c('R',96-k0,1,lab=0);c('R',96-k0,1,lab=1)
    for k in (0,1): c('T',98-k0,1,mask=1<<k,t=z())
    c('C',110+k0,-1,mask=8,lab=7);c('C',94-k0,1,mask=4,lab=9)
    for k in (0,1): c('M',150+e,-1,mask=1<<k);c('M',86,1,mask=1<<k)
    A0=len(w.c)
    if sa: c('T',80-d,1,mask=2,t=z())
    a0=c('N',78-d,1,mask=2,lab=3);c('T',70-d,1,mask=1,t=z(),u=0,listen=7);a1=c('N',68-d,1,mask=1,lab=4)
    if sb==0: b0=c('N',130+e,-1,mask=2,lab=2);c('T',160+e,-1,mask=1,t=z(),u=0,listen=9);b1=c('N',162+e,-1,mask=1,lab=4)
    else:
        c('P',130+e,-1,mask=3)
        for k in (0,1): c('T',132+e,-1,mask=1<<k,t=z())
        b0=c('N',134+e,-1,mask=3,lab=2)
        for k in (0,1): c('T',136+e,-1,mask=1<<k,t=z())
        for k in range(3): c('P',138+2*k+e,-1,mask=3)
        c('T',160+e,-1,mask=2,t=z(),u=1,listen=9);b1=c('N',162+e,-1,mask=3,lab=4)
    w.start();return w,a0,a1,b0,b1
class Dig:                       # own ordinary digits; the turner's coin and memory aren't used
    def __init__(s,n,p): s.n=n;s.x=[0]*n;s.p=list(p)
    def add(s,S,R): s.x[R]^=s.x[S];s.p[S]^=s.p[R]
    def shift(s,a): s.p[a]^=s.x[a]
    def turn(s,a,t,m): s.x[a],s.p[a]=s.p[a],s.x[a];return t,m
class Psi:                       # own state vector; reading a digit projects, branches given by a script
    def __init__(s,n,script): s.n=n;s.v=np.zeros((2,)*n,complex);s.v[(0,)*n]=1;s.sc=list(script);s.used=0;s.pr=1.;s.x=s
    def add(s,S,R):
        v=np.moveaxis(s.v,(S,R),(0,1)); u=v.copy();u[1]=v[1,::-1];s.v=np.moveaxis(u,(0,1),(S,R))
    def shift(s,a): v=np.moveaxis(s.v,a,0).copy();v[1]*=1j;s.v=np.moveaxis(v,0,a)
    def turn(s,a,t,m): v=np.moveaxis(s.v,a,0);s.v=np.moveaxis(np.stack([v[0]+v[1],v[0]-v[1]])/2**.5,0,a);return t,m
    def __getitem__(s,a):
        v=np.moveaxis(s.v,a,0);p=[float((abs(v[b])**2).sum()) for b in (0,1)]
        if p[1]<1e-9: b=0
        elif p[0]<1e-9: b=1
        else:
            if s.used>=len(s.sc): s.sc.append(0)
            b=s.sc[s.used];s.used+=1
        u=np.zeros_like(v);u[b]=v[b]/p[b]**.5;s.v=np.moveaxis(u,0,a);s.pr*=p[b];return b
def read(w,r,sb): a0,a1,b0,b1=r;return w.x(a1),w.x(b1)^(1^w.x(b0) if sb else 0)
def corr(engine,sa,sb,T,**k):
    s=0.;tot=0.
    if engine=='psi':
        script=[]
        while True:
            w,*r=build(sa,sb,(),**k);w.g=Psi(w.g.n,script)
            for _ in range(T): w.step()
            a,b=read(w,r,sb);s+=w.g.pr*(-1)**(a^b);tot+=w.g.pr;script=w.g.sc[:w.g.used]
            while script and script[-1]: script.pop()
            if not script: break
            script[-1]=1
    elif engine=='digits':
        n=build(sa,sb,())[0].g.n
        for p in itertools.product((0,1),repeat=n):
            w,*r=build(sa,sb,(),**k);w.g=Dig(n,p)
            for _ in range(T): w.step()
            a,b=read(w,r,sb);s+=(-1)**(a^b)/2**n;tot+=2.**-n
    else:
        n=4+sa+4*sb
        for co in itertools.product((0,1),repeat=n):
            w,*r=build(sa,sb,co,**k)
            if engine=='additive': w.g=dig.A(w.g.n)
            for _ in range(T): w.step()
            a,b=read(w,r,sb);s+=(-1)**(a^b)/2**n;tot+=2.**-n
    assert abs(tot-1)<1e-9;return round(s,6)
def S(engine,T=60,**k):
    v=[corr(engine,a,b,T,**k) for a in (0,1) for b in (0,1)];return v,round(max(abs(sum(v)-2*x) for x in v),6)
if __name__=='__main__':
    j=sys.argv[1]
    if j=='a':
        for e in ('law','additive','psi'): print(e,*S(e),flush=True)
        print('A 40 places later:',*S('law',T=85,d=40),flush=True);print('A later, state vector:',*S('psi',T=85,d=40),flush=True)
        print('B 40 places later:',*S('psi',T=110,e=40)); print('pairs closer to start, own places:',*S('psi',early=True))
        random.seed(3);bad=ch=0
        for t in range(400):
            w=BW(6);
            for K in random.choices('SRTNCMMRP',k=7): w.cell(K,random.randrange(6),random.choice((1,-1)),lab=random.randrange(3),mask=random.randrange(8),u=random.randrange(2),t=random.randrange(2),listen=random.randrange(3))
            for q in w.c: q['m']=random.randrange(2)
            w.start();n=w.g.n
            for _ in range(12):
                if n>1: w.g.add(*random.sample(range(n),2))
                if n: a=random.randrange(n);w.g.turn(a,random.randrange(2),0);w.g.shift(random.randrange(n))
            w.g.x=[random.randrange(2) for _ in range(n)]
            z=w.snap();w.step();bad0=w.snap()!=z;w.back();bad+=w.snap()!=z;ch+=bad0
        print('one step and back: 400 random states of all kinds, changed by step',ch,', not restored',bad)
    else: print('own digits, first setting pairs',[corr('digits',a,b,60) for a in (0,1) for b in (0,1)])
