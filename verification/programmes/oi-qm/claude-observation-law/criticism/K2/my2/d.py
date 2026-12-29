import sys;sys.path.insert(0,'my2')
from b import *;import numpy as np
orb=orbit(one)
def run(s,n):
    for _ in range(n):s=step(s)
    return s
# (1) the return's 9a loop rebuilt with own code; count distinct trajectories (state when target is at phase 0 and the carrier first reaches x+y>=-12)
tot=con=0;keys={};ok=0;kd=collections.Counter();mv=0
for tp in range(4):
    tar=run(one,tp)
    for off in range(-14,15):
        for ph in range(8):
            for m in(1,-1):
                for D in(26,27):
                    if (D+off)%2:continue
                    sx=(-D+off)//2;sy=-D-sx
                    g=run(({(sx,sy):2*m},{(sx,sy+1):m,(sx+1,sy):m}),ph)
                    # same class as the target: target now-cells on even sites (tp even) / next-cells on even sites (tp odd)
                    par={(k[0]+k[1])%2 for k in g[0]}
                    if par!=({0} if tp%2==0 else {1}):continue
                    tot+=1;s=add(tar,g)
                    j=0;h=g;z=s;ph0=tp
                    while not(ph0%4==0 and max(x+y for w in h for x,y in w)>=-12):h=step(h);z=step(z);ph0+=1
                    key=tuple(tuple(sorted(w.items())) for w in z)
                    if key not in keys:
                        fr=add(run(one,120),run(h,120))
                        if run(z,120)==fr:keys[key]=None
                        else:keys[key]=outcome(z,orb)
                    r=keys[key]
                    if r is None:continue
                    con+=1;ok+=r[1]==1;mv+=r[2][0]!=(0,0) if r[1]==1 else 0
print('9a loop: runs',tot,'contacts',con,'one carrier + single back',ok,'moved',mv,'| distinct contact trajectories',sum(v is not None for v in keys.values()))
# (2) links: W = node map with reflecting tie rule, on gradient data
L=10;rng=np.random.default_rng(4);C=((1,0),(-1,0),(0,1),(0,-1));op=[1,0,3,2];sh=lambda x,c:np.roll(x,c,(0,1))
def lk(u,v):return np.stack([sh(v,c)-u for c in C])
def Wst(u,v):
    S=sum(sh(v,c) for c in C);return v,np.where(S%2==0,S//2-u,u)
def node(a,tie):
    A=a.sum(0);b=np.where(A%2==0,A//2-a[op],a if tie=='pass' else -a[op]);return np.stack([sh(b[i],c) for i,c in enumerate(C)])
u,v=rng.integers(-5,6,(2,L,L));a=lk(u,v);same=True
for t in range(50):
    u,v=Wst(u,v);a=node(a,'reflect');same&=np.array_equal(a,lk(u,v))
print('W = node map with "else a_c -> -a_-c" on link differences:',same)
# gradient condition: a_c(n)+u(n)=v(n-c): exists (u,v) iff alternating sums around closed walks vanish; test by least squares
rows=[];idx=lambda i,j:(i%L)*L+j%L
for c in C:
    for i in range(L):
        for j in range(L):
            r=np.zeros(2*L*L);r[idx(i,j)]-=1;r[L*L+idx(i-c[0],j-c[1])]+=1;rows.append(r)
M=np.array(rows);Q,_=np.linalg.qr(np.c_[M,]) if False else (None,None)
U,s,_=np.linalg.svd(M,full_matrices=False);U=U[:,s>1e-9]
res=lambda a:float(np.abs(a.ravel()-U@(U.T @ a.ravel())).max())
u,v=rng.integers(-5,6,(2,L,L));a=lk(u,v);print('gradient defect: start %.1e, after 1 tick reflect %.1e, pass(node rule) %.2f'%(res(a),res(node(a,'reflect')),res(node(a,'pass'))),'| dimension of link space',4*L*L,'gradient part',U.shape[1])
a=rng.integers(-4,5,(4,L,L));P=lambda a:np.array([sum(a[0][x,(n-x)%L]+a[2][x,(n-x)%L] for x in range(L)) for n in range(L)]);ln=lambda a:(a[0]-a[1]).sum(0)
for tie in('pass','reflect'):
    b=node(a,tie);print(tie,'planes rigid',np.array_equal(np.roll(P(a),1),P(b)),'line sums kept',np.array_equal(ln(a),ln(b)),'sum kept',a.sum()==b.sum(),'squares kept',(a**2).sum()==(b**2).sum())
u,v=rng.integers(-5,6,(2,L,L));print('line sums of W data all zero',not ln(lk(u,v)).any())
# (3) the W carrier's links under the node rule
g=f(G[(8,8,(2,2))][0]);u=np.zeros((40,40),int);v=u.copy()
for (x,y),k in g[0].items():u[x+20,y+20]=k
for (x,y),k in g[1].items():v[x+20,y+20]=k
a=lk(u,v)
print('carrier links: number',int((a!=0).sum()),'sum sq',int((a**2).sum()),end=' ')
for t in range(16):a=node(a,'pass')
X=np.argwhere(a);print('node rule after 16 ticks extent',np.ptp(X[:,1]),np.ptp(X[:,2]))
# (4) other projectile E=11 on single
s0=({(0,0):-1,(0,2):-1,(1,1):-1},{(0,1):-2,(1,0):-1,(2,1):1});print('E11',E(s0),'mover',norm(run(s0,9))[1]==norm(s0)[1],norm(run(s0,9))[0])
