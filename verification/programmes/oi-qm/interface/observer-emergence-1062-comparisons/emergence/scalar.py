"""Exact test after one tick for all binary outer-totalistic laws."""
import numpy as np
from itertools import combinations
def run():
    rules=np.arange(16384,dtype=np.int32)
    # Bit number 7*centre + neighbour sum indexes the truth table.
    sensitive=np.zeros((16384,14),dtype=bool)
    for c in range(2):
        for k in range(7):
            for j in [7*(1-c)+k]+[7*c+w for w in [k-1,k+1] if 0<=w<=6]:
                i=7*c+k
                sensitive[:,i]|=((rules>>i)^(rules>>j))&1!=0

    survivors=rules.copy()
    pair=[(i,j) for i,j in combinations(range(6),2) if i//2!=j//2]
    def inds(w):
        out=np.zeros(7,int)
        out[0]=w[0]*7+sum(w[1:7])
        out[1:]=w[1:7]*7+w[0]+w[7:13]
        for (i,j),s in zip(pair,w[13:]):
            out[i+1]+=s
            out[j+1]+=s
        return out
    seen=0
    cert=[]
    for t in range(8192*5):
        w=np.array([(t>>j)&1 for j in range(13)]+[0]*12)
        w[13:]=[[0,1,int(i<2 and j>=2),int(i==0),int(i%2==j%2)][t//8192] for i,j in pair]
        seen+=1
        vals=(survivors[:,None]>>inds(w))&1
        k=vals[:,0]*7+vals[:,1:].sum(axis=1)
        if np.any(sensitive[survivors,k]): cert.append(w)
        survivors=survivors[~sensitive[survivors,k]]
        if len(survivors)==2:break
    assert survivors.tolist()==[0,16383]
    print("Binary centre-and-count rules tested",len(rules),"initial patches",seen)
    print("Survivors",survivors.tolist(),"(constant outputs)")
    rem=rules[1:-1]
    used=[]
    while len(rem):
        def mask(w):
            v=(rem[:,None]>>inds(w))&1
            return sensitive[rem,v[:,0]*7+v[:,1:].sum(axis=1)]
        w=max(cert,key=lambda w:mask(w).sum())
        used.append(w)
        rem=rem[~mask(w)]
    print("Compact certificate:",len(used),"patches")
    print("Origin, 6 neighbors (+x,-x,+y,-y,+z,-z), 6 axial, 12 diagonals lexicographic nonopposite pairs")
    for w in used:print(''.join(map(str,w)))
    # Independent scalar evaluation from 3D coordinates and seven literal flips.
    E=[tuple(sign if a==k else 0 for a in range(3)) for k in range(3) for sign in (1,-1)]
    def add(v,w):return tuple(x+y for x,y in zip(v,w))
    star=[(0,0,0)]+E
    pts=star+[add(x,x) for x in E]+[add(E[i],E[j]) for i,j in pair]
    assert len(set(pts))==25
    supports=[[pts.index(add(x,d)) for d in star] for x in star]
    left=set(range(16384))
    for w in used:
        w=list(map(int,w))
        for r in list(left):
            def rule(v):return (r>>(7*v[0]+sum(v[1:])))&1
            z=[rule([w[k] for k in nbrs]) for nbrs in supports]
            if any(rule(z)!=rule(z[:j]+[1-z[j]]+z[j+1:]) for j in range(7)):left.remove(r)
    assert left=={0,16383}
    print("Second check by coordinates and literal flips passed")
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    run()
