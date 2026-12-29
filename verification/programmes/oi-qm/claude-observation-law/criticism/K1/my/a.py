import numpy as np, itertools, math, random
random.seed(1)
def wd(states,readR,ells): pass
# D1/D2/D3 by enumeration on a ring, T=cell 0; q prime and composite
def run(q,n,G,tmax,pat):
    # pat[i] for supply: 'p','c' known 0 (one value), 'b' both known, 'n' none
    free=[('p',0),('c',0)]
    for i in range(1,n):
        if pat[i-1] in 'cn': free.append(('p',i))
        if pat[i-1] in 'pn': free.append(('c',i))
    N=q**len(free); idx=np.arange(N); P=np.zeros((N,n),int);C=np.zeros((N,n),int)
    for k,(w,i) in enumerate(free): (P if w=='p' else C)[:,i]=(idx//q**k)%q
    p0,c0=P[:,0].copy(),C[:,0].copy()
    out=[]
    for t in range(1,tmax+1):
        s=np.roll(C,1,1)+np.roll(C,-1,1); P,C=C,(G(s)-P)%q
        for r in range(2**n):
            R=[i for i in range(n) if r>>i&1]
            key=np.zeros(N,int)
            for i in R: key=(key*q+P[:,i])*q+C[:,i]
            u,inv=np.unique(key,return_inverse=True); o=set()
            first=np.zeros(len(u),int); first[inv]=idx
            for a in range(q):
                for b in range(q):
                    l=(a*p0+b*c0)%q
                    if (l==l[first[inv]]).all(): o.add((a,b))
            out.append((t,r,o))
    return out
def check(q,n,G,tmax,pats,name):
    bad=0;dup=0;loss=0;tot=0;vals=set()
    for pat in pats:
        o=run(q,n,G,tmax,pat); d={(t,r):x for t,r,x in o}
        for (t,r),x in d.items():
            y=d[(t,2**n-1-r)]; tot+=1
            com={(a,b) for a in range(q) for b in range(q) if all((a*f-b*e)%q==0 for e,f in x)}
            bad+=com!=y; dup+= not y<=com; loss+= not com<=y
            vals.add(round(math.log(len(x)*len(y),q)-2,3))
    print(name,'q',q,'n',n,'cases',tot,'D1 fails',bad,'dup',dup,'loss',loss,'sum-2m',sorted(vals))
for q,n in((2,4),(3,4),(4,4),(6,3),(5,3)):
    check(q,n,lambda s:s,6,[''.join(x) for x in itertools.product('pc',repeat=n-1)],'half')
for pat in ('bbb','bpp','bbn','nnn','npp','bnn'): check(3,4,lambda s:s,6,[pat],pat)
for nm,G in (('floor s/2',lambda s:s//2),('round .7s',lambda s:np.floor(.7*s+.5).astype(int)),('s>=2',lambda s:(s>=2)*1)):
    for q,n in((3,4),(4,4),(2,4)): check(q,n,G,5,['ppp','ccc','pcp'],nm)
