"""Binary polynomial basis. Exact Fourier labels, translated protocol and low degree check."""
from itertools import combinations
from math import comb, log, lgamma, sqrt

def times(a,b,pol):
    high=1<<(pol.bit_length()-1)
    c=0
    while b:
        if b&1: c^=a
        a<<=1
        if a>=high:a^=pol
        b>>=1
    return c
def controls(n,pol,p):
    d=1<<n
    V=range(d)
    def mul(a,b):return times(a,b,pol)
    def row(i):
        x=i
        y=0
        for j in range(p):
            y=(y<<n)^x
            x=mul(x,mul(i,i))
        return y
    for i in range(1,d):assert len({mul(i,j) for j in V})==d
    f=[row(i) for i in V]
    # No length 2..2p even relation, by equality of two syndromes on
    # subsets of size ≤ p of the same parity.
    seen=set()
    for r in range(p+1):
        for T in combinations(V,r):
            label=0
            for i in T:label^=f[i]
            assert (label,r%2) not in seen
            seen.add((label,r%2))
    if p==2:
        # The rows are quadratic Boolean polynomials coordinatewise.
        for i in V:
            G=[1<<a for a in range(n) if i>>a&1]
            label=0
            for a in G:label^=f[a]
            for a,b in combinations(G,2):label^=f[a^b]^f[a]^f[b]
            assert label==f[i]
        if n%2==0:
            w=next(x for x in V if mul(x,x)==(x^1))
            for s in range(1,d):
                outputs=[]
                i=mul(w,s)
                for shift in V:
                    pair=tuple(sorted((i^shift,i^s^shift)))
                    outputs.append(pair)
                    # Message coordinates = linear coefficients of shifted phase
                    # represented as masks on all possible programs.
                    msg=0
                    for j in range(n):
                        if s>>j&1:
                            # Remove the evaluations of the unshifted cubic.
                            # They are also linear on the basis vectors.
                            e=1<<j
                            msg^=f[e^shift]^f[shift]^f[e]^(e<<n)
                    assert msg==f[pair[0]]^f[pair[1]]
                assert len(set(outputs))==d//2
                assert all(outputs.count(x)==2 for x in outputs)
    print('n,p,labels',n,p,len(seen))

def bound(n,p,v=.98,theta=.3,L=.95):
    K=(-log(1-L)-L)/2
    exponent=(p*(log(theta*L)+.5*log(((1<<n)-1)/2))-lgamma(1+p)-K)/log(2)
    return (v-theta)/(1-theta)*exponent-1

if __name__=='__main__':
    for n,pol in [(2,7),(3,11),(4,19),(5,37),(6,67),(7,131),(8,283)]:
        controls(n,pol,2)
        if n<=5:controls(n,pol,4)
    for n,p in [(20,4),(20,16),(32,16),(40,16),(64,32),(128,64)]:
        print('n,p,program,information lower estimate in bits',n,p,n*p,round(bound(n,p),3))
