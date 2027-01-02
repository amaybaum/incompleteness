import numpy as np, math
rg=np.random.default_rng(4); n=20000
def gate(xa,pa,xb,pb): return (xa+xb)%3,pa,xb,(pb-pa)%3          # KICK gate a,b with alpha=1, beta=0
for name,P in(('p uniform (control)',(1/3,1/3,1/3)),('p=0 .40/.30/.30',(.4,.3,.3)),('p=0 .50/.25/.25',(.5,.25,.25)),('p=0 .80/.10/.10',(.8,.1,.1))):
    o=[]
    for m in(1,2,5,20,80,300):
        x=np.zeros((n,m),int); p=rg.choice(3,(n,m),p=P); xr,pr=rg.integers(0,3,(2,n)); xt,pt=xr.copy(),pr.copy()
        X,Q=x[:,0],p[:,0]; F=[]
        for i in range(1,m): X,Q,xi,pi=gate(X,Q,x[:,i],p[:,i]); F.append(pi)      # cell i turned and shown: p_i-p_1 is a fact
        L=np.log(np.array(P)); sc=np.stack([np.full(n,L[c])+sum(L[(f+c)%3] for f in F) for c in range(3)],1); g=sc.argmax(1)   # guess of p_1 from facts
        X,Q,xr,pr=gate(X,Q,xr,pr); a=X; b=(pr+g)%3                               # show probe x; turn and show record; add guess
        o.append((m,round(float(((a==xt)&(b==pt)).mean()),3)))
    print(name,'cells used -> both record digits right',o)
# Y2
Q=256;qb=2;R=4
for T in(5,20,40):
    res={'write back at random':[], 'always erase':[]}
    for nm in res:
        c2=c3=0;reps=300
        for _ in range(reps):
            s=np.arange(Q);mm=np.zeros(Q,int)
            for t in range(T):
                s=rg.permutation(Q)[s]; w=s%qb;g=rg.integers(0,qb*R,qb*R)
                if nm=='always erase': s=s-w
                else: j=g[w*R+mm]; s=s-w+j//R; mm=j%R
            c=np.bincount(s,minlength=Q); c2+=(c*(c-1)/2).sum(); c3+=(c*(c-1)*(c-2)/6).sum()
        res[nm]=(round(c2/reps,1),round(c3/reps,1))
    b=lambda k: math.comb(Q,k)*k**(k-2)*(T*qb/(Q-k))**(k-1)
    print('T',T,res,'bound pairs, triples',round(b(2),1),round(b(3),1))
