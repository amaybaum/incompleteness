import numpy as np
from reset import R2,step
# a cube (side L) of a different vacuum (one class flipped) in quiet surroundings
for L in (6,10,16):
    N=L+6; P=np.zeros((1,N,N,N),bool); C=P.copy(); g=np.indices((N,N,N)); inside=((g>=3)&(g<3+L)).all(0); ev=(g.sum(0)%2==0)
    C[0]=inside&ev; tgt=C[0].copy(); mid=((g>=N//2-2)&(g<N//2+2)).all(0)&ev; out=[]
    for t in range(1,1201):
        P,C=step(P,C)
        if t%2==0 and t in (2,4,8,16,32,64,128,256,512,1200):   # C holds the same class at even t
            out.append((t,round(float((C[0]&inside&ev).sum()/tgt.sum()),2),round(float(C[0][mid].mean()),2)))
    assert not (C[0]|P[0])[~inside].any()
    print('cube',L,'(tick, share still flipped, share in the 4^3 centre):',out)
