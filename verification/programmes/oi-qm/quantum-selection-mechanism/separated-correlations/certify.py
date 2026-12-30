if not __debug__:
    raise RuntimeError("Checks require assertions")

"""Rational primal and dual certificates. Only the standard library is needed."""
from fractions import Fraction as F
import itertools

signs = ((-1,-1),(-1,1),(1,-1),(1,1))
q = (F(0),F(1,8),F(1,8),F(11,16))
T = 10**30

def logbox(x):
    # 2 atanh((x-1)/(x+1)), enclose remainder by a geometric series
    assert x > 0
    t = (x-1)/(x+1)
    assert abs(t) <= F(1,3)
    u = 0
    for j in range(65,-1,-2):
        u = F(2,j) + t*t*u
    v = (t*u*T)//1
    assert 2*F(1,3)**67/(1-F(1,9)) < F(1,T)
    return F(v-1,T), F(v+2,T)

def prob(a,b,c):
    return [(1+s*a+t*b+s*t*c)/4 for s,t in signs]

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def kl(P):
    L,H = zip(*(logbox(4*x) for x in P))
    return dot(P,L),dot(P,H),L,H

def atanhbox(x):
    lo,hi = logbox((1+x)/(1-x))
    return lo/2,hi/2

def display(lo,hi,places=17):
    f = 10**places
    l = lo*f//1
    h = -(-hi*f//1)
    assert 0 <= l < h < f and h-l <= 2
    return f'[0.{l:0{places}d}, 0.{h:0{places}d}]'

def certify(prod,r,row):
    m,e,h,g,k,a,b,u,c,v,d,w=map(F,row.split())
    n = 1-r-2*m
    if prod: u,v,w = a*b,c*c,d*d
    masses = [m,m,n,r]
    assert min(masses)>=0 and sum(masses)==1
    gammas = [0,g,g,k]
    assert min(gammas)>=0
    pool = [F(0)]*4
    loss = [F(0)]*4
    costs = []
    upper = F(0)
    for j,(i,x,y,z) in enumerate([(1,a,b,u),(2,b,a,u),(3,c,c,v),(0,d,d,w)]):
        P = prob(x,y,z)
        assert min(P)>0 and sum(P)==1
        lo,hi,L,H = kl(P)
        upper += masses[j]*hi
        for t in range(4):
            pool[t] += masses[j]*P[t]
        if i:
            loss[i] += masses[j]*P[i]
        beta = gammas[i]
        penalty = [e*(s+t)+h*s*t+4*beta*(ell==i) for ell,(s,t) in enumerate(signs)]
        center = lo + dot(P,penalty)
        if prod:
            S,V = signs[i]
            assert abs(h+beta*S*V) < 1
            dx = e+h*y+beta*S*(1+V*y)
            dy = e+h*x+beta*V*(1+S*x)
            err = 2*max(abs(dx+t) for t in atanhbox(x))+2*max(abs(dy+t) for t in atanhbox(y))
        else:
            # On the simplex the constant 1 in the gradient drops out
            err = max(x+y for x,y in zip(H,penalty))-min(x+y for x,y in zip(L,penalty))
        costs.append(center-err)
    # A strategy losing at 00 must assign it mass zero. KL >= ln(4/3) > 1/4
    loc = min(*costs[:3], F(1,4)-2*abs(e)-abs(h))
    rem = costs[3]
    assert loc > rem
    ln2lo,ln2hi = logbox(F(2))
    lower = ((1-r)*loc+r*rem-dot(q,gammas))/ln2hi
    assert lower > 0
    # Repair with local deterministic setting choices. Count every repaired trial.
    eps = F(1,10**20)
    fixmass = 0
    for t in range(4):
        need = F(1,4)-(1-eps)*pool[t]
        wrong = q[t]/4-(1-eps)*loss[t]
        assert 0<=wrong<=need
        assert need > 0 and (wrong == 0 if t==0 else 0 < wrong < need)
        fixmass += need
    assert fixmass==eps
    upper = (1-eps)*upper/ln2lo+2*eps
    assert 0 <= upper-lower < F(1,10**18)
    print('product' if prod else 'joint',str(r),display(lower,upper),'bits')

rows = [
(False,0,'''.142035067517575915593661 -.0238458267885824746881905 -.0140154973198276266077657
.0368552257743473882935957 .0339759214541843677000773 .0599678227894950548402183
-.00992760127636387339049113 .0500402215131311814497272 -.00992760127636387339049113
-.0198552025527277467809823 .0241752413824066823786375 .0145828714868655231067817'''),
(True,0,'''.141938442217003503394914 -.0435465535355308217306304 -.0800631821020167188135872
.069408372784371880460673 .0634014831156126308273934 .111111111111111111111111
-.00925360456609379145531615 0 -.0201885618448182788166826 0 .0472980698062268890488378 0'''),
(False,F(1,32),'''.133273370887271962048612 -.0123756483852534322213979 -.0075828512640635030412043
.0185572599996756344594326 .017804602966637155918065 .0307616506714173698439489
-.0053734119160114794290739 .0259431367722160392920024 -.0053734119160114794290739
-.0101919258152128099810204 .0124688382523817740281646 .00773583798364893286538009'''),
(True,F(1,32),'''.133284252279446470616192 -.0225292950946129846956316 -.0610753998302501901085453
.0342662108641585677530384 .0327413340210701734382465 .0561276478320013321798387
-.00638552862870541354077866 0 -.0105094267754518098566397 0 .0239898830274934840657041 0''')]

def floors():
    for b in [F(i,9*32) for i in range(33)]:
        H,M,L = (1+b)**2,1-b*b,(1-b)**2
        p = (1-9*b)/(16*(1-b)*H)
        alpha = F(1,2)/L
        w = [[0,0,0,1],[0,0,alpha,1-alpha],[0,alpha,0,1-alpha],[0,0,0,1-4*p]]
        assert all(min(row)>=0 and sum(row)<=1 for row in w)
        assert sum(1-sum(row) for row in w)==4*p
        D = [[(1+s*x*b)*(1+t*y*b) for s,t in signs] for x,y in signs]
        assert all(sum(row)==4 for row in D)
        assert all(sum(row)==4 for row in zip(*D))
        assert all(sum(w[j][i]*D[j][i] for j in range(4))==4*q[i] for i in range(4))
        y = [1/L,1/M,1/M,1/H]
        assert sum(min(a*t for a,t in zip(row,y)) for row in D)/4-dot(y,q)==p
    for p in [F(i,16*32) for i in range(33)]:
        lam=sum(q)/(1-p)
        z=[v/lam for v in q]
        assert sum(z)==1-p and min(z)>=0 and 1>=lam>0
        # Reserve the floor for every type, including the remote mass.
        # A singleton may route its residual to exactly three other columns.
        capacity = (1-lam)/4
        assert all(v<=F(3,4) and (1-lam)*v<=3*capacity for v in z)
        assert 4*capacity==(1-lam)*(sum(z)+p)
        assert all(lam*v==loss for v,loss in zip(z,q))
    for bits in itertools.product([-1,1],repeat=4):
        losses=[i for i,((x,y),sgn) in enumerate(zip(((0,0),(0,1),(1,0),(1,1)),(-1,-1,-1,1)))
                if bits[x]*bits[2+y]!=sgn]
        assert len(losses) in (1,3)
    print('Floor witnesses and dual checks passed at 33 rational points per curve.')
if __name__=='__main__':
    floors()
    for row in rows: certify(*row)
