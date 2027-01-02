"""Independent check on the raw rule in full 3-D (numpy). Uses only the stored background files. Ends 'all as expected'."""
import numpy as np, sys, time
import wire
t0=time.time();rng=np.random.default_rng(5);ok=True
def say(n,c):
    global ok;ok&=bool(c);print(('ok   ' if c else 'FAIL ')+n,flush=True)
def nsum(b):
    return sum(np.roll(b,s,a) for a in range(3) for s in (1,-1))
def step(a,b): return ((nsum(b)+1)//3-a)%2          # raw rounded rule, q=2, torus
def ph(t): return (t//2)%2
def load(fn,M):
    _,Q,h,G,L=open(fn).read().split();Q=int(Q);h=int(h)
    f=lambda S:np.array([[int(ch) for ch in s] for s in S.split('/')]).reshape(h+2,Q,Q).transpose(1,2,0)
    g,l=f(G),f(L)
    ext=lambda a:np.concatenate([np.repeat(a[:,:,:1],M,2),a[:,:,1:-1],np.repeat(a[:,:,-1:],M,2)],2)
    return Q,h,ext(g),ext(l)
FN='D8_3_H16.bg'
Q,h,g,l=load(FN,150);Z=g.shape[2];core=np.zeros_like(l);core[:,:,150:150+h]=l[:,:,150:150+h]
# upper and lower far patterns may differ: the seam of the torus is only reached after 150 ticks; cells at the seam are masked
seam=np.zeros_like(l);seam[:,:,:2]=1;seam[:,:,-2:]=1
def run(T,start,d,noise,flip=None):
    a=g.copy();b=g.copy()
    if start: a^=core*rng.integers(0,2,g.shape);b^=core*rng.integers(0,2,g.shape)
    if flip: b=b.copy();b[flip]^=1
    H=[a^g,b^g];t=1
    while t<T:
        n=step(a,b);t+=1;n=np.where(seam,g^ph(t),n)
        n=n^(noise*(rng.random(g.shape)<d/2));a,b=b,n;H.append(b^g^ph(t))
    return np.array(H)
H=run(100,0,0,core);say('background is exact (raw rule, 100 ticks)',H.sum()==0)
H=run(140,1,0.02,core);say('random content + 2 % noise in all live device cells: no cell off the live set is ever wrong',(H*(1-l)).sum()==0 and H.sum()>0)
up=H[:,:,:,150+h:300+h-4];dn=H[:,:,:,4:150]
say('lanes: every mark moves outwards one cell per tick (nothing returns)',(up[1:,:,:,1:]==up[:-1,:,:,:-1]).all() and (dn[1:,:,:,:-1]==dn[:-1,:,:,1:]).all() and up.sum()>0 and dn.sum()>0)
bad=core*0;bad[(slice(None),slice(None),slice(150,150+h))]=1-l[:,:,150:150+h]
H=run(100,0,0.02,bad);say('control: noise on the other device cells does disturb cells off the live set',(H*(1-l)).sum()>0)
cells=np.argwhere(core);stay=0
for c in cells[rng.permutation(len(cells))[:25]]:
    H=run(120,0,0,core,flip=tuple(c));stay=max(stay,int(np.nonzero((H*core).sum((1,2,3)))[0].max()))
say('25 random single errors all leave the device (longest stay %d ticks)'%stay,stay<80)
# same start in the C++ program (live cells only, matched load): numbers of wrong device cells must agree
import subprocess,os
xx,yy,zz=np.meshgrid(np.arange(Q),np.arange(Q),np.arange(Z)-150,indexing='ij')
a=g^(core*((xx*7+yy*13+zz*31+xx*yy*zz*5)%11<4));b=g^(core*((xx*3+yy*17+zz*29+xx*zz*7)%13<5));r=[]
for t in range(2,141):
    old=((b^g^ph(t-1))*core).sum();a,b=b,np.where(seam,g^ph(t),step(a,b))
    if t%10==0: r.append(int(((b^g^ph(t))*core).sum()+old))
say('raw 3-D run and the lifetime program agree at 14 ticks',r==[int(v) for v in open('cross.log').read().split()] and sum(r)>50)
# closed wire: a mover circulates for ever in a finite ring
def ring(a,D):
    q=[(2+i,3,2) for i in range(a)]+[(2+a,3,2+i) for i in range(a)]+[(2+a-i,3,2+a) for i in range(a)]+[(2,3,2+a-i) for i in range(a)]
    return q,wire.bgsat(D,q,torus=(1,1,1),closed=True,tmo=30)
q,x=ring(3,(8,8,8));
if isinstance(x,dict):
    G=np.zeros((8,8,8),int)
    for c,v in x.items(): G[c]=v
    a,b=G.copy(),G.copy();a[q[0]]^=1;b[q[1]]^=1;pos=[];only=True
    for t in range(2,1202):
        a,b=b,step(a,b);m=b^G^ph(t);w=np.argwhere(m);only&=len(w)==1 and tuple(w[0]) in q
        pos.append(q.index(tuple(w[0])) if only else -1)
    say('closed wire of 12 cells in an exact background of all space: one mover goes round for 1,200 ticks, 100 turns',only and all(p==(i+2)%12 for i,p in enumerate(pos)))
    a,b=G.copy(),G.copy()
    for t in range(2,60): a,b=b,step(a,b)
    say('the same background without the mover stays exact',((b^G^ph(59)).sum()==0))
else: say('ring background found',False)
# dual-rail NOT: the two rails change places
import notgate
A,B,xg=notgate.build();G0=np.zeros((11,10,22),int)
for c,v in xg.items(): G0[c]=v
Mz=200;GN=np.concatenate([np.repeat(G0[:,:,:1],Mz,2),G0,np.repeat(G0[:,:,-1:],Mz,2)],2);bits=rng.integers(0,2,20)
a,b=GN.copy(),GN.copy()
for k,v in enumerate(bits):
    r=(2,4) if v==0 else (8,4);z=Mz-4-8*k;a[r][z-1]^=1;b[r][z]^=1
T=1;sm=np.zeros_like(GN);sm[:,:,:2]=1;sm[:,:,-2:]=1
for t in range(2,221): a,b=b,np.where(sm,GN^ph(t),step(a,b))
m=b^GN^ph(220);w=[tuple(c) for c in np.argwhere(m)];top=sorted([c for c in w if c[2]>Mz+22],key=lambda c:-c[2])
got=[(1 if c[0]==2 else 0) for c in top];lenA,lenB=len(A),len(B)
say('dual-rail NOT: %d of 20 random bits have passed, each as one mover on the other rail (wires of %d and %d cells)'%(len(got),lenA,lenB),len(got)>=12 and lenA==lenB and got==[int(v) for v in bits[:len(got)]] and len(w)==20)
# mirrors made of two endless readers of S1 on stripes: lane (2,2), sources at height 0 and at height E, turned round
X=9;Zm=420;xx,yy,zz=np.meshgrid(np.arange(X)-2,np.arange(X)-2,np.arange(Zm)-Zm//2,indexing='ij')
# stripes need even torus: use a padded box with exact values outside instead
def bg(t): return (t//2+xx+yy)%2
def st(a,b,t):
    p=np.pad(b,1);S=p[2:,1:-1,1:-1]+p[:-2,1:-1,1:-1]+p[1:-1,2:,1:-1]+p[1:-1,:-2,1:-1]+p[1:-1,1:-1,2:]+p[1:-1,1:-1,:-2]
    n=((S+1)//3-a)%2;o=bg(t);n[0]=o[0];n[-1]=o[-1];n[:,0]=o[:,0];n[:,-1]=o[:,-1];n[:,:,0]=o[:,:,0];n[:,:,-1]=o[:,:,-1];return n
def cav(E,z0,T,mover=True):
    a,b=bg(0),bg(1);P=lambda A,x,y,z:A.__setitem__((x+2,y+2,z+Zm//2),A[x+2,y+2,z+Zm//2]^1)
    P(a,0,0,0);P(b,0,2,-1);P(b,1,1,1)
    P(a,4,4,E);P(b,4,2,E-1);P(b,3,3,E+1)
    if mover: P(a,2,2,z0);P(b,2,2,z0+1)
    r=[]
    for t in range(2,T):
        a,b=b,st(a,b,t);r.append(int(((b!=bg(t))[4,4,Zm//2+1:Zm//2+E]).sum()))
    return r
good=[(E,z0) for E in (16,20,24) for z0 in range(3,9) if min(sum(cav(E,z0,200)[i:i+30]) for i in range(0,160,10))>0]
say('two endless readers facing one lane keep a mover between them for 200 ticks: %d of 18 placements'%len(good),len(good)>0)
say('control: without the mover the space between them stays empty',max(cav(16,4,200,False))==0)
print('%.0f s'%(time.time()-t0));print('all as expected' if ok else 'NOT as expected')
