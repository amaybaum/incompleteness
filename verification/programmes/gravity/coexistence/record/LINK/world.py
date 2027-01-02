import numpy as np, sys
Lx,Lz=23,121; c=Lx//2; z0=Lz//2; T0=12
x,y,z=np.meshgrid(np.arange(Lx)-c,np.arange(Lx)-c,np.arange(Lz)-z0,indexing='ij')
bg=lambda t:((t//2+x+y)%2).astype(np.int8)
def step(a,b,t):
    p=np.pad(b,1); S=p[2:,1:-1,1:-1]+p[:-2,1:-1,1:-1]+p[1:-1,2:,1:-1]+p[1:-1,:-2,1:-1]+p[1:-1,1:-1,2:]+p[1:-1,1:-1,:-2]
    n=((S+1)//3-a)%2; m=np.zeros_like(n,bool); m[1:-1,1:-1,1:-1]=1
    return np.where(m,n,bg(t))
def world(sig,T):
    a,b=bg(0),bg(1)
    for X,Y,d,h,t in sig: a[X+c,Y+c,z0+h-d*t]^=1; b[X+c,Y+c,z0+h-d*(t-1)]^=1
    for t in range(2,T+1): a,b=b,step(a,b,t)
    def heads():
        A,B=a!=bg(T-1),b!=bg(T); return sorted((int(X-c),int(Y-c),'R' if A[X,Y,Z-1] else 'L' if A[X,Y,Z+1] else '?',int(Z-z0)) for X,Y,Z in np.argwhere(B))
    return heads()
if __name__=='__main__':
    s1=[(1,0,1,0,T0),(-1,0,1,0,T0),(0,1,-1,0,T0),(0,-1,-1,0,T0)]
    print('one vote',world(s1,30))
    for d in range(2,13):
        T2=T0+2+d; s2=[(0,-3,1,d,T2),(1,-2,-1,d,T2),(-1,-2,-1,d,T2)]
        h=world(s1+s2,T2+9); print(d,len(h),[v for v in h if v[1]<=-1])
