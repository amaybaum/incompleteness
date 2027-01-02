"""Additive rule, q = 2, tick 2, EVERY other slot of the world unknown, two known slots in two different neighbours of S (so at most one per cell):
does the world without S determine the source pair (p,c)?  Linear algebra over GF(2); variables = all slots within distance 5, views = cells within distance 3."""
import itertools
D=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)); add=lambda a,b:tuple(i+j for i,j in zip(a,b))
ball=lambda R:[r for r in itertools.product(range(-R,R+1),repeat=3) if sum(map(abs,r))<=R]
V={(r,s):1<<i for i,(r,s) in enumerate(itertools.product(ball(5),(0,1)))}
P={r:V[r,0] for r in ball(5)}; C={r:V[r,1] for r in ball(5)}
def st(P,C,R):
    N={}
    for r in ball(R):
        v=P[r]
        for d in D: v^=C[add(r,d)]
        N[r]=v
    return C,N
P1,C1=st(P,C,4); P2,C2=st(P1,C1,3)
def inspan(vs,f):
    B={}
    def red(v):
        while v:
            h=v.bit_length()
            if h not in B: return v
            v^=B[h]
        return 0
    for v in vs:
        v=red(v)
        if v: B[v.bit_length()]=v
    return red(f)==0
S=(0,0,0); far=[r for r in ball(3) if r!=S]; rest=[X[r] for r in far for X in(P2,C2)]
J=[V[(1,0,0),1],V[(-1,0,0),0]]
res=[inspan(rest+k,V[S,s]) for k in([],J[:1],J[1:],J) for s in(0,1)]
if __name__=='__main__': print('p, c read by everything except S: nothing known, one, other, both known:',res)
