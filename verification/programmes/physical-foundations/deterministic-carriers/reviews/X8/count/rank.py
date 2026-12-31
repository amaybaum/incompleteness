import sys,itertools
def go(n):
    N=1<<(2*n); m=(1<<n)-1
    om=lambda p,q: bin(((p&m)&(q>>n)))[2:].count('1')+bin(((p>>n)&(q&m)))[2:].count('1')&1
    idx={}
    for p in range(1,N):
        for q in range(p+1,N):
            if om(p,q)==0: idx[(p,q)]=len(idx)
    def e(p,q):
        if p==0 or q==0 or p==q: return 0
        return 1<<idx[(min(p,q),max(p,q))]
    # cocycle conditions on commuting triples: b(p,q)+b(p+q,r)+b(q,r)+b(p,q+r)=0
    piv={}; rank=0
    def add(v):
        nonlocal rank
        while v:
            h=v.bit_length()
            if h in piv: v^=piv[h]
            else: piv[h]=v; rank+=1; return
    for (p,q) in idx:
        for r in range(1,N):
            if om(p,r)==0 and om(q,r)==0:
                for a,b,c in ((p,q,r),(q,p,r)): add(e(a,b)^e(a^b,c)^e(b,c)^e(a,b^c))
    Z=len(idx)-rank
    # coboundaries f(p)+f(q)+f(p+q): rank
    piv={}; rank=0
    for f in range(1,N):
        v=0
        for (p,q),i in idx.items():
            if (p==f)^(q==f)^((p^q)==f): v|=1<<i
        add(v)
    print(n,'pairs',len(idx),'cocycles',Z,'renamings',rank,'classes 2^',Z-rank)
for n in map(int,sys.argv[1:]): go(n)
