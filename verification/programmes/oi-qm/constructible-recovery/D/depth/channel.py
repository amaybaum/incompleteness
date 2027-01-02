"""Exact rational finite controls, including nontrivial zero and failure probabilities."""
from fractions import Fraction as F
from math import comb, ceil, log2
from itertools import product,combinations


def test(rows,den):
    d=len(rows)
    b=len(rows[0])
    assert all(len(x)==b and sum(x)==den and min(x)>=0 for x in rows)
    peaks=[max(x[j] for x in rows) for j in range(b)]
    J=sum(peaks)
    B=F(J,den)
    q=[F(m,J) for m in peaks]
    # Greedy deterministic fallback book. Each added word covers at
    # least a 1/(2B) fraction of the still-uncovered rows by averaging.
    active=set(range(d))
    fallback={}
    book=[]
    while active:
        groups=[{i for i in active if 2*b*rows[i][j]>=den} for j in range(b)]
        j=max(range(b),key=lambda z:len(groups[z]))
        assert 2*B*len(groups[j])>=len(active)
        book.append(j)
        for i in groups[j]:
            fallback[i]=j
        active-=groups[j]
    a=1/(2*B)
    delta=F(1)
    M=0
    while 2*b*delta>1:
        delta*=1-a
        M+=1
    assert len(book)<=min(d,b) and M>0
    for i,row in enumerate(rows):
        preimages=[]
        for j,c in enumerate(peaks):
            for h in range(c):
                t=sum(row[:j])+h if h<row[j] else den+sum(peaks[:j])-sum(row[:j])+h-row[j]
                assert (t<den)==(h<row[j])
                preimages.append(t)
        assert sorted(preimages)==list(range(J))
        z=[F(v,den) for v in row]
        y=fallback[i]
        r=[(v-delta*(j==y))/(1-delta) for j,v in enumerate(z)]
        accept=[a*h/p if p else F(0) for h,p in zip(r,q)]
        assert min(accept)>=0 and max(accept)<=1
        successes=[p*s for p,s in zip(q,accept)]
        assert sum(successes)==a
        recovered=[mass*(1-delta)/a+delta*(j==y) for j,mass in enumerate(successes)]
        assert recovered==z
    return len(book),M


def variants():
    n=0
    for b in range(1,4):
        for den in range(1,6):
            rows=[r for r in product(range(den+1),repeat=b) if sum(r)==den]
            for pair in product(rows,repeat=2):
                test(pair,den)
                n+=1
    examples=[[[0,0,1]],[[1,1,0],[0,1,1],[1,0,1]],[[17,0,0,3],[0,17,3,0],[0,3,17,0],[3,0,0,17]]]
    print("ordered two-row tables",n,"additional (fallback,random)",[test(x,sum(x[0])) for x in examples])


def sub():
    cases=0
    for b in range(1,9):
        for r in range(1,b+1):
            X=list(combinations(range(b),r))
            for k in range(1,b+1):
                misses=sum(not set(c).intersection(x) for c in combinations(range(b),k) for x in X)
                assert F(misses,len(X)*comb(b,k))==F(comb(b-k,r),comb(b,r))
                cases+=1
    print("subset controls",cases)


def excess():
    # Enumerate all common masks to verify smoothing for 1..5 frames.
    tests=0
    for n in range(1,6):
        N=4**n
        m=2**n
        for h in range(3):
            def binom_row(k,p):
                return p**k*(1-p)**(n-k)
            law=[]
            for i in range(m):
                k=i.bit_count()
                law.append([binom_row(k,F(3,20)),
                    (binom_row(k,F(1,10))+binom_row(k,F(1,5)))/2,
                    F(3,10*m)+F(7,10)*(i==0)][h])
            assert sum(law)==1 and sum(law[1::2])==F(3,20)
            for K in sorted({1,m,ceil(N*max(law)),N//2,N}):
                cap=F(K,N)
                lost=sum(max(0,p-cap) for p in law)
                assert lost>=0 and cap*N>=1
                # Refill proportionally to slack, including outputs outside the orbit.
                r=[min(p,cap) for p in law]
                other=N-m
                slack=cap*N-sum(r)
                z=[v+(cap-v)*lost/slack if slack else v for v in r]
                outside=cap*lost/slack if slack else F(0)
                assert sum(z)+other*outside==1
                assert max(z+[outside])<=cap
                assert sum(abs(y-p) for y,p in zip(z,law))+other*outside==2*lost
                tests+=1
    print("smoothing tests",tests)
    h=lambda p: -p*log2(p)-(1-p)*log2(1-p)
    print("illustrative rates, six decimals")
    for v in [(2-h(.15),2-h(.15),2+log2(.85)),
              (2-(h(.1)+h(.2))/2,2-h(.1),2+log2(.9))]:
        print(*(format(x,'.6f') for x in v))


if __name__=="__main__":
    variants()
    sub()
    excess()
