import itertools,sys
from collections import defaultdict
def run(q,ME,MD,f,kap,tie):
    r=lambda g:(g+q//2)%q-q//2
    e=[r(g)**2 for g in range(q)];s=[0 if 2*g==q else r(g) for g in range(q)]
    Om=[(E,D,l) for E in range(1,ME+1) for D in range(-MD,MD+1) for l in range(E**(f-1))]
    res=dict(cells=0,bij=0,Ebad=0,Pbad=0,Pmin=0,inv=0,shift=0,neg=0)
    def T(x):
        F=defaultdict(list)
        for y in range(q):
            h=sum(e[(a-y)%q] for a in x);p=sum(s[(a-y)%q] for a in x)
            k=y if tie=='fixed' else tuple(sorted(r(a-y) for a in x))+(0,)
            for w in Om: F[h+w[0]+kap*w[1]**2,p+w[1]].append((p,k,w[1],w[2],y,w))
        for K in F: F[K].sort()
        M={};nb=0;mn=0
        for (E,P),A in F.items():
            B=F.get((E,-P),[]);a,b=len(A),len(B);mn+=max(0,a-b)
            for i,t in enumerate(A):
                j=i-(a-b+1)//2 if a>=b else i+(b-a+1)//2
                if 0<=j<b: _,_,_,_,y2,w2=B[j]
                else: y2,w2=t[4],t[5]
                w2=(w2[0],-w2[1],w2[2]);M[t[4],t[5]]=(y2,w2)
                h2=sum(e[(c-y2)%q] for c in x);p2=sum(s[(c-y2)%q] for c in x)
                res['Ebad']+=h2+w2[0]+kap*w2[1]**2!=E;nb+=(-p2+w2[1]!=P)
        return M,nb,mn
    for x in itertools.combinations_with_replacement(range(q),4):
        if x[0]!=0 and tie!='fixed' and 0: continue
        M,nb,mn=T(x);res['cells']+=len(M);res['bij']+=len(set(M.values()))!=len(M);res['Pbad']+=nb;res['Pmin']+=mn
        th=lambda a:(a[0],(a[1][0],-a[1][1],a[1][2]))
        res['inv']+=sum(th(M[th(M[a])])!=a for a in M)
        M1,_,_=T(tuple(sorted((a+1)%q for a in x)))
        res['shift']+=sum(M1[(a[0]+1)%q,a[1]]!=((M[a][0]+1)%q,M[a][1]) for a in M)
        M2,_,_=T(tuple(sorted((-a)%q for a in x)))
        res['neg']+=sum(M2[(-a[0])%q,(a[1][0],-a[1][1],a[1][0]**(f-1)-1-a[1][2])]!=((-M[a][0])%q,(M[a][1][0],-M[a][1][1],M[a][1][0]**(f-1)-1-M[a][1][2])) for a in M)
    print(q,ME,MD,f,kap,tie,res,flush=True)
run(6,2,1,2,1,'fixed');run(6,2,1,2,1,'diff');run(8,2,1,2,1,'fixed');run(8,2,1,2,1,'diff')
