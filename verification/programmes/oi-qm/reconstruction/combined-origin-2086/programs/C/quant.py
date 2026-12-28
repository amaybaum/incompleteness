"""exact integer check of the 14 q-readings, state vectors on 14 qubits (my own)"""
import numpy as np, itertools
from mach import *
idx={t:i for i,t in enumerate(TAG)}; idx.update({k:4+k for k in range(1,10)}); n=14; I=np.arange(1<<n)
def cn(v,c,t): return v[np.where(I>>c&1,I^(1<<t),I)]
def H(v,t): s=np.where(I>>t&1,-1,1); return s*v+v[I^(1<<t)]
def sw(v,a,b): d=((I>>a)^(I>>b))&1; return v[I^(d<<a)^(d<<b)]
same=True
for h,j in itertools.product((0,1),repeat=2):
    prob=np.zeros(1<<n,dtype=object)*0; prob=np.zeros(1<<n,dtype=np.int64)
    for x,s,o,u in itertools.product((0,1),repeat=4):
        z={'X':x,'S':s,'O':o,6:u,4:j}; v=np.ones(1,dtype=np.int64)
        for i in range(n):
            k=TAG[i] if i<5 else i-4
            a=[1,-1 if h else 1] if k==1 else [1,1] if k==2 else [1-z.get(k,0),z.get(k,0)]
            v=np.concatenate([a[0]*v,a[1]*v])
        g=0
        for k in range(1,10):
            for t in TAG:
                L=WORDS[k].get(t);a,b=idx[k],idx[t]
                if L=='w': v=sw(v,a,b)
                if L=='a': v=cn(v,a,b)
                if L=='b' or(L=='u' and g): v=cn(v,b,a)
                if L=='P': v=H(cn(H(v,b),b,a),b)
                if L=='c':
                    on=np.nonzero(v)[0]>>b&1; assert len(set(on))==1; g^=int(on[0])
        prob+=v*v
    rest,pul=go([(h,j)])[1][-1]; f=[rest[t][0] for t in TAG]+[u['q'] for u in pul]
    m=max(x.bit_length() for x in f); C=np.arange(1<<(m-1),dtype=np.int64)*2+1 if m<=22 else None
    # span of affine set
    pts={sum((x&1)<<i for i,x in enumerate(f))}
    for c in range(1,m):
        d=sum((x>>c&1)<<i for i,x in enumerate(f))
        if d: pts|={y^d for y in pts}
    nz=np.nonzero(prob)[0]; same&= set(nz.tolist())==pts and len(set(prob[nz].tolist()))==1
    print("h,j",h,j,"outcomes",len(nz),"toy",len(pts),"equal",same)
