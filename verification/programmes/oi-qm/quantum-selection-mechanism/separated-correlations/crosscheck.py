if not __debug__:
    raise RuntimeError("Checks require assertions")

"""Independent LP checks for the analytic floor formulae. No optimization library required."""
from itertools import product,combinations
from fractions import Fraction as Q
from math import sqrt,log2

def family(r):
    # All the 0/1-distance profiles and the four single-centre profiles
    A = set(product([r,1],repeat=4))
    A.update(tuple(r**((i^j).bit_count()) for j in range(4)) for i in range(4))
    return A|{(0,)*4}

def vertices(r):
    # Enumerate vertices by substitution on binding edge and endpoint equations.
    # The edge constraints impose a_j = r*a_i on neighbouring vertices.
    cand = set()
    edges = [(i,j) for i in range(4) for j in (i^1,i^2)]
    caps = [(i,1,4) for i in range(4)]+[(i,0,4) for i in range(4)]
    eq = caps+[(j,r,i) for i,j in edges]
    for c in combinations(eq,4):
        vec = [None]*4+[Q(1)]
        for _ in range(4):
            for j,k,i in c:
                if vec[j] is None and vec[i] is not None:
                    vec[j]=k*vec[i]
                if vec[i] is None and vec[j] is not None and k:
                    vec[i]=vec[j]/k
        if None in vec or any(vec[j]!=k*vec[i] for j,k,i in c): continue
        if any(not 0<=x<=1 for x in vec): continue
        if all(vec[j]>=r*vec[i] for i,j in edges):
            cand.add(tuple(vec[:4]))
    return cand

def closed(q,b,prod):
    if prod:
        L = (1-b)**2
        r = (1-b)/(1+b)
        v = [Q(1,4)-x/L for x in q]
        return max(sum(a*x for a,x in zip(A,v)) for A in family(r))
    L = 1-b
    return max(0,1-sum(min(x/L,(x+3*(1-L))/(4-3*L)) for x in q))

def robust(b,eps):
    H,M,L = (1+b)**2,1-b*b,(1-b)**2
    q = [eps, Q(1,8)+eps,Q(1,8)+eps,Q(11,16)+eps]
    p = (1-9*b)/(16*(1-b)*H) - 4*eps/M**2
    assert closed(q,b,True)==max(0,p)
    if p>=0:
        w = [[0]*4 for _ in range(4)]
        for i in range(3): w[3-i][i]=4*q[i]/L
        for j in range(4): w[j][3]=1-sum(w[j])-(4*p if j==3 else 0)
        assert all(min(row)>=0 and sum(row)<=1 for row in w)
        for i in range(4):
            assert sum(w[j][i]*[H,M,L][(j^i).bit_count()] for j in range(4))==4*q[i]
    L = 1-b
    assert closed(q,b,False)==max(0,1-sum(q)/L)

def h(p):
    return -p*log2(p)-(1-p)*log2(1-p)

if __name__=='__main__':
    for r in [Q(2,7), Q(1,2), Q(4,5), Q(1)]:
        assert vertices(r)<=family(r)
    print('All anchored dual vertices covered at four test ratios.')
    for i in range(17):
        for j in range(17):
            robust(Q(i,9*16),Q(j,64*16))
    print('Both TV formulas and product witnesses checked on 17 x 17 points.')
    for p in [0,1/32]:
        t=15/(64*(1-p))
        print('CHSH alone at p =',p,'joint, product bits',*(format(x,'.12g') for x in
            [(1-p)*(2-h(t)-(1-t)*log2(3)),(1-p)*2*(1-h(sqrt(t)))]))
