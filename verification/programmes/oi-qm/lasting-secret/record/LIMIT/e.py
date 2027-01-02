# greatest strength r of n alike independent cells (x = p = r, y = 0) such that no simple joint question has a chance < 0: quantum sign rule and ordinary digits
import numpy as np, itertools
def lagr(n):  # all maximal sets of joint questions, as sets of 2n-bit labels (x bits, p bits)
    g=[]
    def turn(j): return lambda v:tuple(v[k+n] if k==j else v[k-n] if k==j+n else v[k] for k in range(2*n))
    def ph(j): return lambda v:tuple(v[k]^v[j+n] if k==j else v[k] for k in range(2*n))
    def ad(a,b): # x-label of a gets x-label of b, p-label of b gets p-label of a
        return lambda v:tuple(v[a]^v[b] if k==a else v[b+n]^v[a+n] if k==b+n else v[k] for k in range(2*n))
    g=[turn(j) for j in range(n)]+[ph(j) for j in range(n)]+[ad(a,b) for a in range(n) for b in range(n) if a!=b]
    s=frozenset(v+(0,)*n for v in itertools.product((0,1),repeat=n)); D={s};Q=[s]
    while Q:
        s=Q.pop()
        for f in g:
            t=frozenset(map(f,s))
            if t not in D: D.add(t);Q.append(t)
    return D
def sgn(u,v,n): # sign when two joint questions are combined (quantum): product of phases i, y = i x p
    ph=0
    for j in range(n):
        a,b,c,d=u[j],u[j+n],v[j],v[j+n]
        ph+= {(1,0,0,1):1,(0,1,1,1):1,(1,1,1,0):1,(0,1,1,0):-1,(1,1,0,1):-1,(1,0,1,1):-1}.get((a,b,c,d),0)
    return (ph%4)//2
def table(n):
    rows={'quantum':set(),'ordinary':set()}
    for s in lagr(n):
        base=[];span={(0,)*(2*n):(0,0)}
        for v in sorted(s):
            if v in span: continue
            b=len(base);base.append(v)
            for u,(m,q) in list(span.items()): span[tuple(a^c for a,c in zip(u,v))]=(m|1<<b,(q+sgn(u,v,n))%2)
        for law in rows:
            for c in range(2**n):
                co=[0]*(n+1)
                for v,(m,q) in span.items():
                    if any(v[j]&v[j+n] for j in range(n)): continue
                    w=sum(a|b for a,b in zip(v[:n],v[n:])); co[w]+=(-1)**(bin(m&c).count('1')+(q if law=='quantum' else 0))
                rows[law].add(tuple(co))
    return {l:np.array(list(r)) for l,r in rows.items()}
for n in (1,2,3,4):
    for law,T in table(n).items():
        lo,hi=0.,1.
        f=lambda r:(T @ np.array([r**k for k in range(n+1)])).min()
        if f(1.)>-1e-9: lo=1.
        else:
            for _ in range(40):
                m=(lo+hi)/2
                if f(m)<-1e-9: hi=m
                else: lo=m
        print("alike cells",n,law,"greatest r",round(lo,4),"S = 4r =",round(4*lo,4))
