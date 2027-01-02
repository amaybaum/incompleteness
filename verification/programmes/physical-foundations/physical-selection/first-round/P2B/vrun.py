import numpy as np
from rules import *
from vortex import relax,vort
L=32; rng=np.random.default_rng(3)
def life(rule,u,q,A,B,T):
    X=(np.rint(u*q).astype(int)+q//2*0)
    X=X+rng.integers(-A,A+1,X.shape); P=np.rint(u*q).astype(int)+rng.integers(-A,A+1,X.shape)
    x=np.arange(L);k=2*np.pi/16;w=np.arccos((np.cos(k)+2)/3)
    X=X+np.rint(B*np.cos(k*x)).astype(int)[:,None,None]; P=P+np.rint(B*np.cos(k*x+w)).astype(int)[:,None,None]
    X%=q;P%=q; st=STEP[rule]; tr=[]
    for t in range(T+1):
        if t in (0,1,2,5,10,20,50,100,200,500,1000,2000,4000):
            tr.append((t,int(vort(X,q)[0])))
            if tr[-1][1]==0 or tr[-1][1]>2000: break
        X,P=st(X,P,q),X
    return tr
for R in (4,8):
    u=relax(R,L)
    for q in (33,65,129,257,1025,4097):
        print('link R',R,'q',q,'A=1',life('link',u,q,1,0,2000)[-1],end=' | ')
        print('wave q/40',life('link',u,q,1,q/40,2000)[-1])
u=relax(8,L)
for f in (.01,.02,.03,.05,.08): print('q=4097 A/q',f,life('link',u,4097,int(f*4097),0,2000)[-1])
print('sum rule',life('sum',u,4097,1,0,200))
