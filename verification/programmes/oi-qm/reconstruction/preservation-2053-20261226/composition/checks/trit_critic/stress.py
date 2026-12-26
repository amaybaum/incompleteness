"""Further checks following independent replay. Uses only the critic's code."""
from replay import (R, Z, tables, compare, xpower, y2, total, balanced,
                    dot, coords, product, prod, seeds)

def nested():
    # Two separately translated sums, Y2, and comparison to a fresh Vs.
    # Check as a single unshifted joint test on each pair of summands.
    one=tables['complex']
    v=tables['Vs']
    terms=((1,0,4),(2,1,2),(2,-1,2),(3,0,1))
    W=[[0]*3 for _ in R]
    for k,s,c in terms:
        u=xpower(one,k)
        for i,j in Z:
            W[i][j]+=c*u[i][(j-s)%3]
    aggregate=0
    arities={}
    for (k,s,c),(m,t,d) in product(terms,repeat=2):
        n=k+m+1
        coeff=c*d
        # Coefficients of each x fact and each y fact on the ORIGINAL wires.
        def row(fn):
            return tuple(fn(i)%3 for i in range(n))
        xe=[row(lambda i:(i==j)-(i==0)) for j in range(1,k)]
        xe+=[row(lambda i:(i==j)-(i==k)) for j in range(k+1,k+m)]
        xe.append(row(lambda i:(i==n-1)-(i==0)-(i==k)))
        ye=[row(lambda i:(i<k)-(k<=i<k+m)), row(lambda i:(i==n-1)+(i<k))]
        assert len(xe)+len(ye)==n
        assert all(dot(x,y)==0 for x,y in product(xe,ye))
        xs=[p for p in coords(n) if all(dot(x,p)==0 for x in xe)]
        ys=[p for p in coords(n) if dot(ye[0],p)==(t-s)%3 and dot(ye[1],p)==-s%3]
        assert len(xs)==9 and len(ys)==3**(n-2)
        q=sum(v[x[-1]][y[-1]]*prod(one[x[i]][y[i]] for i in range(n-1))
              for x,y in product(xs,ys))
        aggregate+=coeff*q
        arities[n]=arities.get(n,0)+coeff*q
    assert aggregate==compare(y2(W),v)<0
    print('16 mixed summands across arities, weighted integer contributions',arities)
    print('joint expansion and nested calculation agree:',aggregate,'over',6*7**6)

def zero():
    # A formal signed intermediate, inserted solely to check the zero-mass argument.
    u=tuple(tuple(3*(i==j)-1 for j in R) for i in R)
    assert total(u)==0
    counts=[tuple(map(sum,zip(*xpower(u,n)))) for n in (1,2,3)]
    assert counts==[(0,0,0),(0,0,0),(54,-27,-27)]
    print('zero mass stress, y after X1, X2, X3',counts)

def grid(n,d,start=()):
    if n==0:
        yield start
    else:
        for i in range(d+1):
            yield from grid(n-1,d-i,start+(i,))

def polynomial():
    # Total degree <=3 on nine independent real entries. The integer simplex
    # of degree 3 determines all coefficients by the Newton binomial basis.
    count=0
    for a in grid(9,3):
        w=tuple(a[i:i+3] for i in (0,3,6))
        seeds(w)
        count+=1
    assert count==220
    print('D,T and matrix polynomial identities on all',count,'interpolation nodes')
    # An additive branch with scaled parameters 3h, 3a, 3b.
    for h,a,b in grid(3,3):
        w=tuple((r+2*b,r-b,r-b) for r in (h,a,a))
        assert balanced(w)==27*(h*a*a-b**3)
        u=y2(w)
        assert tuple(map(sum,u))==(
            3*(h*h+2*a*a+6*b*b),3*(2*h*a+a*a+6*b*b),3*(2*h*a+a*a+6*b*b))
        assert all(j==k and i-j==3*((2*h+4*a)*b+3*b*b) for i,j,k in u)
    print('balanced and Y2 polynomial identities on all 20 interpolation nodes')

def wrong_offset():
    w=tables['W50']
    _,t,_=seeds(w)
    for n in (629,630):
        u=xpower(t,n)
        signs={z:(q>0)-(q<0) for z in Z for q in [compare(u,w,z)]}
        assert signs[(0,0)]==1
        assert {z for z in signs if signs[z]<0}==({(1,0),(2,0)} if n==630 else set())
        print('W50 n',n,'offset signs',signs)

if __name__=='__main__':
    wrong_offset()
    nested()
    zero()
    polynomial()
