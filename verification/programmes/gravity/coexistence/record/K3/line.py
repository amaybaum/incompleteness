# one line: w(t+1,z)=w(t-1,z)^(w(t,z-1)|w(t,z+1)).  state=(P,C) sets of ones on slices t-1,t
import random
def step(P,C):
    a=set(z+1 for z in C)|set(z-1 for z in C)
    return C,P^a
def final(P,C,t):
    """run till only outgoing movers remain; return (right rays u=z-t, left rays v=z+t)"""
    P,C=set(P),set(C)
    for _ in range(100000):
        R={z for z in C if z-1 in P}; L={z for z in C if z+1 in P}
        if not(R&L) and R|L==C and len(P)==len(C) and (not R or not L or max(L)<min(R)-2):
            return frozenset(z-t for z in R),frozenset(z+t for z in L)
        P,C=step(P,C); t+=1
    raise Exception
