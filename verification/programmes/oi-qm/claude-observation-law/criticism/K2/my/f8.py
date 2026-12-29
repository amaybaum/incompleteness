import numpy as np
exec(open('my/f2.py').read().split('# conservation')[0])
# ring + passing unit: which cases leave the unit unchanged (vacuum), m=1,2,3, all lines, signs, times
L=60;c=30
for m in(1,2,3):
    gone=un=0;cmd={}
    for port,line,ph,u in __import__('itertools').product(range(4),(0,1),(0,1),(1,-1)):
        a=np.zeros((4,L,L),int);a[1,c,c]=-m;a[3,c,c]=m;a[0,c+1,c+1]=-m;a[2,c+1,c+1]=m
        ax=port//2;s=1-2*(port%2);p=[0,0];p[1-ax]=c+line;p[ax]=c-s*(10+ph);a[(port,)+tuple(p)]+=u
        for t in range(24):a=step(a)
        q=list(p);q[ax]+=s*24;v=a[(port,)+tuple(q)]
        g=not(a[1,c,c]==-m and a[3,c,c]==m and a[0,c+1,c+1]==-m and a[2,c+1,c+1]==m);gone+=g;un+=g and v==u
        if port==0 and line==0 and ph==0:cmd[u]=(bool(g),int(v))
    print('ring m',m,'cases 32, ring gone',gone,'of these unit unchanged',int(un),'| command line of k.py (unit value:(gone,unit out))',cmd)
h=lambda x:0 if x in(0,1) else -x*np.log2(x)-(1-x)*np.log2(1-x)
for n in(.001,.01):
  for T in(28,100,500):
    p0=1-np.exp(-4*n*T);p1=1-(1-np.exp(-1.5*n*20))*np.exp(-4*n*T);print('n',n,'read at',T,'bits %.3f'%(h((p0+p1)/2)-(h(p0)+h(p1))/2))
# mean-field damping d=3
C=np.full((6,6),1/3)-np.kron(np.eye(3),[[0,1],[1,0]])
for k in((1,0,0),(1,1,0),(1,1,1)):
    k=np.array(k)/np.linalg.norm(k)*.05;w=np.linalg.eigvals(np.diag(np.exp(-1j*np.stack([k,-k],1).ravel()))@(C/3+np.eye(6)*2/3));print('d3',k.round(3),sorted((round(abs(float(np.angle(z)))/.05,3),round(float(-np.log(abs(z)))/.0025,3)) for z in w if abs(z)>.9))
# cold/dilute sound: fraction divisible & damping at gas .01 per port is ballistic: mean amplitude of a k=2pi/64 ripple
L=64;rng=np.random.default_rng(3);X=np.arange(L)[:,None];r=[]
for n0 in(.02,.3):
    a=np.zeros((60,4,L,L),np.int8);u=rng.random(a.shape);pp=n0/2*(1+.8*np.cos(2*np.pi*X/L));a=np.where(u<pp,1,np.where(u>1-n0/2*(1-.8*np.cos(2*np.pi*X/L)),-1,0)).astype(np.int8);o=[]
    for t in range(200):
        if t%13==0:o.append(round(float((a.sum(1)*np.cos(2*np.pi*X/L)).sum((1,2)).mean()/(L*L*n0*.8*2)),3))
        a=step(a)
    print('gas',n0,'density ripple every 13 ticks (sound half period 45)',o)
