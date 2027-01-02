"""SX: limit on S in the ledger for FIXED pushes; original ledger program."""
import sys; sys.path.insert(0,sys.argv[1]); import ledger
from itertools import product
words=[p for p in product(range(4),repeat=2) if any(p)]
best={}
for p,q in product(words,repeat=2):
    L=ledger.Ledger(2)
    for s,t in product((0,1),repeat=2):
        L=ledger.Ledger(2); L.ask(p,s); L.ask(q,t)
        for d,e in product((0,1),repeat=2):
            for first in (0,1):
                E={}
                for a,b in product((1,2,3),repeat=2):
                    M=L.copy(); x=[(a,0),(0,b)]; h=[d,e]; g=[0,0]
                    for k in ((0,1) if first==0 else (1,0)): g[k]=M.ask(x[k],h[k])[0]
                    E[a,b]=(-1)**(g[0]+g[1])
                for a0,a1,b0,b1 in product((1,2,3),repeat=4):
                    if a0!=a1 and b0!=b1: v=E[a0,b0]+E[a0,b1]+E[a1,b0]-E[a1,b1]; best[v]=best.get(v,0)+1
print('ledger, all noted contents, pushes fixed: values of S',best)
# a reader who knows the push in advance can name all three first answers (fresh open comparisons)
L=ledger.Ledger(2); L.E=[((1,0),0),((0,2),0)]
print('known push h: first answers XX,ZZ,YY =',[[L.copy().ask((c,c),h)[0] for c in (1,2,3)] for h in (0,1)])
