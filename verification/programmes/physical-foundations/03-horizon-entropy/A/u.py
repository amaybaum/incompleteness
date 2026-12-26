import math, itertools
import numpy as np
# (1) chains: N chains of length L, cells A or B1..Bg, A at both ends outside, energy = number of A|B walls /2
def chain(L,g):
    # number of configs with j B-intervals: weight g^#B
    from collections import defaultdict
    st={(0,0):1}
    for i in range(L):
        n=defaultdict(int)
        for (a,j),w in st.items():
            n[(0,j)]+=w; n[(1,j+(a==0))]+=w*g
        st=n
    r=defaultdict(int)
    for (a,j),w in st.items(): r[j]+=w
    return [r[j] for j in range(max(r)+1)]
def mul(p,q,m):
    r=[0]*(m+1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            if i+j<=m: r[i+j]+=a*b
    return r
for L in (8,16,32):
    c=chain(L,2); assert sum(c)==3**L
    p=[1]
    for _ in range(L): p=mul(p,c,L+2)     # N = L chains: a sheet with L*L cells
    s=[math.log(x) for x in p]
    print("chains L=N=",L,"step slope at E=1, L/2, L-1, L+1:",[round(s[k+1]-s[k],2) for k in (0,L//2-1,L-2,L)],"L ln2=",round(L*math.log(2),2),"concave:",all(p[k]**2>=p[k-1]*p[k+1] for k in range(1,len(p)-1)))
# (2) whole-number flux |h|<=1 with loops, contents 0/1, free sides: is the slope log?
def flux(L,Emax,contents=(0,1)):
    P=3**L; T=np.zeros((P,3,Emax+1))
    for v in range(P): T[v,:,0]=1.0    # top links free, left link free
    dig=[(np.arange(P)//3**c)%3-1 for c in range(L)]
    for r in range(L):
        for c in range(L):
            N=np.zeros_like(T); d=dig[c]
            for lf in (-1,0,1):
                for m in contents:
                    for rt in (-1,0,1):
                        # outflow = rt - lf + down - up = m
                        dn=m-rt+lf+d; ok=np.nonzero(np.abs(dn)<=1)[0]
                        tgt=ok+(dn[ok]-d[ok])*3**c
                        src=T[ok,lf+1]
                        a=np.zeros_like(src); a[:,m:]=src[:,:Emax+1-m]
                        np.add.at(N[:,rt+1],tgt,a)
            if c==L-1:
                S=N.sum(axis=1); N=np.repeat(S[:,None,:],3,axis=1)*(1.0) # new free left link
            T=N
    return T[:,0,:].sum(axis=0)
def brute2():
    L=2; cnt={}
    for h in itertools.product((-1,0,1),repeat=6):
        for v in itertools.product((-1,0,1),repeat=6):
            e=0;ok=True
            for r in range(2):
                for c in range(2):
                    m=h[3*r+c+1]-h[3*r+c]+v[2*(r+1)+c]-v[2*r+c]
                    if m not in (0,1): ok=False;break
                    e+=m
                if not ok:break
            if ok: cnt[e]=cnt.get(e,0)+1
    return cnt
f=flux(2,4); b=brute2(); print("control flux L=2",[int(x) for x in f],b); assert all(int(f[e])==b.get(e,0) for e in range(5))
for L in (2,3,4,5,6,7):
    f=flux(L,min(L*L,8)); s=np.log(f); C=[math.log(math.comb(L*L,e)) for e in range(len(f))]
    print("flux L",L,"zero-energy entropy",round(s[0],2),"steps",[round(x,2) for x in np.diff(s)],"contents only",[round(C[i+1]-C[i],2) for i in range(len(C)-1)])
