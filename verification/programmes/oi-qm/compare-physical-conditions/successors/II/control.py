"""Exact rational check of all nine Pauli pairs on four preparations.
Record labels 0,1 denote +Z,-Z. No random sampling or experimental data.
"""
from fractions import Fraction as F
from itertools import product
from math import log, sqrt, ceil

I = range(2)
pairs = tuple(product(range(3), repeat=2))
directions = ((1,0),(0,1),(-1,0),(0,-1))
preps = [(0,0,0), (0,0,1), (1,0,0), (0,1,0)]

def table(q, T):
    """q ordered 00,01,10,11. T ordered XX,XY,YX,YY. All mixed Z moments vanish."""
    az = q[0]+q[1]-q[2]-q[3]
    bz = q[0]+q[2]-q[1]-q[3]
    def pair(i,j):
        a = az if i==2 else 0
        b = bz if j==2 else 0
        corr = (q[0]+q[3]-q[1]-q[2] if i==j==2 else
                T[2*i+j] if i<2 and j<2 else 0)
        law = tuple((F(1)+s*a+t*b+s*t*corr)/4 for s,t in product((1,-1),repeat=2))
        assert min(law)>=0 and sum(law)==1
        return law
    out = {(i,j):pair(i,j) for i,j in pairs}
    assert out[2,2]==tuple(q)
    return out

def maximum_tv(A,B):
    return max(sum(abs(a-b) for a,b in zip(A[key],B[key]))/2 for key in A)

def transverse(x,y,r2):
    # Average products with first transverse vector r Rot(-phi) (x,y),
    # second r (cos(phi),sin(phi)). Opposite signs cancel all linear terms.
    return [sum(r2*(x*c+y*s,y*c-x*s)[i]*(c,s)[j] for c,s in directions)/4
            for i,j in product(I,repeat=2)]

def check(g):
    h = g/18
    for x,y,z in preps:
        A,D = F(1+z,2), F(1-z,2)
        q = (A,F(0),g*D,(1-g)*D)
        T = [4*g*k/9 for k in (x,y,y,-x)]
        obs = table(q,T)
        # Product simulation. Transverse attenuation by random phase flip.
        sep = table((A*(1-g/2),A*g/2,D*g/2,D*(1-g/2)),
                    [g*F(8,9)*v for v in transverse(x,y,F(1))])
        assert all(obs[i,j]==sep[i,j] for i,j in product(I,repeat=2))
        if not (x or y):
            assert T == [0]*4  # mixture of the four Z products
            continue
        # Nearest projected product mixture via a common central block and poles.
        H = (3*h,h,9*h,3*h)
        assert H[0]*H[3]==H[1]*H[2]
        assert (H[2]+H[3])/sum(H)==F(3,4) and (H[1]+H[3])/sum(H)==F(1,4)
        na,nd = F(1,2)-4*h,F(1,2)-12*h
        assert min(na,nd)>=0 and sum(H)+na+nd==1
        close = table((H[0]+na,H[1],H[2],H[3]+nd),
                      [sum(H)*v for v in transverse(x,y,F(3,4))])
        assert maximum_tv(obs,close)==h
        for tab,expected in [(obs,30*h),(close,0)]:
            b,c = tab[2,2][1:3]
            corr = lambda ij: 2*(tab[ij][0]+tab[ij][3])-1
            score = 3*(corr((0,0))-corr((1,1)) if x else
                       corr((0,1))+corr((1,0))) - 18*b-2*c
            assert score==expected
    return h

for g in (F(3,4),F(1,2),F(1,100),F(1,10000)):
    print(f'gamma={g}  exact max-setting TV={check(g)}  det={g/18}')
alpha = 0.01
n = 10000
r = sqrt(log(1/alpha)/(2*n))
print('One-sided sampling radius at 99%, n=10000:',round(r,6))
print('At mean score 4/5+1/24, after TV drift 0.01:',round(1/24-r-.01,6))
print('Trials for 1% size and <=1% miss at stationary gap 1/24 vs drift .01:',
      ceil(2*log(1/alpha)/(1/24-.01)**2))
