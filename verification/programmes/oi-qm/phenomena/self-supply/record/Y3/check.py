# raw rule X(t+1) = (floor((sum of 6 + 1)/3) - X(t-1)) mod 2 in 3-D, plain numpy; no mark law, no engine shared with eng.h / ca.py
import numpy as np, random, time, sys
t0=time.time(); allok=True
def say(ok,s,*r):
    global allok; allok&=bool(ok); print('ok  ' if ok else 'BAD ',s,*r)
NX,NY=13,12; X0,Y0=-6,-4
def grid(nz):
    x=np.arange(NX)[:,None,None]+X0; y=np.arange(NY)[None,:,None]+Y0; z=np.arange(nz)[None,None,:]-nz//2
    return x,y,z
def back(t,x,y,z,rod):
    b=((t//2+x+y)%2)*np.ones_like(z)
    if rod: b=b*((x>=rod[0])&(x<=rod[1])&(y>=rod[2])&(y<=rod[3]))
    return b.astype(np.int8)
def simulate(seed,T,nz,rod=None,flips={}):
    """seed: list (slice,x,y,z). yields t, wrong cells (difference to background)"""
    x,y,z=grid(nz); S=[back(0,x,y,z,rod),back(1,x,y,z,rod)]
    for s,a,b,c in seed: S[s][a-X0,b-Y0,c+nz//2]^=1
    P=[np.pad(back(s,x,y,z,rod),1,mode='constant') for s in range(4)]
    for s in range(4):  # frame = undisturbed background, one cell wider
        xx=np.arange(NX+2)[:,None,None]+X0-1; yy=np.arange(NY+2)[None,:,None]+Y0-1
        P[s]=back(s,xx,yy,np.arange(nz+2)[None,None,:],rod)
    a,b=S
    for t in range(1,T):
        yield t,b^back(t,x,y,z,rod)
        F=P[t%4].copy(); F[1:-1,1:-1,1:-1]=b
        m=F[2:,1:-1,1:-1].astype(int)+F[:-2,1:-1,1:-1]+F[1:-1,2:,1:-1]+F[1:-1,:-2,1:-1]+F[1:-1,1:-1,2:]+F[1:-1,1:-1,:-2]
        a,b=b,(((m+1)//3-a)%2).astype(np.int8)
        if t+1 in flips:
            for q in flips[t+1]: b[q[0]-X0,q[1]-Y0,q[2]+nz//2]^=1
SRC=[(0,0,1,0),(0,1,1,-1),(0,1,1,1),(1,1,0,-1),(1,1,1,0),(1,2,1,1)]
def lanes(A,B,Q,t1):
    out=[]
    for j,(p,q) in enumerate(zip(A,B)):
        d=t1+j*Q-1
        if p: out+=[(1,-2,1,-d),(0,-2,1,-d-1)]
        if q: out+=[(1,-1,2,d),(0,-1,2,d+1)]
    return out
def expect(A,B,Q,t1):
    N=0;e=[]
    for j,(p,q) in enumerate(zip(A,B)):
        if p and q: e.append(t1+j*Q+2*N+1);N+=1
    return e
def formula(n,nz):   # closed form of the source, own transcription
    z=np.arange(nz)-nz//2; az=abs(z); W=np.zeros((NX,NY,nz),bool)
    if n%2==0: W[0-X0,1-Y0]|=z==0
    c=((az>=2)&(az<=n-3)&((n-az)%6==3))|((az==1)&(n%2==0))|((z==0)&(n%6==1)); W[1-X0,1-Y0]=c
    d=((z<=-2)&(z+n>=0)&((z+n)%6==0))|((z==-1)&(n%2==1))|((z==0)&(n%6==4)); W[1-X0,0-Y0]=d; W[2-X0,1-Y0]=d[::-1]
    return W
def gate(A,B,Q,rod=None,src=SRC,t1=24,cmp_=True):
    T=t1+Q*len(A)+2*len(A)+12; nz=2*T+5; fire=[];same=True;con=0
    for t,w in simulate(src+lanes(A,B,Q,t1),T,nz,rod):
        if w[-1-X0,1-Y0,nz//2]: fire.append(t)
        v=w.astype(bool).copy(); con|=v[-1-X0,1-Y0].sum()>1; v[-1-X0,1-Y0]=0;v[-2-X0,1-Y0]=0;v[-1-X0,2-Y0]=0
        if cmp_ and (v!=formula(t,nz)).any(): same=False
    return fire,same and not con
r=random.Random(7)
for Q in (20,12):
    for k in range(4):
        n=6;A=[r.randint(0,1) for _ in range(n)] if k else [1]*n;B=[r.randint(0,1) for _ in range(n)] if k else [1]*n
        f,s=gate(A,B,Q); say(f==expect(A,B,Q,24) and s,'raw 3-D: contact shows AND, source = closed form everywhere; Q',Q,A,B)
A=[1,0,1,1,0,1];B=[1,1,0,1,0,1]
bad=[gate(A,B,20,src=[q for q in SRC if q!=o],cmp_=False)[0]==expect(A,B,20,24) for o in SRC]
say(not any(bad),'control: without any one of the six wrong cells the gate fails',bad)
f,s=gate(A,B,20,src=[],cmp_=False); say(f==[],'control: no source, no reading',f)
f,s=gate(A,B,20,rod=(-3,3,-1,3)); say(f==expect(A,B,20,24) and s,'stripes only in the rod -3<=x<=3, -1<=y<=3, zeros outside',f)
# both slots coded: bit 1 = signal in slot 1, bit 0 = signal in slot 0, both lanes; one lane damaged
bits=[1,0,0,1]; A=sum([[1-b,b] for b in bits],[]); B=list(A)
f,_=gate(A,B,20); say(f==expect(A,B,20,24) and len(f)==len(bits),'two-slot code: one firing per bit',f)
good=0
for lane in (0,1):
    for i in range(len(A)):
        W=[list(A),list(B)];W[lane][i]^=1
        f,s=gate(W[0],W[1],20); g=expect(W[0],W[1],20,24); full=expect(A,B,20,24)
        ok=f==g and s and len(f)==len(full)-(A[i])
        good+=ok
say(good==16,'two-slot code, one signal added or removed in one lane (16 cases): added = ignored, removed = that bit reported missing, all later bits right')
# S1's reader, own program: arbitrary lane (2,2), source of three wrong cells
S3=[(0,0,0,0),(1,0,2,-1),(1,1,1,1)]
T=60;nz=2*T+5; rr=np.random.default_rng(1)
def s1(dens):
    seed=list(S3)
    for s in (0,1): seed+=[(s,2,2,int(z)) for z in np.nonzero(rr.random(nz)<dens)[0]-nz//2]
    return list(w.copy() for _,w in simulate(seed,T,nz))
R0=s1(0);ok=True;cnt=0
for d in (.1,.4,.5):
    R=s1(d)
    for t in range(1,T-1):
        D=(R[t]!=R0[t]); D[2-X0,2-Y0]=0; D[1-X0,2-Y0,nz//2]=0  # only the light cone of the centre counts
        ok&=not D[:,:,t+1:nz-t-1].any()
    for i in range(1,T-3,2):  # tick t=i+1 even
        t=i+1; F=lambda q:R[q-1][1-X0,2-Y0,nz//2]
        ok&=F(t+1)==F(t-1)^R[t-1][2-X0,2-Y0,nz//2]; cnt+=1
say(ok,'S1 reader: source untouched by an arbitrary lane, contact takes up the raw lane cell; reads checked',cnt)
print('time %d s'%(time.time()-t0)); print('all as expected' if allok else 'FAILED')
