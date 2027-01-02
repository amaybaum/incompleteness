import numpy as np
C2=((1,0),(-1,0),(0,1),(0,-1));op=[1,0,3,2]
def step(a,tie):
    A=a.sum(-3,keepdims=True);r=a[...,op,:,:];alt={'I':a,'-I':-a,'P':r,'-P':-r}[tie];b=np.where(A%2==0,A//2-r,alt)
    return np.stack([np.roll(b[...,i,:,:],c,(-2,-1)) for i,c in enumerate(C2)],-3)
# frozen curls. a_c(n)= number arriving at n from n-c. Link number of link {n,n-c}: l. alternating sum round the plaquette (n,n+x,n+x+y,n+y), one parity class
def curl(a,q):   # q: class of now-nodes; nodes with (i+j)%2==q receive. corners receiving: n and n+x+y if parity(n)=q, else n+x and n+y
    g=lambda c,dx,dy:np.roll(a[c],(-dx,-dy),(0,1)); I,J=np.indices(a.shape[1:]);e=(I+J)%2==q
    # bottom(n,n+x), right(n+x,n+x+y), top, left ; sign + - + -
    r1=g(1,0,0)-g(2,1,1)+g(0,1,1)-g(3,0,0)      # receivers n and n+x+y
    r2=g(0,1,0)-g(3,1,0)+g(1,0,1)-g(2,0,1)      # receivers n+x and n+y
    return np.where(e,r1,r2)
rng=np.random.default_rng(2);L=12
for tie in('I','-I','P','-P'):
    a=rng.integers(-5,6,(4,L,L));b=a;ok=True;ok2=True;f0=[curl(a,q) for q in(0,1)]
    Q=lambda f:[int((f[0]**2).sum()),int((f[0]*np.roll(f[0],1,0)).sum()),int((f[0]*np.roll(f[1],1,0)).sum()-(f[0]*np.roll(f[1],-1,0)).sum())]
    q0=Q(f0);E=(a**2).sum();same=True
    for t in range(1,41):
        b=step(b,tie);f=[curl(b,(q+t)%2) for q in(0,1)]
        ok&=all(np.array_equal(f[i],(-1)**t*f0[i]) for i in(0,1));same&=Q(f)==q0
    print('tie',tie,'E kept',(b**2).sum()==E,'every plaquette alternating sum kept (sign (-1)^t)',ok,'| quadratic sums F.F, F.F(+x), odd F0.F1(+x)-F0.F1(-x):',q0,'kept 40 ticks',same)
# staggered energy in all
a=rng.integers(-5,6,(4,L,L));I,J=np.indices((L,L));s=lambda a,t:int((((-1)**(I+J+t))*a**2).sum());print('staggered energy N',[s(x,t) for x,t in ((a,0),(step(a,'I'),1),(step(step(a,'I'),'I'),2))])
# all cube-symmetric square-keeping matrices, d=2,3: signs on scalar, vector, rest; integer ones
for d in(2,3):
    n=2*d;S=np.full((n,n),1/n);P=np.kron(np.eye(d),[[0,1],[1,0]]);V=(np.eye(n)-P)/2;R=np.eye(n)-S-V
    print('d',d,'integer:',[(x,y,z) for x in(1,-1) for y in(1,-1) for z in(1,-1) if np.allclose((M:=x*S+y*V+z*R),np.rint(M))])
# G5
def flux(L,B,sig,T,axis=True,n=8,marks=5):
    k=2*np.pi/L;X,Y=np.indices((L,L));c=2**-.5
    if axis:w=B*np.cos(k*X);v=[w/4+c*w/2,w/4-c*w/2,w/4,w/4]
    else:w=B*np.cos(k*(X+Y));v=[w/2,0*w,w/2,0*w]
    a=np.rint(sig*rng.standard_normal((n,4,L,L))+np.stack(v)).astype(np.int32);E=(a.astype(int)**2).sum();o=[]
    f=lambda a:float((a[:,0]**2-a[:,1]**2+(0 if axis else a[:,2]**2-a[:,3]**2)).mean())
    for t in range(T+1):
        if t%(T//marks)==0:o.append(f(a))
        if t<T:a=step(a,'I')
    kk=k*k*(1 if axis else 2)
    print('L',L,'B',B,'sigma',sig,'axis' if axis else 'diagonal','flux/start',np.round(np.array(o)/o[0],3),'exp(-k^2t/4)' if axis else '',np.round(np.exp(-kk*np.arange(marks+1)*(T//marks)/4),3) if axis else '','start',round(o[0],2),'E kept',(a.astype(int)**2).sum()==E,flush=True)
flux(64,12,3,600);flux(32,12,3,150,n=24);flux(64,40,3,600,n=4);flux(64,3,.4,600,n=12);flux(64,12,0,600,n=1);flux(64,12,3,600,False,n=4)
