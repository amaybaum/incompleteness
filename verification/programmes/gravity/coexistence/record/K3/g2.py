from t3 import *
import itertools
# a mover is given by (column, tick, z, dir): it is at z at that tick
def at(col,t,z,s): return (col,z-s*t,s)      # position at tick 0
def rl(P,C,T):
    R=sorted((c[:2],c[2]-T) for c in C if (c[0],c[1],c[2]-1) in P);L=sorted((c[:2],c[2]+T) for c in C if (c[0],c[1],c[2]+1) in P)
    return R,L
def place(movers):  # list of (col,z at tick 0,s): marks on slices -1 (P) and 0 (C)
    P=set();C=set()
    for col,z,s in movers: P^={(*col,z-s)};C^={(*col,z)}
    return P,C
def evolve(P,C,T,flips={}):
    P,C=set(P),set(C)
    for f in flips.get(0,()): C^={f}
    for t in range(1,T+1):
        P,C=step3(P,C); C=set(C)
        for f in flips.get(t,()): C^={f}
    return P,C
def one_round(a,b,c,m=10,m2=22):
    M=[((1,0),0-m,1)]*a+[((-1,0),0-m,1)]*b+[((0,1),m,-1)]*c+[((0,-1),m,-1)]
    z0=m2-m-2
    M+=[((1,-2),z0+m2,-1),((-1,-2),z0+m2,-1)]
    return M
if __name__=='__main__':
  for abc in itertools.product((0,1),repeat=3):
    P,C=evolve(*place(one_round(*abc)),80); R,L=rl(P,C,80)
    print(abc,'R',R,'L',L,len(P),len(C))
