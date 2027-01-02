"""Seek reversible local operations on independent incoming copies."""
from itertools import product

zero = (0,0,0)
a = (0,1,1)
b = (1,0,1)
neg = lambda u: tuple(-x for x in u)
xor = (1,1,0)
def gate(u,v,r):
    return tuple((x+y+r)//3 for x,y in zip(u,v))

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def gates(u,v):
    return sorted(set(gate(u,v,r) for r in range(3)))

def actions(state):
    l,r,z = state
    for g in gates(l,r):
        t = sub(g,z)
        if max((0,)+t)-min((0,)+t)>4:
            continue
        for i,j in product(gates(t,zero), repeat=2):
            ln,rn=sub(i,l),sub(j,r)
            if all(max((0,)+u)-min((0,)+u)<=2 for u in (ln,rn)):
                yield (ln,rn,t)

def search():
    frontier = {(a,b,zero): []}
    seen = set()
    for n in range(12):
        print(n,len(frontier))
        tab = {}
        for u, route in frontier.items():
            for v in actions(u):
                if v not in seen and v not in tab:
                    tab[v] = route+[v]
                    z=v[2]
                    if z in (xor,neg(xor)) and 'parity' not in seen:
                        print('parity',tab[v])
                        seen.add('parity')
                    if len(set((0,)+z))==4:
                        print('joint',tab[v])
                        return
        seen.update(tab)
        frontier=tab


def loop():
    frontier={(a,b,zero,False): []}
    seen = set()
    for n in range(10):
        print(n,len(frontier))
        tab={}
        for u, route in frontier.items():
            for l,r,z in actions(u[:3]):
                v = (l,r,z,u[-1] or z in (xor,neg(xor)))
                if v in seen or v in tab:
                    continue
                tab[v]=route+[v]
                if z==zero and v[-1] and (l,r) in ((neg(a),neg(b)),(a,b)):
                    print('loop', tab[v])
                    return
        seen.update(tab)
        frontier=tab
