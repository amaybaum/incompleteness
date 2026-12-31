"""Second-order reversible rules on a 3-D torus.  sum: rounding of the neighbour sum (the rounded rule).
link: rounding of each neighbour difference (one feature changed).  Values 0..q-1."""
import numpy as np
def nb(X): return [np.roll(X,s,a) for a in range(3) for s in (1,-1)]
def step_sum(X,P,q,mod=True):
    Y=(sum(nb(X))+1)//3-P
    return Y%q if mod else Y
def wrap(d,q): h=(q-1)//2; return (d+h)%q-h          # q odd: -h..h
def phi(d): return np.sign(d)*((np.abs(d)+1)//3)      # odd, nearest integer to d/3
def step_link(X,P,q):
    return (2*X-P+sum(phi(wrap(Y-X,q)) for Y in nb(X)))%q
STEP={'sum':step_sum,'link':step_link}
def dev(X,q,c): return (X-c+q//2)%q-q//2
