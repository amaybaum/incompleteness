"""Independent arithmetic of the single-note estimates. Each Gram root can
be scaled down to one outcome. Use a matching-basis final test on its output."""
from fractions import Fraction as F
from itertools import product
from random import Random
def check(d, L, rnk):
    R=[[sum(a*b for a,b in zip(row,col)) for col in L] for row in L]
    E=[[sum(a*b for a,b in zip(row,col)) for col in R] for row in R]
    tau=sum(E[i][i] for i in range(d))
    tr=sum(R[i][i] for i in range(d))
    assert tr*tr<=tau*rnk and tau
    def quad(A,x):
        return sum(sum(a*b for a,b in zip(row,x))*v for row,v in zip(A,x))
    chi=F(sum((quad(E,x)-tau)**2 for x in product((1,-1),repeat=d)),(1<<d)*tau*tau)
    assert chi==F(4*sum(E[i][j]**2 for i in range(d) for j in range(i)),tau*tau)
    delta=1-F(tr*tr,tau*d)
    assert 0<=chi<=min(4*delta,2*F(d-1,d))
    # Two query families on the SAME note. Score for late projection onto
    # the matching basis. Compute directly after averaging the input signs.
    for steps in [range(1,d),[1<<k for k in range(d.bit_length()-1)]]:
        g=min(1-F(1,len(steps)),min(F(sum((s&w).bit_count()%2 for s in steps),len(steps))
                                    for w in range(1,d)))
        D=F(0)
        V=F(0)
        for s in steps:
            for i in range(d):
                j=i^s
                if i>=j:continue
                D+=sum(F((R[i][i]+R[j][j]+2*u*R[i][j])**2,4*tau) for u in (1,-1))
                V+=F(2*(R[i][i]*R[j][j]+R[i][j]**2),tau)
        D/=len(steps);V/=len(steps)
        assert V*V<=D<=1-g*delta<=1-g*(1-F(rnk,d))
        if len(steps)==d-1:assert V*V<=F(2*rnk,d)
        if d==4:
            score=0
            for x in product((1,-1),repeat=d):
                y=[sum(a*b for a,b in zip(row,x)) for row in R]
                score+=sum(x[i]*x[i^s]*y[i]*y[i^s] for i in range(d) for s in steps)
            assert V==F(score,(1<<d)*len(steps)*tau)

if __name__=='__main__':
    rng=Random(20261229)
    for d in [4,8]:
        for k in range(1,d+1):
            check(d,[[int(i==j) for j in range(k)] for i in range(d)],k)
            for _ in range(12):
                check(d,[[rng.randrange(-3,4) for _ in range(k)] for _ in range(d)],k)
        print('d, Gram cases, menus',d,d*13,2)
