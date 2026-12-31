"""Recreate preliminary checks, then check split-copy order against consensus after collision."""
from itertools import product
from ternary import axes,combine,force
from check import col
def stagger(x):
    return {i for i in range(-20,21)
            if (i in x) ^ (i%2==1 and (i-1 in x or i+1 in x))}
def charge(x):
    return sum((i-1 in x)+2*(i-1 not in x and i+1 not in x) for i in x)
def align(X):
    return {k for k in range(6) if sum(k in y for y in X)>=2}
def copy_order():
    failures=0
    # One damaged replica per bit. Rotate errors over replicas or leave intact.
    n=0
    for X in [{0,1,2},set(),{1,3,4}]:
        for errors in product(range(4),repeat=6):
            W=[{i for i in range(6) if (i in X) != (errors[i]==m)}
               for m in range(3)]
            assert col(align(W),3)==col(X,3)
            if align([col(w,3) for w in W])!=col(X,3):
                failures+=1
            n+=1
    assert failures>0
    return n,failures
if __name__=='__main__':
    for z in product(range(2),repeat=12):
        x={i-6 for i,b in enumerate(z) if b}
        assert charge(x)==charge(stagger(x))
    print('staggered 4096 cases')
    for d in [2,3]:
        E=axes(d)
        P,Q={},{(0,)*d:1}
        for t in range(15):
            print('d,t,nA,nB',d,t,list(Q.values()).count(1),list(Q.values()).count(2))
            if d==2 and t<6: print(sorted(Q.items()))
            P,Q=Q,combine(force(Q,E),P,-1)
    print('consensus first passes and reversed order failures',copy_order())
