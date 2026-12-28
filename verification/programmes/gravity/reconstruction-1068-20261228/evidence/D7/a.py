import numpy as np
def expm(X):
    Y=X/1024;R=np.eye(2);t=np.eye(2)
    for j in range(1,14):t=t@Y/j;R=R+t
    for _ in range(10):R=R@R
    return R
def run(lazy,L):
    k=2*np.pi*np.arange(L)/L;c=np.cos(k);K=c[:,None,None]+c[None,:,None]+c[None,None,:]
    s=(1+K/3) if lazy else 2*K/3
    w=np.arccos(np.clip(s/2,-1,1));g=np.where(abs(w)<1e-7,1,w/np.where(np.sin(w)==0,1,np.sin(w)))
    return s,w,g
s,w,g=run(True,24);mx=0
for i in range(0,24,3):
  for j in range(0,24,5):
    for l in range(0,24,7):
        S=s[i,j,l];T=np.array([[S,-1],[1,0]]);X=g[i,j,l]*(T-np.linalg.inv(T))/2
        mx=max(mx,abs(expm(X)-T).max())
print("A2 max|exp X - T|",mx)
G=np.fft.ifftn(g).real;print("A2 tail g along axis",["%.1e"%abs(G[i,0,0]) for i in range(13)])
for L in(24,48):
    s,w,g=run(False,L);h=L//2;print("A1 side",L,"w/sin w next to the corner",g[h,h,h-1])
D=np.zeros((2,2)) # plane (a,b): x'=a+b ch, x=a-b ch ; T -> x''=M x'-x = 2a-2b ch -a + b ch = a - b ch
print("A1 plane map det",np.linalg.det(np.array([[1,0],[0,2*(-1)+1]])))
