import numpy as np, itertools, sys
from fractions import Fraction as F
# exact enumeration, 1D rule, window [-R,R], observer changes x_{t+1}(+-R).
def h(e):
    e=float(e); return 0. if abs(e)==1 else -sum(p*np.log2(p) for p in((1-e)/2,(1+e)/2))
def run(R,t,eps,ctrl):
    L=R+t+1; n=2*L+1; N=2*n                       # init bits: x_{-1}, x_0 on |i|<=L
    idx=np.arange(1<<N,dtype=np.uint32)
    w=np.ones(1<<N)
    pad=t+1; M=n+2*pad                             # further sites are set to 0 (known, untouched)
    a=np.zeros((M,1<<N),bool); b=np.zeros((M,1<<N),bool)
    for k in range(n):
        for s,arr in((0,a),(1,b)):
            bit=((idx>>(k+s*n))&1).astype(bool); arr[pad+k]=bit
            w*=np.where(bit,(1-eps(k-L))/2,(1+eps(k-L))/2)
    o=pad+L; W=range(o-R,o+R+1)
    tr=[a[i].copy() for i in W]+[b[i].copy() for i in W]; ntr=[len(tr)]
    mem=np.zeros(1<<N,bool)
    for s in range(t):
        c=a.copy(); c[1:]^=b[:-1]; c[:-1]^=b[1:]
        tr+=[c[i].copy() for i in W]
        if ctrl=='absorb':
            c[o+R]=b[o+R+1]; c[o-R]=b[o-R-1]       # needed value is inside information, checked below
        elif ctrl=='feedback':                     # irreversible, nonlinear, one memory bit
            m2=(mem&c[o])|(c[o+R]&~c[o-R]); c[o]^=mem|c[o+R]; c[o+R]^=mem&c[o-R]; mem=m2
        a,b=b,c
    def pack(rows):
        k=np.zeros(1<<N,np.uint64)
        for r in rows:k=(k<<np.uint64(1))|r
        return np.unique(k,return_inverse=True)[1].astype(np.int64)
    # transcript rows may exceed 64 bits only for big R,t: assert
    assert len(tr)<64
    P=pack(tr); A=pack([a[i] for i in W]+[b[i] for i in W]+[mem])
    out=[i for i in range(M) if i not in W]
    out=[i for i in out if a[i].any() or b[i].any()]
    Y=pack([a[i] for i in out]+[b[i] for i in out]) if 2*len(out)<64 else None
    # next inputs into the window: l_t(R+1), r at -R-1 -> bits of x_{t+1}(+-R) given window
    nx=pack([b[o+R+1],b[o-R-1]])
    def H(*ks):
        k=np.zeros(1<<N,np.int64)
        for q in ks:k=np.unique(k*(q.max()+1)+q,return_inverse=True)[1]
        p=np.bincount(k,w); p=p[p>0]; return -(p*np.log2(p)).sum()
    HA,HP=H(A),H(P); HPA=H(P,A)
    r=dict(HP=HP,HPgA=HPA-HA,I_next=HPA+H(A,nx)-HA-H(P,A,nx))
    HAY,HPAY=H(A,Y),H(P,A,Y)
    r['I(P;Y)']=HP+H(Y)-H(P,Y); r['I(P;Y|A)']=HPA+HAY-HA-HPAY; r['H(P|A,Y)']=HPAY-HAY
    return r
c=.8
for al in(0.25,0.5,1.0,None):
    e=(lambda i:0.) if al is None else (lambda i:c*(1+abs(i))**-al)
    for t in(1,2,3) :
        if t==3 and al in(0.25,1.0): continue
        R=1
        for ct in('none','absorb','feedback'):
            if t==3 and ct=='feedback':continue
            r=run(R,t,e,ct); f=''
            if ct=='absorb':
                p=lambda j:h(e(j)*e(j+1))
                f='formula I(P;Y)=%.6f'%(2*(sum(p(R+k-1)for k in range(2,t+1))+sum(p(j)for j in range(R,R+t))-sum(h(e(j))for j in range(R+1,R+t))-sum(h(e(j))for j in range(R+2,R+t+1))))
            print(al,t,ct,{k:round(float(v),6) for k,v in r.items()},f,flush=True)
