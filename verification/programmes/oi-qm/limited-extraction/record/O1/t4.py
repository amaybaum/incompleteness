import numpy as np
from law import *
# whole lattice with several observers: exact fine tangent map (mod 2), ranks. ring L=12, everything returns.
def rk(M):
    M=M.copy()%2; r=0
    for c in range(M.shape[1]):
        q=np.nonzero(M[r:,c])[0]
        if len(q)==0: continue
        q=q[0]+r; M[[r,q]]=M[[q,r]]; o=np.nonzero(M[:,c])[0]; o=o[o!=r]; M[o]^=M[r]; r+=1
        if r==M.shape[0]: break
    return r
L=12; rng=np.random.default_rng(9); n=2*7*L
def go(z,T):
    v=z.reshape(z.shape[0],7,2,L); S={k:[v[:,j,0].copy(),v[:,j,1].copy()] for j,k in enumerate(SL)}
    for _ in range(T): step(S)
    return np.stack([np.stack(S[k],1) for k in SL],1).reshape(z.shape[0],n)
ix=lambda k,c,i:(SL.index(k)*2+c)*L+i
def study(T,mach,ncar,known,trials,equal=False):
    best=0;eqs=0;viol=0;cnt=0;nat=[]
    for _ in range(trials):
        z=rng.integers(0,2,n)
        for i in range(L): z[ix('g',0,i)]=int(i in mach)
        D=(((go(np.vstack([z,z+2*np.eye(n,dtype=int)]),T))-0)); D=((D[1:]-D[0])%4//2).T.astype(np.int8)
        car=list(range(ncar)); W=[ix('C',c,i) for i in car for c in(0,1)]
        X=[ix(k,0,i) for k in SL for i in range(L)]; P=[ix(k,1,i) for k in SL for i in range(L)]
        Un=[] if known else [j for j in P if j not in W]
        def I(A):
            R=[ix(k,c,i) for (k,i) in A for c in(0,1)]
            if not R: return 0
            M=D[R]; return rk(M[:,W+Un])-(rk(M[:,Un]) if Un else 0)
        allc=[(k,i) for k in SL for i in range(L)]
        for tr in range(12):
            q=rng.random(); A=[a for a in allc if (rng.random()<q if tr<9 else a[0] in [['F'],['F','M','g'],['C']][tr-9])]; B=[a for a in allc if a not in A]
            s=I(A)+I(B); cnt+=1; best=max(best,s/ncar); eqs+=s==2*ncar; viol+=s>2*ncar
    return f'steps={T} observers at {mach} carriers={ncar} known_p={known}: splits={cnt}, max (I_A+I_B)/carrier={best:.3f}, equal to 2: {eqs}, above: {viol}'
print(study(9,[0,3],6,False,3)); print(study(40,[0,3,4,8],6,False,3)); print(study(30,list(range(12)),12,False,2)); print('control',study(30,list(range(12)),6,True,2))
