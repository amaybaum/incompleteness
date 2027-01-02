import numpy as np,ctypes,subprocess,os
D=os.path.dirname(os.path.abspath(__file__))
if not os.path.exists(D+'/law.so') or os.path.getmtime(D+'/law.so')<os.path.getmtime(D+'/law.cpp'):
    subprocess.check_call(['g++','-O3','-march=native','-shared','-fPIC','-o',D+'/law.so',D+'/law.cpp'])
L=ctypes.CDLL(D+'/law.so'); P_=ctypes.c_void_p; i_=ctypes.c_int; d_=ctypes.c_double
L.run.argtypes=[i_]*5+[P_]*6+[i_]*4+[d_]*3; L.run.restype=ctypes.c_long; L.seed.argtypes=[ctypes.c_uint64]
L.pulse.argtypes=[i_]+[d_]*2+[i_]*4; L.out.argtypes=[P_]
B=np.array([1,2,4,8,16,32],dtype=np.uint8)
class World:
    """arrays m,s,r (bits), g (6 gas bits), p (6 signal places), c (their colours)."""
    def __init__(W,shape,n,rng):
        W.sh=shape;W.rng=rng;W.t=0;W.J=1;W.H=1
        W.m=np.zeros(shape,np.uint8);W.s=np.zeros(shape,np.uint8);W.r=(rng.random(shape)<n).astype(np.uint8)
        W.g=W.bits(n);W.p=np.zeros(shape,np.uint8);W.c=np.zeros(shape,np.uint8)
    def bits(W,n): return sum((W.rng.random(W.sh)<n).astype(np.uint8)*b for b in B).astype(np.uint8)
    def block(W,lo,hi,s):
        k=tuple(slice(a,b) for a,b in zip(lo,hi));W.m[k]=1;W.s[k]=s;return k
    def pulse(W,k,ch,col,dens=1.):
        a=np.zeros(W.sh,bool);a[k]=True;a&=W.rng.random(W.sh)<dens
        W.p[a]|=B[ch]; W.c[a]&=~B[ch]&63
        if col: W.c[a]|=B[ch]
    def wrong(W,w,pu=.5):
        R=W.rng;a=R.random(W.sh)<w
        for v in 'msr': getattr(W,v)[a]=R.integers(0,2,a.sum(),dtype=np.uint8)
        W.g[a]=R.integers(0,64,a.sum(),dtype=np.uint8)
        q=np.zeros(a.sum(),np.uint8);c=q.copy()
        for b in B:
            u=R.random(a.sum())<2/3;q|=u*b;c|=(u&(R.random(a.sum())<pu))*b
        W.p[a]=q;W.c[a]=c
    def run(W,T,inv=0,open_=0,n=.3,ps=0.,pu=.5):
        for v in 'msrgpc': setattr(W,v,np.ascontiguousarray(getattr(W,v),dtype=np.uint8))
        f=L.run(*W.sh,W.t,T,*[getattr(W,v).ctypes.data for v in 'msrgpc'],W.J,W.H,inv,open_,n,ps,pu); W.t+=-T if inv else T; return f
    def q(W): return W.m*(1+W.s)   # 0 vacuum, 1 matter down, 2 matter up
    def energy(W):
        e=0
        for a in range(3):
            e+=int((W.q()!=np.roll(W.q(),-1,a)).sum())
        cnt=np.array([bin(i).count('1') for i in range(64)]);return e+int(W.r.sum())+int(cnt[W.g].sum())+int(cnt[W.p].sum())
    def momentum(W): return [sum(int(((v&B[2*a])>0).sum())-int(((v&B[2*a+1])>0).sum()) for v in(W.g,W.p)) for a in range(3)]
    def colour(W):
        cnt=np.array([bin(i).count('1') for i in range(64)]);return int(cnt[W.c&W.p].sum())+int(W.s.sum())
    def mag(W,k): a=W.m[k]>0;return float(2*W.s[k][a].mean()-1)
    def T(W): d=np.array([bin(i).count('1') for i in range(64)])[W.g].mean()/6;return 1/np.log((1-d)/d)
    def feed(W,T,n,w,pulses=(),pu=.5,count=()):
        """T ticks in an unbounded random world: fresh gas (density n) and signals (wrong share w, up with chance pu) enter through all faces.
        pulses: (direction, filling, share up, window); a share w of the pulse's places is wrong too.  count: (direction, window) to be counted.
        Returns an array out[direction][colour]."""
        for b in range(6): L.pulse(b,0.,0.,0,0,0,0)
        for b,v in count: L.pulse(b,0.,0.,*v)
        for b,d,u,v in pulses: q=d*(1-w)+w*2/3; L.pulse(b,q,(d*u*(1-w)+w/3)/q,*v)
        o=(ctypes.c_long*12)();L.out(o);W.run(T,open_=1,n=n,ps=2*w/3,pu=pu);L.out(o);return np.array(o[:]).reshape(6,2)
