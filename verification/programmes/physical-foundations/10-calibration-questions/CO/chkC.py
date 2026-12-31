import numpy as np
# sites within distance r of a surface, unit spacing. flat patches at offsets, and spheres
r=0.7
for n in [(0,0,1),(0,1,1),(1,1,1),(1,2,2),(np.sqrt(2),1,np.pi)]:
    n=np.array(n,float);n/=np.linalg.norm(n)
    L=60;g=np.arange(-L,L+1);X=np.stack(np.meshgrid(g,g,g,indexing='ij'),-1).reshape(-1,3).astype(float)
    X=X[(X**2).sum(1)<=(L-2)**2]; h=X@n; out=[]
    for o in np.linspace(0,1,41)[:-1]:
        k=np.abs(h-o)<=r; out.append(k.sum()/(np.pi*(((L-2)**2)-o*o)))
    print(np.round(n,3),'density/(2r): min %.3f max %.3f mean %.3f'%(min(out)/2/r,max(out)/2/r,np.mean(out)/2/r))
for R in (20,60,140):
    m=R+2;g=np.arange(-m,m+1.);tot=0
    for z in g+.41:
        q=np.sqrt((g[:,None]+.13)**2+(g[None,:]+.29)**2+z*z);tot+=(np.abs(q-R)<=r).sum()
    print('sphere',R,tot/(2*r*4*np.pi*R*R))
