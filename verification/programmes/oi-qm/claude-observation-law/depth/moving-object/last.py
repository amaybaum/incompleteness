import sys
sys.argv=['x',sys.argv[1]]+['none']+sys.argv[2:]
from t345 import *
import numpy as np
w=4 if d==2 else 2
z=(0,)*d
def U(i,s=1):
    u=[0]*(2*d);u[i]=s;return {z:u}
if 'units' in sys.argv:
    for i in range(2*d) if d==2 else (0,2):
        for s in (1,-1): contacts('standing unit dir %d sign %d'%(i,s),U(i,s),1,150,10,w)
if 'square' in sys.argv:
    sq={(1,1):[1,0,0,0],(0,0):[0,0,0,-1],(1,0):None,(0,1):None}
    sq={(1,1):[1,0,-1,0],(0,0):[0,-0,0,0]}
    # square of side 1: corners (1,1) and (0,0) active together
    sq={(1,1):[1,0,-1,0],(0,0):[0,1,0,-1]}
    assert cn(run(sq,4))==cn(sq) or cn(run(sq,2))==cn(sq)
    contacts('standing square',sq,1,300,10,w)
if 'patience' in sys.argv:
    C=Counter();n=0
    for v in (3,-3):
        for i in range(4):
            for off in range(-4,5):
                for ph in range(3):
                    for r in (12,13):
                        p=[0,0];p[i//2]=-r*(1-2*(i&1));p[1-i//2]=off;p[0]+=4
                        L=[0]*4;L[i]=v;g=mover(z,0,1,ph)
                        if sum(p)%2!=sum(next(iter(g)))%2:continue
                        f={tuple(p):L};a=run(merge(g,f),60)
                        if a==merge(run(g,60),run(f,60)):continue
                        n+=1
                        t=60
                        while t<1500:
                            k=desc(a)
                            if len(k)>1:break
                            a=run(a,30);t+=30
                        k=desc(run(a,30));C[('mover' if 'M' in k else 'no mover')+(', free 3 out' if 'u3' in k else '')+(', still one lump' if len(k)==1 else '')]+=1
    print('mover + free 3, followed to 1500 ticks: contacts',n,dict(C))
if 'gas' in sys.argv:
    for rho in (.005,.01,.02,.04):
        random.seed(5);life=[]
        for sd in range(30):
            a=mover(z,0,1,0)
            for i in range(-60,61):
                for j in range(-60,61):
                    if (i+j)%2 or max(abs(i),abs(j))<4:continue
                    L=[3*random.choice((1,-1)) if random.random()<rho else 0 for _ in range(4)]
                    if any(L):a[(i,j)]=L
            t=0;last=0
            while t<54:
                a=step(a,d);t+=1
                if any(cn(p) in MV for p in parts(a)):last=t
                elif t-last>15:break
            life.append(last)
        life.sort();print('gas of +-3, rho per direction',rho,'mover life median',life[15],'quartiles',life[7],life[22],'(cap 54)')
if 'gassound' in sys.argv:
    import importlib
    sys.argv=['x','none'];
    src=open('sound2.py').read().split("rng=np.random")[0];ns={};exec(src,ns);rng=np.random.default_rng(3);L=128
    I,J=np.mgrid[0:L,0:L]
    for rho in (.02,.1,.3):
        for j in ((2,0),(1,0)):
            ph=2*np.pi*(j[0]*I+j[1]*J)/L;C=np.zeros(260);k=2*np.pi*np.hypot(*j)/L
            for rep in range(3):
                pr=rho*(1+.8*np.cos(ph))/2;r=rng.random((4,L,L));a=3*((r<pr).astype(int)-(r>1-rho*(1-.8*np.cos(ph))/2).astype(int))
                for t in range(260):C[t]+=(a.sum(0)*np.cos(ph)).sum();a,_=ns['step'](a,2,'R1')
            C/=C[0];r,wv,g=ns['fit'](C);print('gas rho',rho,'wavelength',L//j[0],'speed %.3f period %.0f damping*period %.2f misfit %.3f'%(wv/k,2*np.pi/wv,2*np.pi*g/wv,(r/260)**.5))
if 'pulse' in sys.argv:
    src=open('sound2.py').read().split("rng=np.random")[0];ns={};exec(src,ns);L=161;c=80
    I,J=np.mgrid[0:L,0:L];rr=np.hypot(I-c,J-c)
    for A in (50,500,5000):
        g0=A/4*np.exp(-rr**2/72);a=np.stack([np.rint(g0).astype(np.int64)]*4);b=np.stack([g0]*4)
        for t in range(1,101):
            a,_=ns['step'](a,2,'R1');S=b.sum(0);o=S/2-b[[1,0,3,2]];b=np.stack([np.roll(o[i],1-2*(i&1),i//2) for i in range(4)])
            if t in(50,100):
                x=a.sum(0).astype(float);y=b.sum(0);x+=np.roll(x,1,0);y+=np.roll(y,1,0);rad=lambda q:(np.abs(q)*rr).sum()/np.abs(q).sum()
                print('pulse A',A,'t',t,'radius law R1 %.1f linear %.1f correlation %.2f'%(rad(x),rad(y),(x*y).sum()/np.sqrt((x*x).sum()*(y*y).sum())))
