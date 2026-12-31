"""Post-choice sharpness witness. Compare all alignments at transverse offsets 0..3."""
from itertools import product
def axes(d):
    return [tuple(sign*int(i==k) for i in range(d)) for k in range(d) for sign in (1,-1)]
def move(y,e): return tuple(i+j for i,j in zip(y,e))
def force(P,E,mutate=False):
    out={}
    for x in {move(y,v) for y in P for v in E}:
        w=[P.get(move(x,v),0) for v in E]
        if 1 in w:
            out[x]=1 if sum(w)==1 or mutate else 2
    return out
def combine(A,B,sgn=1):
    return {x:c for x in set(A)|set(B) if (c:=(A.get(x,0)+sgn*B.get(x,0))%3)}
def cross(E,v,z):
    return {move(e,z):1 if abs(sum(a*b for a,b in zip(e,v)))==1 else 2 for e in E}
def controls(d):
    E=axes(d)
    O=(0,)*d
    for v in E:
        P=cross(E,v,O)
        X=combine(cross(E,v,v),cross(E,v,tuple(-i for i in v)))
        assert force(P,E)==X and force(P,E,True)!=X
    return len(E)
def scatter(d,b,a):
    E=axes(d)
    v=E[0]
    def free(t):
        L=cross(E,v,(t-4,0)+(0,)*(d-2))
        R=cross(E,v,(4+a-t,b)+(0,)*(d-2))
        return combine(L,R)
    P,Q=free(-1),free(0)
    first=None
    for t in range(1,13):
        P,Q=Q,combine(force(Q,E),P,-1)
        if Q!=free(t) and not first: first=t
    assert first is None or first>=3
    return d,b,a,first,len(P),len(Q),P==free(11) and Q==free(12)
if __name__=='__main__':
    print('control directions d=2..6', [controls(d) for d in range(2,7)])
    for d,b,a in product([2,3],range(4),range(2)):
        print('d transverse_offset time_offset first_change pair_masses free',scatter(d,b,a))
def emission_check(d):
    E=axes(d)
    O=(0,)*d
    H={-1:{},0:{O:1}}
    for t in range(1,25):
        H[t]=combine(force(H[t-1],E),H[t-2],-1)
        if t>=3:
            predicted=H[t-4].copy()
            for v in E:
                G=cross(E,v,tuple((t-1)*i for i in v))
                assert not G.keys()&predicted.keys()
                predicted.update(G)
            assert H[t]==predicted
        for v in E:
            for k in range(t+1):
                y=tuple(k*i for i in v)
                assert H[t].get(y,0)==int((t-k)%2==0)
    return d,len(H[24]),len(H[23])
if __name__=='__main__':
    for d in range(2,5): print('emission d final pair masses',emission_check(d))
