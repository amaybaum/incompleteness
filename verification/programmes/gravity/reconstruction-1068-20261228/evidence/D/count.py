import numpy as np, hashlib,sys
def cross(B): return sum(int((np.diff(B.astype(np.int8),axis=a)!=0).sum()) for a in range(3))
def body(R,kind):
    r=np.arange(-R-2,R+3,dtype=np.int64); x=r[:,None,None];y=r[None,:,None];z=r[None,None,:]
    if kind=='c': return x*x+y*y+z*z<=R*R
    if kind=='half': return (2*x-1)**2+(2*y-1)**2+(2*z-1)**2<=4*R*R
    if kind=='gen': return (60*x-15)**2+(60*y-20)**2+(60*z-12)**2<=3600*R*R
    if kind=='s001': return x*x+y*y+4*z*z<=R*R
    if kind=='s111': return x*x+y*y+z*z+(x+y+z)**2<=R*R
def N2(R):
    r=np.arange(-R,R+1,dtype=np.int64); return int((r[:,None]**2+r[None,:]**2<=R*R).sum())
ok=True
for m in [(1,0,0),(1,1,0),(1,1,1)]:
    L=12; r=np.arange(-3*L,3*L+1); g=np.stack(np.meshgrid(r,r,r,indexing='ij'))
    s=sum(m[i]*g[i] for i in range(3)); free=[i for i in range(3) if i!=0]
    win=(g[1]>=0)&(g[1]<L)&(g[2]>=0)&(g[2]<L)   # patch over an L x L window of (y,z); area = L^2 |m|/m1
    n=sum(int((win&(s<=0)&(s+m[a]>0)).sum()) for a in range(3))
    k2=n*n; a2=L**4*sum(c*c for c in m); print('plane',m,'links^2/area^2 =',k2//a2,'rem',k2%a2); ok&=(k2==a2*sum(m)**2//sum(c*c for c in m) and k2==a2*{1:1,2:2,3:3}[sum(m)])
for R in (20,40,80,160):
    c=cross(body(R,'c')); print('centred',R,c,6*N2(R)); ok&=(c==6*N2(R))
if not ok: print('VOID'); sys.exit(1)
print('controls hold')
for k in ('half','gen','s001','s111'):
    print(k,[(R,cross(body(R,k))) for R in (20,40,80,160)])
