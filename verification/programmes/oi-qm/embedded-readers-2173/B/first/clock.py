"""Isolated comparison clock and score accounting for phase errors."""
from audit import tests, launch, val, M, word, dec
from launch import one
from field import guard, step
import numpy as np

if __name__=='__main__':
    a=b=np.full((4,4,128),3,dtype=np.int16)
    for u in range(2,53):
        a,b=b,step(a,b)
        if u==2:
            for _,i,j,w,v,_ in one(0,0):
                b[i,j,w]+=v
        guard(b)
        if b[0,0,14]!=3:
            print('clock',u,b[0,0,14])
    for t,r,d in tests:
        for de in (-1,0,1):
            h=launch('K',49,extra=one(r,d,T=5+de))
            for dc in (-1,0,1):
                v=val(h[48+dc],M)
                pred=[int((s in dec[t])==(t!=29)) for s in v]
                score=0
                for i in range(4):
                    bit={29:i%2,33:(i%2)^(i//2),41:i//2}[t]
                    score+=17*(pred[i]==bit)+3*(pred[i^3]==bit)
                print(t,de,dc,word(v),word(pred),score,'/80')
