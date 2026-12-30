import numpy as np
def order(q,L,D,c=1,cap=60000):   # exact period of the whole linear law: both single-site starts must return
    d=np.zeros((L,)*D,int); d[(0,)*D]=1; z=0*d; P=[(z,d),(d,z)]; Q=list(P)
    for t in range(1,cap):
        Q=[(b,(sum(np.roll(b,1,k)+np.roll(b,-1,k) for k in range(D))*c-a)%q) for a,b in Q]
        if all((x==u).all() and (y==v).all() for (x,y),(u,v) in zip(Q,P)): return t
for q,L,D,c in((2,5,3,1),(3,4,3,1),(5,4,2,2),(3,10,2,1),(2,11,2,1)):
    m=next(m for m in range(1,99) if (q**m-1)%L==0); b=q*(q**(2*m)-1); p=order(q,L,D,c); print('q,L,D,factor',(q,L,D,c),'m',m,'exact period',p,'bound',b,'divides',p is not None and b%p==0,'| CONTROL bound without the first q:',p is not None and (q**(2*m)-1)%p==0)
for q,L,D in((2,4,3),(2,8,2),(2,6,3),(3,9,2),(3,6,2)): print('q divides L:',(q,L,D),'exact period',order(q,L,D))
s=2**-.5; A=np.eye(4); A[2:,2:]=np.array([[1,1],[1,-1]])*s; X=np.eye(4)[[0,2,1,3]]; M=(X @ A @ X) @ A
print('trace',np.trace(M),'3/2+root2',1.5+2**.5)
v=np.eye(4)[1]; o=[]
for k in range(6): o.append(round(float(v[1]**2),3)); v=M @ v
print('chance of the start digits 0,1',o)
