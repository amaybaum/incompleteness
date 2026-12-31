"""Rounded rule, exact background with one conducting line that passes the window three times (up, down, up): the reader-free form of "waste that comes back".
Background from a solver (condition: every other cell keeps two like and two unlike neighbours off the line), then the raw rule in 3-D with a random message on the line."""
import os,sys
import numpy as np
sys.path.insert(0,os.environ.get('WIRE',os.path.join(os.path.dirname(os.path.abspath(__file__)),'wire')))
def path(Z,lo,hi,gap,y=4):
    """up in column a to height hi, across, down in column b to lo, across, up in column c, back to column a over the seam"""
    a,b,c=2,2+gap,2+2*gap
    p=[(a,y,z) for z in range(0,hi+1)]+[(x,y,hi) for x in range(a+1,b)]+[(b,y,z) for z in range(hi,lo-1,-1)]
    p+=[(x,y,lo) for x in range(b+1,c)]+[(c,y,z) for z in range(lo,Z-2)]+[(x,y,Z-3) for x in range(c-1,a,-1)]+[(a,y,Z-3),(a,y,Z-2),(a,y,Z-1)]
    return p
if __name__=='__main__':
    from wire import bgsat
    import itertools
    for gap,(X,Y),Z,lo,hi in itertools.product((3,4),((12,8),(12,10),(14,10),(16,12)),(20,24),(5,),(12,14)):
        for seed in (0,1):
            p=path(Z,lo,hi,gap); assert len(set(p))==len(p)
            r=bgsat((X,Y,Z),p,torus=(1,1,1),closed=True,seed=seed,tmo=12)
            print(gap,X,Y,Z,lo,hi,seed,'UNSAT' if r is None else r if r=='time' else 'SAT',flush=True)
            if isinstance(r,dict):
                np.savez_compressed('nline.npz',g=np.array([[[r[x,y,z] for z in range(Z)] for y in range(Y)] for x in range(X)],np.int8),path=np.array(p)); sys.exit()
            if r is None: break
