"""Two bodies, questions in one frame only: singles, XX, YY, ZZ. Plans of 3 contacts from 9 axis pairs; plans of 4 from X+X+."""
from poles import *
h=int(sys.argv[1]); M=300
Q=[((i,AX[k]),) for i in(0,1) for k in range(3)]+[((0,AX[a]),(1,AX[a])) for a in range(3)]
pr={(j,s):(np.eye(4)+s*op(Q[j],2,h))/2 for j in range(9) for s in(-1,1)}
def go(a,b,plan,M):
    S=fresh(M,[AX[a],AX[b]]); rho=(np.eye(4)+op(((0,AX[a]),),2,h)) @ (np.eye(4)+op(((1,AX[b]),),2,h))/4; code=np.zeros(M,int)
    for j in plan: code=2*code+(contact(S,Q[j],h)>0)
    f=np.bincount(code,minlength=2**len(plan)); p=[]
    for w in itertools.product((-1,1),repeat=len(plan)):
        K=rho
        for s,j in zip(w,plan): K=pr[j,s] @ K @ pr[j,s]
        p.append(K.trace().real)
    p=np.array(p); ok=p>1e-9; n=ok.sum(); z=(M and (f[ok]-M*p[ok])**2/(M*p[ok])).sum()
    return int(f[~ok].sum()),z,n-1
for name,plans in (('all plans of 3 contacts that start with Z1 or ZZ, 9 preparations',[(a,b,(c,)+p,300) for a in range(3) for b in range(3) for c in(2,8) for p in itertools.product(range(9),repeat=2)]),):
    r=[go(*p) for p in plans]; c=sum(x[1] for x in r); df=sum(x[2] for x in r)
    print('h=%+d, %s: %d plans, forbidden records %d; chi-square %.0f for %d degrees of freedom (spread %.0f)'%(h,name,len(r),sum(x[0] for x in r),c,df,(2*df)**.5))
nm='XYZ'; N=[nm[k]+'1' for k in range(3)]+[nm[k]+'2' for k in range(3)]+[nm[a]+nm[a] for a in range(3)]
bad=[' '.join(N[j] for j in p) for p in ((8,)+p for p in itertools.product(range(9),repeat=3)) if go(0,0,p,150)[0]]
print('h=%+d, X+X+, plans of 4 contacts that start with ZZ: %d of 729 give forbidden records:'%(h,len(bad)),bad)
