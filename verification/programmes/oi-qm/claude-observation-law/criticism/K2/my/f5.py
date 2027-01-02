import numpy as np,time,itertools
exec(open('my/f2.py').read().split('# conservation')[0])
rng=np.random.default_rng(7)
G=44;o=20;N=1500;best={};t0=time.process_time();tot=0
while time.process_time()-t0<24:
    nn=int(rng.integers(1,5));w=3;dev=np.zeros((N,4,G,G),np.int8)
    for j in range(nn):
        dev[np.arange(N),rng.integers(0,4,N),o+rng.integers(0,w,N),o+rng.integers(0,w,N)]=rng.choice([-2,-1,1,2],N)
    A=dev.copy();B=dev.copy();y=o+1;sx=o-1;A[:,0,sx,y]=1;B[:,0,sx,y]=-1
    for t in range(6):A=step(A);B=step(B)
    ok=(A[:,0,sx+6,y]==1)&(B[:,0,sx+6,y]==-1);idx=np.where(ok)[0];tot+=N
    A=A[idx];B=B[idx]
    good=np.ones(len(idx),bool)
    for t in range(6,18):
        A=step(A);B=step(B);good&=(A[:,0,sx+t+1,y]==1)&(B[:,0,sx+t+1,y]==-1)
    A[:,0,sx+18,y]=0;B[:,0,sx+18,y]=0
    d=(A!=B).any((1,2,3))&good
    for i in np.where(d)[0]:
        dv=dev[idx[i]];E=int((dv.astype(int)**2).sum())
        best.setdefault(E,[0,None]);best[E][0]+=1
        if best[E][1] is None:
            f=lambda Z:[('+x -x +y -y'.split()[c],int(x-o),int(yy-o),int(Z[c,x,yy])) for c,x,yy in np.argwhere(Z)]
            best[E][1]=(f(dv),f(A[i]),f(B[i]))
print('devices',tot);
for E in sorted(best)[:3]:print('device energy',E,'count',best[E][0],'device/after +1/after -1 (t=18, cell coords rel. box)',*best[E][1],sep='\n  ')
