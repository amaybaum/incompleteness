# independent raw simulation: full states (not deviations) on a torus, both parity worlds
import numpy as np
def nsum(X): return sum(np.roll(X,s,ax) for ax in range(X.ndim) for s in (1,-1))
def run(S,bg,a,b,T,L,d=3):
    """a: cells deviating in older slice, b: in current slice; bg=(older,current)"""
    lut=np.array([i in S for i in range(2*d+1)],dtype=np.int64)
    X=np.full((L,)*d,bg[0],dtype=np.int64);Y=np.full((L,)*d,bg[1],dtype=np.int64);u,v=bg
    for c in a: X[tuple(L//2+i for i in c)]^=1
    for c in b: Y[tuple(L//2+i for i in c)]^=1
    out=[]
    for t in range(T+1):
        out.append((frozenset(map(tuple,(np.argwhere(X!=u)-L//2).tolist())),frozenset(map(tuple,(np.argwhere(Y!=v)-L//2).tolist())),(u,v)))
        X,Y=Y,X^lut[nsum(Y)]; u,v=v,u^int(lut[2*d*v])
    return out
def shift(s,w): return frozenset(tuple(i+j for i,j in zip(c,w)) for c in s)
def is_mover(S,bg,a,b,w,p,L=24,d=3,rep=2):
    o=run(S,bg,a,b,p*rep,L,d)
    return all(o[p*k][2]==o[0][2] and o[p*k][0]==shift(o[0][0],[k*i for i in w]) and o[p*k][1]==shift(o[0][1],[k*i for i in w]) for k in range(1,rep+1))
A015=([(0,1,0),(1,1,1),(1,2,0)],[(1,1,0)])
A0135=([(1,0,2),(1,1,3),(1,2,2)],[(1,1,2)])
if __name__=="__main__":
    import itertools
    for S,(a,b) in ((( 0,1,5),A015),((0,1,4,5),([(1,0,0),(1,1,1),(2,0,1)],[(1,0,1)])),((0,1,3,5),A0135),((0,1,3,4,5),([(0,0,1),(0,2,1),(1,1,1)],[(0,1,1)]))):
        for p in range(1,13):
            for w in itertools.product((-2,-1,0,1,2),repeat=3):
                if any(w) and is_mover(S,(0,1),a,b,w,p): print(S,"moves",w,"in",p,[ (len(x),len(y),z) for x,y,z in run(S,(0,1),a,b,p,20)]);break
            else: continue
            break
    # all laws carried by same seeds
