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
for n,E in ((3,[(0,1),(1,2)]),(3,[(0,1),(1,2),(0,2)]),(4,[(0,1),(1,2),(2,3)])):
    print(n,"cells, pairs",E,": complex",len(close(pairgens(E,n,False))),"of",4**n-1,"; real",len(close(pairgens(E,n,True))),"of",2**n*(2**n-1)//2)
# d=2, contact exp(-i t XXX z), z=z1z2z3: even part keeps strings with an even number of y, odd part an odd number
S=[''.join(s) for s in itertools.product('1xyz',repeat=3)]
real=[s for s in S if s.count('y')%2==0]
odd=set(comm('xxx',s) for s in real)-{None}
print("real numbers",len(real),"; z-odd made by XXX z:",len(odd),"all with odd y:",all(s.count('y')%2 for s in odd))
o=close_odd=set(odd)
gen=close(pairgens([(0,1),(1,2)],3,True))
while True:
    a={comm(g,s) for g in gen for s in o}-{None}-o
    if not a: break
    o|=a
print("after pair laws:",len(o)," of them visible in local xz-readings:",sum('y' not in s for s in o))
