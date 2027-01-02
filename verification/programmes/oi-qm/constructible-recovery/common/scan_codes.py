"""Exact 4/3 detection survey in the raw lattice, no comparison of noisy frequencies."""
import sys
from pathlib import Path
sys.path[:0]=[str(Path(__file__).parent), str(Path(__file__).parents[1]/"A"/"depth")]
import recovery as r
import numpy as np
from itertools import product
from collections import defaultdict

P=list(product(range(2),repeat=2))
loc=[(i,j,w) for i,j,w in product(range(4),range(4),range(-8,9))]
times=list(range(4,44))
g=r.Grid(80)
def make(kind,c,a,b,s,prior):
    if kind=='A':return r.fixed(prior,(a,b,c),s)
    e=defaultdict(list)
    if prior is not None:r.station(e,-48,0,0,prior)
    if kind=='W':
        r.station(e,-46,-20,2,(s[0],c//2,0))
        r.station(e,-46,20,2,(c%2,s[1],1))
        e[-8].append((0,1,3,1))
        e[-7].append((0,1,2,-1))
        r.station(e,0,0,0,(a,b,0))
        e[0]=[]
    else:
        r.station(e,0,0,0,(a,b,c))
        if kind in ('K','J','I'):
            e[-6].append({'K':(0,2,2,-1),'J':(0,1,3,1),'I':(0,3,1,1)}[kind])
    return e

def table(kind,c,spots,previous):
    spares=P if kind in ('W','A') else [(0,0)]
    z=[]
    for s,prior in product(spares,previous):
        rows=[]
        for a,b in P:
            t=g.run(make(kind,c,a,b,s,prior),-54,43)
            rows.append([[g.digit(t[k],w,i,j) for k in times] for i,j,w in spots])
        z.append(rows)
    M=np.array(z)
    fixed=(M==M[0]).all(axis=0).all(axis=0)
    valid=((M[0]==3)|(M[0]==4)).all(axis=0)
    word=sum((1<<j)*(v==3) for j,v in enumerate(M[0]))
    return np.where(fixed&valid,word,-1)
def results(cols):
    menu=[]
    for mask in ({12,3},{10,5},{x for x in range(16) if (x^6).bit_count()!=2}):
        menu.append([(times[t],int(n)) for t,n in enumerate(cols) if n in mask])
    return menu

if __name__=='__main__':
    for kind in 'WAOKJI':
        for c in range(4 if kind=='W' else 2):
            hits=[];both=0
            for pos,row in zip(loc,table(kind,c,loc,[None])):
                m=results(row)
                both+=all(m[:2])
                if all(m): hits.append(pos)
            print(kind,c,'coordinates',both,'triple',len(hits))
            if hits:
                for pos,row in zip(hits,table(kind,c,hits,list(r.WORDS))):
                    print(pos,results(row))
