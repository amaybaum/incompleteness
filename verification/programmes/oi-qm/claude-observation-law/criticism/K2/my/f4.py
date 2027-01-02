import numpy as np,time
exec(open('my/f2.py').read().split('# conservation')[0])
rng=np.random.default_rng(5)
# exact check: diagonal sums P(n)=sum_{x+y=n}(a+x + a+y) move rigidly one step
L=12;a=rng.integers(-6,7,(4,L,L));P=lambda a:np.array([sum(a[0][x,(n-x)%L]+a[2][x,(n-x)%L] for x in range(L)) for n in range(L)])
b=a
for _ in range(77):b=step(b)
print('diagonal sums move rigidly',np.array_equal(np.roll(P(a),77),P(b)))
# W7 literal: random devices, all-node pass-through, values v,v'
# loophole: carrier +1 or -1 leaves on its own line, on time, with its value, device ends different
t0=time.process_time();N=2000;G=21;found=0;tot=0;ex=None;sameend=0;lit=0;litd=0
o=7;T=9
while time.process_time()-t0<28 and found<5:
    dev=np.zeros((N,4,G,G),np.int16)
    w=4
    dens=rng.choice([.1,.2,.35]);box=rng.integers(-2,3,(N,4,w,w))*(rng.random((N,4,w,w))<dens)
    dev[:,:,o:o+w,o:o+w]=box
    A=dev.copy();B=dev.copy();sx,sy=o-1,o+int(rng.integers(0,w))
    A[:,0,sx,sy]=1;B[:,0,sx,sy]=-1
    ua=np.ones(N,bool)
    for t in range(T):
        # check literal pass-through at node
        A=step(A);B=step(B)
        ua&=(A[:,0,sx+t+1,sy]==1)&(B[:,0,sx+t+1,sy]==-1)
    ok=(A[:,0,sx+T,sy]==1)&(B[:,0,sx+T,sy]==-1)
    A2=A.copy();B2=B.copy();A2[:,0,sx+T,sy]=0;B2[:,0,sx+T,sy]=0
    diff=(A2!=B2).any((1,2,3))
    lit+=ua.sum();litd+=(ua&diff).sum();tot+=N
    h=np.where(ok&diff)[0];sameend+=(ok&~diff).sum()
    for i in h:
        found+=1
        if ex is None or np.abs(dev[i]).sum()<ex[0]:
            ex=(np.abs(dev[i]).sum(),[(c,x-o,y-o,int(dev[i,c,x,y])) for c,x,y in np.argwhere(dev[i])],sy-o,int((A2[i]!=B2[i]).sum()))
print('devices',tot,'unchanged at every node',lit,'of these device differs',litd,'| restored only at exit & device differs',found,'example',ex)
