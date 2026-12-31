"""Route 4. 64 worlds in the bits of uint64, torus N^3. q=2.
known(cell slot) = same value in all 64 worlds. Quiet known box of side L in a sea that is random in both slots."""
import numpy as np,sys
rng=np.random.default_rng(5)
def nb(c):
    for ax in range(3):
        for s in(1,-1): yield np.roll(c,s,ax)
def F(c,add):
    a=b=d=np.zeros_like(c)
    for v in nb(c):
        k=a&v; a=a^v; k2=b&k; b=b^k; d=d^k2     # sum=a+2b+4d
    if add: return a
    return (b&~d)|(d&~b&~a)                      # 2,3,4
def rnd(sh): return rng.integers(0,2**64,sh,dtype=np.uint64)
def same(x): return (x==0)|(x==np.uint64(2**64-1))
def sea(L,N,T,add,mode):
    p,c=rnd((N,)*3),rnd((N,)*3)
    a=(N-L)//2; s=(slice(a,a+L),)*3
    I=np.indices((N,)*3).sum(0)%2
    if mode=='box': p[s]=0;c[s]=0
    if mode=='oneworld':                          # only one parity world is noisy, the other quiet everywhere
        p[I==1]=0; c[I==0]=0
    m=N//2; out=[]
    for t in range(T+1):
        if t%4==0 or t<4: out.append((t,round(float(same(p)[s].mean()),3),round(float(same(c)[s].mean()),3)))
        p,c=c,F(c,add)^p
    return out
for add in(1,0):
    for L in (12,20,28):
        r=sea(L,48,40,add,'box'); print('additive' if add else 'rounded','quiet box L=%d in random sea: tick, known share older/newer slot in the box:'%L,r)
print('rounded, one parity world random, other quiet:',sea(20,32,12,0,'oneworld'))
# bounded noise in a quiet known world
for add in(1,0):
    N=48;p=np.zeros((N,)*3,np.uint64);c=p.copy();s=(slice(22,26),)*3;p[s]=rnd((4,)*3);c[s]=rnd((4,)*3);o=[]
    for t in range(41):
        if t%8==0: o.append((t,int((~same(p)).sum()),int((~same(c)).sum())))
        p,c=c,F(c,add)^p
    print('additive' if add else 'rounded','random box 4^3 in quiet known world: tick, unknown older/newer slots:',o)
# weak noise everywhere
for eps in(.01,.03,.06):
    N=48;f=lambda: np.packbits(rng.random((N,N,N,64))<eps,axis=-1).view(np.uint64)[...,0].copy()
    p,c=f(),f();o=[]
    pc=lambda x: round(float(np.unpackbits(x.view(np.uint8)).mean()),3)
    for t in range(41):
        if t%8==0:o.append((t,pc(p),pc(c)))
        p,c=c,F(c,0)^p
    print('rounded, every slot excited with prob %.2f: tick, prob of 1 older/newer:'%eps,o)
