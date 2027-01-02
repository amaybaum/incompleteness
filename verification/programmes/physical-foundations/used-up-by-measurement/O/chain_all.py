"""The two-device chain of chain.py, 64 histories per machine word. Exhaustive for two cycles, random for many."""
import numpy as np, itertools, sys
from chain import starts, expected
U=np.uint64
def run(cycs,T,H=60,tail=False):
    K=len(cycs); W=(K+63)//64; L=2*T+H+20; z0=T+5
    l=[np.zeros((2,L,W),U) for _ in range(3)]
    for k,cyc in enumerate(cycs):
        w,bit=k//64,U(1)<<U(k%64); ta,tb,tm=starts(cyc)
        for t in ta:
            if t<z0-2: l[0][0,z0-t,w]|=bit; l[0][1,z0-t+1,w]|=bit
        for t in tb:
            if z0+t<L-2: l[1][0,z0+t,w]|=bit; l[1][1,z0+t-1,w]|=bit
        for t in tm:
            if z0+H+t<L-2: l[2][0,z0+H+t,w]|=bit; l[2][1,z0+H+t-1,w]|=bit
    f=[np.zeros(W,U)]*2; g=[np.zeros(W,U)]*2; RF=[];RG=[]
    def adv(a,pts):
        p,u=a; q=p.copy(); q[1:-1]^=u[:-2]|u[2:]
        for z,w in pts: q[z]=p[z]^((~w&(u[z-1]|u[z+1]))|(w&u[z-1]&u[z+1]))
        return np.stack([u,q])
    for n in range(T-1):
        a,b,m=l; e=(n+1)%2==0
        nf=f[0]^(a[1][z0]&b[1][z0]) if e else f[0]; ng=g[0]^(a[1][z0+H]&m[1][z0+H]) if e else g[0]
        for w,x,y,h in ((f,a,b,0),(g,a,m,H)):
            for d in (1,-1): assert not (w[1]&~(x[1][z0+h+d]|y[1][z0+h+d])).any()
        l=[adv(a,((z0,f[1]),(z0+H,g[1]))),adv(b,((z0,f[1]),)),adv(m,((z0+H,g[1]),))]
        f=[f[1],nf]; g=[g[1],ng]; RF.append(nf); RG.append(ng)
    R=[np.array(RF),np.array(RG)]
    bad=0
    for k,cyc in enumerate(cycs):
        w,s=k//64,U(k%64); ex=expected(cyc)
        for r,e in zip(R,ex):
            got=list(np.nonzero((r[:,w]>>s)&U(1))[0]+2)
            if got!=[t for t in e if t<=T]: bad+=1; break
    return bad
if __name__=='__main__':
    one=[(c,a,b,F) for c,a,b in itertools.product((0,1),repeat=3) for F in itertools.product((0,1),repeat=4)]
    print('one cycle, all',len(one),': bad',run([[x] for x in one],330))
    two=list(itertools.product(one,repeat=2)); bad=0
    for i in range(0,len(two),8192): bad+=run(two[i:i+8192],570)
    print('two cycles, all',len(two),': bad',bad)
    rng=np.random.default_rng(7)
    c=[[one[i] for i in rng.integers(0,128,40)] for _ in range(64)]
    print('40 cycles, 64 random histories: bad',run(c,20+244*40+60))
