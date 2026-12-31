"""Independent check: raw rounded rule at q = 2 in full 3-D (numpy), rod of 5x5 columns of stripes in empty space.
Every comparison is made only inside the light cone of the ends of the rod."""
import numpy as np, itertools, time
T0=time.time(); ok=True
def say(name,good,info=''):
    global ok; ok&=bool(good); print(('ok   ' if good else 'FAIL ')+name,info,flush=True)
def raw(a,b):
    S=np.zeros(b.shape,np.int16)
    S[1:]+=b[:-1];S[:-1]+=b[1:];S[:,1:]+=b[:,:-1];S[:,:-1]+=b[:,1:];S[:,:,1:]+=b[:,:,:-1];S[:,:,:-1]+=b[:,:,1:]
    return ((S+1)//3-a)%2
O=3 # column (x,y) sits at index (x+O,y+O); rod -1..3, array -3..5
def world(Z,rod=(-1,3)):
    ax=np.arange(-O,6);x,y,z=np.meshgrid(ax,ax,np.arange(-Z,Z+1),indexing='ij')
    ins=(x>=rod[0])&(x<=rod[1])&(y>=rod[0])&(y<=rod[1])
    return x,y,z,ins,(lambda t:((t//2+x+y)%2)*ins)
SRC=([(0,0,0)],[(0,2,-1),(1,1,1)])
def start(Z,marks0,marks1,rod=(-1,3)):
    x,y,z,ins,bg=world(Z,rod);a=bg(0).astype(np.int16);b=bg(1).astype(np.int16)
    for m,s in((marks0,a),(marks1,b)):
        for (i,j,k) in m: s[i+O,j+O,k+Z]^=1
    return a,b,bg
def P(n,z): return (z<0 and z+n>=0 and (z+n)%4==0) or (z>0 and z<=n-2 and (n-z)%4==2) or (z==0 and n%2==0 and n>=2)
def model(n,Z,x,y):
    z=range(-Z,Z+1)
    if (x,y)==(0,0): return [int((n==0 and k==0) or (n>=2 and abs(k)==n-2)) for k in z]
    if (x,y)==(0,1): return [int(k==0 and n%2==1 and n>=3) for k in z]
    if (x,y)==(0,2): return [int(P(n,k)) for k in z]
    if (x,y)==(1,1): return [int(P(n,-k)) for k in z]
    return [0]*(2*Z+1)
# 1. arbitrary lane: source follows the closed formula; contact cell toggles by the raw lane value at every even tick
Z=110;T=70;rng=np.random.default_rng(1)
for dens in (0.0,0.1,0.3,0.5):
    l0=[(2,2,k) for k in range(-Z,Z+1) if rng.random()<dens];l1=[(2,2,k) for k in range(-Z,Z+1) if rng.random()<dens]
    a,b,bg=start(Z,SRC[0]+l0,SRC[1]+l1);g=True;c=True;cold=0;reads=0
    for t in range(1,T):
        d=b^bg(t);w=slice(T,2*Z+1-T)   # inside the light cone
        for x in range(-O,6):
            for y in range(-O,6):
                if (x,y) in((2,2),(1,2)):continue
                if not np.array_equal(d[x+O,y+O][w],np.array(model(t,Z,x,y))[w]): g=False
        e=d[1+O,2+O].copy();e[Z]=0
        if e[w].any(): g=False
        n=raw(a,b)
        if t%2==0:
            new=(n^bg(t+1))[1+O,2+O,Z];lane=d[2+O,2+O,Z]
            c&=(new==(cold^lane));reads+=1;cold=new
        a,b=b,n
    say(f'arbitrary lane, density {dens}: source untouched, {reads} raw cell values taken up',g and c)
# 2. long messages: every bit used once, original goes on, echo goes back; contact blank between uses
def message(bits,Q,src=SRC,flip=None,ft=0):
    z0=-21;n=len(bits);T=-z0+Q*n+2*sum(bits)+12;Z=2*T+20
    m1=[(2,2,z0-Q*j) for j in range(n) if bits[j]];m0=[(2,2,z0-1-Q*j) for j in range(n) if bits[j]]
    a,b,bg=start(Z,src[0]+m0,src[1]+m1);f=[]
    for t in range(1,T):
        if flip and t==ft: b[flip[0]+O,flip[1]+O,flip[2]+Z]^=1
        if (b^bg(t))[1+O,2+O,Z]: f.append(t)
        a,b=b,raw(a,b)
    d=(b^bg(T))[2+O,2+O];pos=[int(k)-Z for k in np.nonzero(d)[0]]
    return f,[p for p in pos if 0<p<=T],[p for p in pos if -T<=p<0]
def expect(bits,Q):
    out=[];d=0
    for j,x in enumerate(bits):
        if x: out.append(23+Q*j+2*d);d+=1
    return out
for Q in (4,12):
    g=True
    for s in range(3):
        bits=[int(v) for v in np.random.default_rng(s).integers(0,2,24)]
        f,up,dn=message(bits,Q);g&=f==expect(bits,Q) and len(up)==sum(bits) and len(dn)==sum(bits)
    say(f'messages of 24 bits, spacing {Q}: uses at the predicted ticks, two copies each exported',g)
# 3. controls
bits=[1,0,1,1,0,1]
f=[message(bits,12,(SRC[0][:i],SRC[1]) if i==0 else (SRC[0],[SRC[1][i-1]]))[0] for i in (0,1,2)]
say('control: leave out any one of the three wrong cells, nothing is read',all(x==[] for x in f),f)
x,y,z,ins,bg=world(60);say('control: lane empty, contact cell stays blank',message([0]*6,12)[0]==[])
# 4. one extra wrong cell at tick 40/41, uses after tick 60
rng=np.random.default_rng(5);cnt=[0,0,0];bits=[1,0,1,1,0,0,1,0];ref=message(bits,12)[0]
for _ in range(60):
    c=(int(rng.integers(-1,4)),int(rng.integers(-1,4)),int(rng.integers(-5,6)));ft=40
    if (sum(c)+ft)%2: c=(c[0],c[1],c[2]+1)
    f=message(bits,12,flip=c,ft=ft)[0];u=[t for t in f if t>60];v=[t for t in ref if t>60]
    cnt[0 if f==ref else 1 if len(u)==len(v) and all(abs(p-q)<=4 for p,q in zip(u,v)) else 2]+=1
say('one extra wrong cell: unchanged / later uses right but delayed / wrong',cnt[2]>0 and cnt[0]>0,cnt)
# 5. majority of three unknown movers, helper supplied by the source (one use), in a larger rod
def maj(p,q,w):
    Z=110;a,b,bg=start(Z,[(-0,1,0)]+([(2,3,-28)] if q else [])+([(1,4,28)] if w else [])+([(0,3,-28)] if p else []),
        [(1,0,-1),(1,2,1)]+([(2,3,-27)] if q else [])+([(1,4,27)] if w else [])+([(0,3,-27)] if p else []),rod=(-3,5))
    r=0
    for t in range(1,40):
        if (b^bg(t))[1+O,3+O,Z]: r+=1
        a,b=b,raw(a,b)
    return r
r=[maj(*v) for v in itertools.product((0,1),repeat=3)]
say('two unknown movers (2,3) up and (1,4) down: contact fires iff both (AND)',[maj(0,q,w) for q in(0,1) for w in(0,1)]==[0,0,0,1],r)
# 6. a rod of finite length dies from its ends
def ends(L):
    Z=L+4;x,y,z,ins,bg=world(Z);cap=(abs(z)<=L);a=(bg(0)*cap).astype(np.int16);b=(bg(1)*cap).astype(np.int16)
    for t in range(1,3*L):
        if ((b^bg(t))[1:-1,1:-1,Z-1:Z+2]*ins[1:-1,1:-1,Z-1:Z+2]).any(): return t
        a,b=b,raw(a,b)
e=[ends(L) for L in (10,20,40)];say('finite rod of half length 10, 20, 40: middle disturbed at tick',all(v is not None for v in e),e)
print('time %.0f s'%(time.time()-T0));print('all as expected' if ok else 'NOT as expected')
