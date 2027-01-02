import numpy as np,itertools
from d import st,ring,coll,stream
rng=np.random.default_rng(11)
def has(a,r): m=r!=0; return bool(np.all(a[m]==r[m]))
# R4
for d in(2,3):
    L=36;p=(18,)*d;T=16
    for m in(1,2,3):
        r=ring(d,L,m,p);x=r.copy()
        for t in range(T): x=st(x,d)
        ref=x; tab={}
        for b in(0,1,-1,2,-2,3,-3,6):
            for ax in range(d):
              for sgn in(0,1):
                for off in itertools.product((0,1),repeat=d-1):
                  if d==3 and ax<2 and off[-1]!=0: continue      # line misses the plane of the ring
                  for par in(0,1):
                    a=r.copy();pr=np.zeros_like(r);i=[0]*d;o=[q for q in range(d) if q!=ax]
                    for q,v in zip(o,off): i[q]=p[q]+v
                    if d==3 and ax==2: pass
                    i[ax]=p[ax]+(-6-par if sgn==0 else 6+par); pr[(2*ax+sgn,)+tuple(i)]=b; a+=pr
                    for t in range(T): a=st(a,d);pr=st(pr,d)
                    dead=not has(a,ref); nz=pr!=0
                    free=bool(np.all(a[nz]==pr[nz]))      # the probe's own free image is present unchanged
                    add=bool(np.all(a==ref+pr))
                    key=(abs(b)); tab.setdefault(key,[]).append((dead,free,add,par,ax))
        for b,v in tab.items():
            hit=[z for z in v if z[0]]
            print('R4 d',d,'ring',m,'|b|',b,'cases',len(v),'ring gone',len(hit),'gone & probe unchanged',sum(z[1] for z in hit),'pure superposition',sum(z[2] for z in v))
# R5
for d,L,sp in((2,512,16),(3,96,12)):
    n=.01;u=rng.random((2*d,)+(L,)*d);a=np.where(u<n/2,1,np.where(u<n,-1,0))
    pts=list(itertools.product(range(4,L,sp),repeat=d)); R=np.zeros_like(a)
    for q in pts: 
        # local ring written directly
        for (port,dx,dy,v) in((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1)): R[(port,q[0]+dx,q[1]+dy)+q[2:]]=v
    a=np.where(R!=0,R,a); ports=((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1)); P=np.array(pts); alive=np.ones(len(P),bool);H=[]
    for t in range(0,40):
        if t%2==0:
            ok=alive.copy()
            for port,dx,dy,v in ports: ok&=a[(port,P[:,0]+dx,P[:,1]+dy)+tuple(P[:,j] for j in range(2,d))]==v
            alive=ok;H.append(alive.sum())
        a=st(a,d)
    H=np.array(H);k=len(H)//2;print('R5 d',d,'rings',len(P),'rate/n %.2f'%(np.log(H[0]/H[k])/(2*k)/n),'predicted',4*(d-1),'survivors',H[::4].tolist())
