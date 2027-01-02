# one-kind "stripped partner" law, bits; exact best chance to name all of U; adaptive plans of length L
from fractions import Fraction as F
from itertools import product
import sys
def solve(n,spare,L,refill,decide=False,tab=None):
    # refill: 'unknown' (uniform fresh p, partner lost) | 'clean' ; micro: (U, cells) weights
    N=n+spare; b={}
    for u in product((0,1),repeat=2*n):
        for ps in product((0,1),repeat=spare):
            c=tuple((u[2*i],u[2*i+1]) for i in range(n))+tuple((0,p) for p in ps); b[(u,c)]=1
    def turn(i):
        def f(c): c=list(c);x,p=c[i];c[i]=(p,x);return tuple(c)
        return f
    def shear(i):
        def f(c): c=list(c);x,p=c[i];c[i]=(x,p^x);return tuple(c)
        return f
    def cop(i,j):
        def f(c): c=list(c);a,q=c[i];y,r=c[j];c[i]=(a,q^r);c[j]=(y^a,r);return tuple(c)
        return f
    def dec(i,j): # cell i, partner PRESENT, decides whether cell j turns; reaction on its own p
        def f(c):
            c=list(c);a,q=c[i];y,r=c[j]
            c[i]=(a,q^(y^r)); 
            if a: c[j]=(r,y)
            return tuple(c)
        return f
    gates=[turn(i) for i in range(N)]+[shear(i) for i in range(N)]+[cop(i,j) for i in range(N) for j in range(N) if i!=j]
    if decide: gates+=[dec(i,j) for i in range(N) for j in range(N) if i!=j]
    if tab:
        def tg(i,j):
            def f(c):
                c=list(c);s=tab[c[i][0]|c[i][1]<<1|c[j][0]<<2|c[j][1]<<3];c[i]=(s&1,s>>1&1);c[j]=(s>>2&1,s>>3&1);return tuple(c)
            return f
        def sh(i,a,b):
            def f(c): c=list(c);c[i]=(c[i][0]^a,c[i][1]^b);return tuple(c)
            return f
        gates=[cop(i,j) for i in range(N) for j in range(N) if i!=j]+[tg(i,j) for i in range(N) for j in range(N) if i!=j]+[sh(0,0,1)]+[sh(N-1,1,0)]
    memo={}
    def norm(d):
        from math import gcd
        g=0
        for v in d.values(): g=gcd(g,v)
        return tuple(sorted((k,v//g) for k,v in d.items())),g
    def V(b,l): # returns integer weight-of-success, scaled by 2^l
        d={}
        for (u,c),w in b: d[u]=d.get(u,0)+w
        best=max(d.values())*2**l
        if l==0 or len(d)==1: return best
        k=(b,l)
        if k in memo: return memo[k]
        for f in gates:
            t={}
            for (u,c),w in b: t[(u,f(c))]=t.get((u,f(c)),0)+w
            t,g=norm(t); best=max(best,2*g*V(t,l-1))
        for i in range(N): # strip and refill: x_i seen
            br=({},{})
            for (u,c),w in b:
                for h in (0,1):
                    c2=list(c);c2[i]=(c[i][0],h if refill=='unknown' else 0);t=br[c[i][0]];kk=(u,tuple(c2));t[kk]=t.get(kk,0)+w
            v=0
            for t in br:
                if t: t,g=norm(t); v+=g*V(t,l-1)
            best=max(best,v)
        memo[k]=best; return best
    b0,g=norm(b); T=sum(w for _,w in b0)
    return F(V(b0,L),T*2**L)
P=lambda *a:print(*a,flush=True)
for l in open('g8.txt'):
    t=[int(z) for z in l.split()[1:]]
    P(t,[str(solve(1,1,L,'unknown',tab=t)) for L in range(0,7)],'two spares:',[str(solve(1,2,L,'unknown',tab=t)) for L in (4,)])
