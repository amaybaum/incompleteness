import numpy as np
X=42; N=2048
k=2*np.pi*np.arange(N)/N; cx=np.cos(np.outer(np.arange(X+1),k))/N
lt,w=np.polynomial.legendre.leggauss(400); a,b=np.log(1e-4),np.log(2e4)
s=(b-a)/2*lt+(a+b)/2; t=np.exp(s); w=w*(b-a)/2*t
P=np.exp(-2*np.outer(t,1-np.cos(k)))@cx.T            # P[t,x] one-dimensional heat kernel
G=np.einsum('t,ti,tj,tk->ijk',w,P,P,P,optimize=True)+2*(4*np.pi)**-1.5*t.max()**-.5*0+2*(4*np.pi)**-1.5*2e4**-.5
G[0,0,0]+=1e-4
print('G0',G[0,0,0],'Watson 0.252731; r*4pi*G(40,0,0)*r',4*np.pi*40*G[40,0,0])
def pts(f,R):
    r=np.arange(-R-1,R+2); x,y,z=np.meshgrid(r,r,r,indexing='ij'); B=f(x,y,z)
    I=B.copy()
    links=0
    for ax in range(3):
        links+=int((np.diff(B.astype(np.int8),axis=ax)!=0).sum())
        I&=np.roll(B,1,ax)&np.roll(B,-1,ax)
    S=B&~I
    return np.stack([x[S],y[S],z[S]],1),links
def cap(p):
    d=abs(p[:,None,:]-p[None,:,:]); return np.linalg.solve(G[d[...,0],d[...,1],d[...,2]],np.ones(len(p))).sum()
p,l=pts(lambda x,y,z:x*x+y*y+z*z<=81,9); print('sphere 9: C/(4 pi a)',cap(p)/(4*np.pi*9),'links/(6 pi a^2)',l/(6*np.pi*81))
for a_ in (6,9,13,18):
    p1,l1=pts(lambda x,y,z:x*x+y*y+4*z*z<=a_*a_,a_); p2,l2=pts(lambda x,y,z:x*x+y*y+z*z+(x+y+z)**2<=a_*a_,a_)
    c1,c2=cap(p1),cap(p2); print(a_,len(p1),len(p2),'C/4pia',c1/(4*np.pi*a_),c2/(4*np.pi*a_),'cap ratio-1 %.4f x a %.3f'%(c1/c2-1,a_*(c1/c2-1)),'link ratio %.4f'%(l1/l2))
