import numpy as np, itertools, random
src=open('e.py').read().split('for n in (1,2,3,4):')[0]; exec(src)
def wt(n,law):  # rows: signed counts by (active in cell 1?, number active in others)
    R=set()
    for s in lagr(n):
        base=[];span={(0,)*(2*n):(0,0)}
        for v in sorted(s):
            if v in span: continue
            b=len(base);base.append(v)
            for u,(m,q) in list(span.items()): span[tuple(a^c for a,c in zip(u,v))]=(m|1<<b,(q+sgn(u,v,n))%2)
        for c in range(2**n):
            co=[0]*(2*n)
            for v,(m,q) in span.items():
                if any(v[j]&v[j+n] for j in range(n)): continue
                w=[a|b for a,b in zip(v[:n],v[n:])]; co[w[0]*n+sum(w[1:])]+=(-1)**(bin(m&c).count('1')+(q if law=='quantum' else 0))
            R.add(tuple(co))
    return np.array(list(R))
def largest(f):
    if f(1.)>-1e-9: return 1.
    lo,hi=0.,1.
    for _ in range(40):
        m=(lo+hi)/2
        lo,hi=(lo,m) if f(m)<-1e-9 else (m,hi)
    return lo
for n in (2,3,4):
    T=wt(n,'quantum')
    print("quantum rule: strongest single cell r beside",n-1,"copies of strength r':",{rr:round(largest(lambda r:(T @ np.array([a*rr**k for a in (1,r) for k in range(n)])).min()),4) for rr in (.5,.55,.6,.65,.7,.7071)})
# noisy blank cells are mixtures of simple ones: value on z only; checked for 1 strong + 2 noisy (n=3) with general labels
# general ordinary-law formula: chance of one answer for n cells (x,p,y)
def F(n,x,p,y): return (((1+y)/2)**n+((1-y)/2)**n-((x+p)/2)**n-((x-p)/2)**n)/2
def direct(n,x,p,y):
    t=0
    for A in itertools.product((0,1),repeat=n):
        if sum(A)%2: continue
        t+=np.prod([y if a else 1 for a in A])-np.prod([p if a else x for a in A])
    return t/2**n
print("formula check, largest difference",max(abs(F(n,*b)-direct(n,*b)) for n in (2,3,4,5,6) for b in np.random.default_rng(1).uniform(-1,1,(50,3))))
rng=np.random.default_rng(2); no=0;cl=0;caught=0;bad=0
for b in rng.uniform(-1,1,(20000,3)):
    q=[1+s*b[0]+t*b[1]+u*s*t*b[2] for u in (1,-1) for s in (1,-1) for t in (1,-1)]
    classical=min(q[:4])>=0 or min(q[4:])>=0
    mn=min(F(n,abs(b[P[0]]),abs(b[P[1]]),b[P[2]]) for P in ((0,1,2),(0,2,1),(1,2,0)) for n in (2,4,8,32,128,512))
    if classical: cl+=1; bad+=mn<-1e-12
    else: no+=1; caught+=mn<0
print("ordinary rule, 20,000 random cells: classical or reflected",cl,"of these with a chance < 0:",bad,"; others",no,"caught by up to 512 copies",caught)
# finite mixture: greatest weight of a part with |b|^2=R among N alike cells, from the yes/no counts of N/2 'all opposite' questions
def bound(N,R):
    m=N//2;a=(R-1)/4;t=np.linspace(0,.25,20001);best=1
    for j in range(1,m+1,2):
        k=m-j; c=(t**j*(1-t)**k).max()/(a**j*(1+a)**k); best=min(best,c/(1+c))
    return best
for R in (1.1,1.5,2.,3.): print("|b|^2 =",R,"greatest weight for N = 2,4,8,16,32,64,128:",[float('%.2g'%bound(N,R)) for N in (2,4,8,16,32,64,128)])
