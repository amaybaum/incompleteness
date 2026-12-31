# Pauli strings as (a,b) bit masks: closure of commutators (distinct strings, structure constants +-2: exact)
import itertools
def comm(p,q):  # strings over '1xyz'; None if they commute
    n=sum(a!='1' and b!='1' and a!=b for a,b in zip(p,q))
    if n%2==0: return None
    r=''
    for a,b in zip(p,q):
        r+= b if a=='1' else a if b=='1' else '1' if a==b else ({'x','y','z'}-{a,b}).pop()
    return r
def close(g):
    g=set(g); new=set(g)
    while new:
        add={comm(p,q) for p in new for q in g}-{None}-g; g|=add; new=add
    return g
def pairgens(edges,n,real):
    out=set()
    for i,j in edges:
        for a,b in itertools.product('1xyz',repeat=2):
            s=['1']*n; s[i]=a; s[j]=b; s=''.join(s)
            if set(s)=={'1'}: continue
            if real and s.count('y')%2==0: continue
            out.add(s)
    return out
