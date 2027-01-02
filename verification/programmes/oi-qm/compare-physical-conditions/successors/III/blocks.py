"""Bounded cycle search on a ternary 3x3 checkerboard, independent of check.py."""
from itertools import product
from math import lcm

def find(w=3, h=3, depth=96):
    n = w*h
    nbr = [tuple(i for i in range(n) if abs(i//w-j//w)+abs(i%w-j%w)==1)
           for j in range(n)]
    def step(x, k):
        return tuple((sum(x[i] for i in nb)+1)//3 - x[j]
                     if (j//w+j%w)%2==k else x[j] for j,nb in enumerate(nbr))

    def point(x):
        # Two consecutive ticks finish one checkerboard update.
        for k in (0,1):
            x = step(x,k)
            if max(x)>1 or min(x)<-1:
                return None
        return x

    periods = {}
    targets = []
    for x in product(range(-1,2), repeat=n):
        if x in periods:
            continue
        orbit = [x]
        for t in range(1,depth+1):
            y = point(orbit[-1])
            if y is None:
                break
            if y==x:
                for j,v in enumerate(orbit):
                    periods[v] = t
                    if t%2==0 and j<t//2:
                        targets.append((v,orbit[j+t//2],t//2))
                break
            orbit.append(y)
    print('Periodic words', len(periods), 'periods in double steps', sorted(set(periods.values())))
    best = None
    for x,y,t in targets:
        # Halfway points swap after an odd multiple of t. Vary only their
        # common coordinates to find an alternative control that fixes both.
        diff = [i for i in range(n) if x[i]!=y[i]]
        same = [i for i in range(n) if x[i]==y[i]]
        for vals in product(range(-1,2), repeat=len(same)):
            a,b = list(x),list(y)
            for i,v in zip(same,vals):
                a[i] = b[i] = v
            a,b = tuple(a),tuple(b)
            if a in periods and b in periods:
                length = lcm(periods[a], periods[b], t)
                if (length//t)%2:
                    controls = sum(x[i]!=a[i] for i in same)
                    key = (2*length, len(diff)+controls, len(diff), x,y,a,b)
                    if best is None or key<best:
                        best = key
    return best

if __name__=='__main__':
    winner = find()
    assert winner[:3] == (12,7,4)
    print('Ticks, variable sites, pointer sites, words 10,11,00,01',winner)
