import itertools
from ledger import *
def full(L):
    D={(0,)*L.n:0}
    for e in L.E:
        for w,v in list(D.items()):
            x=L.join((w,v),e); D[x[0]]=x[1]
    return D
def ledgers(n,unit=1):
    L=Ledger(n,unit)
    for j in range(n): L.ask(tuple(2 if i==j else 0 for i in range(n)),0)
    out={frozenset(full(L).items()):L}; todo=[L]
    W=[w for w in itertools.product(range(4),repeat=n) if any(w)]
    while todo:
        L=todo.pop()
        for w in W:
            for h in (0,1):
                M=L.copy(); M.ask(w,h); k=frozenset(full(M).items())
                if k not in out: out[k]=M; todo.append(M)
    return list(out.values())
