"""Exhaust all compatible integer tables through mass 7 and check the sequential bound."""
from math import sqrt, log2
from itertools import product

def rows(n, a, b):
    for k in range(max(0,a+b-n), min(a,b)+1):
        yield k,a-k,b-k,n-a-b+k

def check():
    count = strict = 0
    for n in range(1,8):
        for a,b,c,d in product(range(n+1),repeat=4):
            for t in product(rows(n,a,c),rows(n,a,d),rows(n,b,c),rows(n,b,d)):
                cells = [tuple(row[i] for i in ((0,3,1,2) if j < 3 else (1,2,0,3)))
                         for j,row in enumerate(t)]
                losses = [i+j for _,_,i,j in cells]
                total = sum(losses)
                assert all(2*min(i,j)+total >= n for i,j,_,_ in cells)
                count += 1
                if 0 < 3*total < 2*n:
                    chosen = cells[losses.index(max(losses))]
                    z = sum(x*x for x in chosen)
                    assert 8*z+2*n*total <= 4*n*n+3*total**2
                    assert 2*z < n*n
                    strict += 1
    assert count == 119817 and strict > 0
    print("winning bounds:", count, "strict collision cases:", strict)
    # Endpoint controls. At S=4 a winning table splits exactly in half.
    # At S=8/3 the analytic upper bound becomes 1/2.
    assert 2*(1**2+1**2) == 2**2
    assert 4*3**2+3*2**2-2*3*2 == 4*3**2
    L = 2-sqrt(2)
    p = (1-L)/2
    r = .5-L*(2-3*L)/8
    h = -sum(x*log2(x) for x in (1-p-L/4,p,L/4))
    print("rho, entropy lower bound, TV lower bound at 128:", r,h,1-(2*r)**64)
    assert .90128 < 1-(2*r)**64 < .90130 and 1.28320 < h < 1.28322

if __name__ == '__main__':
    check()
