# rebuild of the noisy-region world from the coordinator's description. Commands arrive as travelling plane patches (own choice)
import numpy as np, itertools
rg=np.random.default_rng(11); T=8; L=72
W=(12,36,36); CA=(46,16,36); CB=(46,56,36)
def at(c,d): return tuple((a+b)%L for a,b in zip(c,d))
OA,GA,SA=CA,at(CA,(3,0,0)),at(CA,(0,3,0)); OB,GB,SB=CB,at(CB,(3,0,0)),at(CB,(0,3,0))
def six(x):
    r=np.roll(x,1,0)^np.roll(x,-1,0)
    for ax in(1,2): r=r^np.roll(x,1,ax)^np.roll(x,-1,ax)
    return r
def f(x):
    r=six(x); r[OA]^=x[GA]&x[W]; r[OB]^=x[GB]&x[W]; r[OB]^=x[GB]&x[SB]&x[SA]; return r
R=T+1
def patch(x,c,ax,pos):        # plane at offset pos along ax, half width R about c+site
    i=[slice(c[k]-R-3,c[k]+R+4) for k in range(3)]; i[ax]=c[ax]+pos; x[tuple(i)]^=1
def start(a,b):               # plane sits at offset 3 at tick T, moving towards smaller offset: at ticks 0,1 at 3+T, 2+T
    S=[]
    for t in(0,1):
        x=np.zeros((L,)*3,np.uint8)
        for c,s in((CA,a),(CB,b)):
            patch(x,c,0,3+T-t)
            if s: patch(x,c,1,3+T-t)
        S.append(x)
    return S
g=np.indices((L,)*3); ball=sum(np.minimum(abs(g[i]-W[i]),L-abs(g[i]-W[i])) for i in range(3))<=T+1
d=lambda p,q:sum(min(abs(a-b),L-abs(a-b)) for a,b in zip(p,q)); print('distances',d(W,CA),d(W,CB),d(CA,CB),'3T',3*T)
n=ok=0;rev=True
for e in(.99,.9):
  for a,b in itertools.product((0,1),repeat=2):
    for k in range(8):
        o,x=start(a,b); p=(1-e)/2
        o^=((rg.random(o.shape)<p)&ball).astype(np.uint8); x^=((rg.random(o.shape)<p)&ball).astype(np.uint8); s=(o.copy(),x.copy())
        for t in range(1,T): o,x=x,f(x)^o
        assert x[GA]==1 and x[GB]==1 and x[SA]==a and x[SB]==b and x[OA]==0==x[OB]
        lam=x[W]; o,x=x,f(x)^o; n+=1; ok+= (x[OA]==lam) and (x[OA]^x[OB]==a&b)
        if k==0:
            for t in range(T): o,x=f(o)^x,o
            rev&=(o==s[0]).all() and (x==s[1]).all()
print('runs',n,'right',ok,'reversible',rev)
# start digits in W's digit at tick t, and in sums of W's digits of several ticks
K=16;m=2*K+3;c=K+1;st=[1,m,m*m];z=sum(c*q for q in st)
def nb(s):
    r=set()
    for v in s:
        for q in st: r^={v+q}; r^={v-q}
    return r
u=[({z},set()),(set(),{z})]
for t in range(2,K+1): u.append((nb(u[-1][0])^u[-2][0],nb(u[-1][1])^u[-2][1]))
cnt=[len(p)+len(q) for p,q in u]; print('digits in W at ticks 0..16',cnt)
big=[sum(1<<v for v in p)|(sum(1<<v for v in q)<<m**3) for p,q in u]
best={}
for lo in(1,8):
    B=big[lo:lo+9];
    r=sorted((__import__('functools').reduce(lambda a,b:a^b,[B[i] for i in range(9) if z>>i&1]).bit_count(),[lo+i for i in range(9) if z>>i&1]) for z in range(1,512))
    print('smallest sums of W digits, ticks',lo,'to',lo+8,r[:4])
