from core import *
import itertools
rng=np.random.default_rng(2)
# --- half-speed front bound, own random search incl. sharpness; what happens when the hypothesis max(b,q-1-b)<=9 fails
def front(q,b,T=24,trans=11,trials=12):
    best=0
    for k in range(trials):
        nz=2*T+16; a=np.full((trans,trans,nz),b);c=a.copy()
        for z in(a,c): z[:,:,:8]=rng.integers(0,q,(trans,trans,8)) if k%3 else rng.choice([0,q-1],(trans,trans,8))
        s=Sim(q,a,c,0); s.to(T); m=np.argwhere((s.b!=b).any(axis=(0,1)))[:,0]; m=m[(m>=8)&(m<8+T+2)]
        best=max(best,(m.max()-7) if len(m) else 0)
    return int(best)
print('axial reach after 24 ticks (bound 12):',{(q,b):front(q,b) for q,b in((8,3),(8,4),(10,0),(10,9),(10,5),(9,0),(19,9),(2,0),(2,1))})
print('hypothesis broken:',{(q,b):front(q,b) for q,b in((11,0),(12,0),(20,0),(21,10),(41,20),(101,50),(1001,500),(10**6,5*10**5))},flush=True)
# sharpness by layered profile f=(1,2,2,1)
g=table([1,2,2,1]); z=np.arange(-60,120)
a,c=3+g(-1-2*z)*0+g(-1-2*z),3+g(0-2*z)
for t in range(0,60):
    S=4*c+np.roll(c,1)+np.roll(c,-1); a,c=c,(R(S)-a)%8
    assert (c==3+g(t+1-2*z)).all()
print('speed 1/2 plane pulse exact')
# compact version: patch transverse radius r, sharp on axis for how long
for r in (4,8,16):
    N=2*r+40;x=np.arange(N)-N//2;zz=np.arange(100)-10
    m=(abs(x)[:,None]<=r)&(abs(x)[None,:]<=r)
    a=3+m[:,:,None]*g(-1-2*zz);c=3+m[:,:,None]*g(-2*zz)
    s=Sim(8,a,c,0); last=0
    for t in range(1,80):
        s.to(t); foremost=np.argwhere(s.b[N//2,N//2]!=3)[:,0].max()-10
        if foremost>=t//2: last=t
        else: break
    print('patch radius',r,'keeps speed 1/2 on the axis until tick',last)
# --- nine-level ray
N=61;c0=N//2;a=np.full((N,)*3,(6*-1)%9);b=np.full((N,)*3,0);b[c0,c0,c0]=8
s=Sim(9,a,b,0);d=[]
for t in range(1,31):
    s.to(t); d.append(int(s.b[c0,c0,c0+t])-(6*t)%9 if t<=30 else 0)
print('nine-level ray',d)
# same with one stray error next to the ray, and with random background errors
def ray(err=None,p=0):
    a=np.full((N,)*3,3);b=np.zeros((N,)*3,int);
    def ap(a,b):
        if err: b[err]=(b[err]+1)%9
        if p:
            r=np.random.default_rng(7)
            for z in(a,b): m=r.random(z.shape)<p; z[m]=(z[m]+r.integers(1,9,m.sum()))%9
    ap(a,b); a2,b2=a.copy(),b.copy(); b2[c0,c0,c0]=(b2[c0,c0,c0]+8)%9
    s,s2=Sim(9,a,b,0),Sim(9,a2,b2,0); reach=0
    for t in range(1,30):
        s.to(t);s2.to(t); h=[s.b[c0+i*t,c0+j*t,c0+k*t]!=s2.b[c0+i*t,c0+j*t,c0+k*t] for i,j,k in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))]
        if any(h): reach=(t,int(sum(h)))
    return reach
print('ray survival (tick, of six rays): clean',ray(),'one error at (1,0,9)',ray((c0+1,c0,c0+9)),'p=1e-3',ray(p=1e-3),'p=1e-2',ray(p=1e-2))
