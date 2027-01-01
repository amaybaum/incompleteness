"""Small exact controls for the two-bit account. Finite frequencies, no logarithms."""
from itertools import product
from collections import Counter
from math import prod
from fractions import Fraction as Q
import json

def check(rows):
    # Each row stands for an equiprobable microhistory.
    N=len(rows)
    def powH(*names):
        c=Counter(tuple(row[k] for k in names) for row in rows)
        return Q(N**N,prod(x**x for x in c.values()))
    def cond(u,*v):
        return powH(u,*v)/powH(*v)
    def hit(j):
        h=sum(r["X"][j]==r["M"][j] for r in rows)
        return Q(1) if h*2<=N else Q(2**N)/Q(N**N,h**h*(N-h)**(N-h))
    assert powH('R','M','X')==powH('R')*powH('M','X')
    # All quantities exponentiated as 2^(N * bits)
    target=Q(4**N)/cond('X','M')
    change=powH('T')/powH('E')
    source=Q(4**N)/cond('X','E')
    lose=cond('E','M','X')*cond('M','T','R')
    noise=cond('M','E','X')*cond('T','M','R')
    tag=powH('R')/cond('R','T')
    assert target==change*source*lose/(noise*tag)
    assert hit(0)*hit(1)<=target
    return [hit(0)*hit(1)==target,source>1,lose>1,noise>1,tag>1]

bits=list(product(range(2),repeat=2))
def emit(scheme,masks=bits):
    for pair,e0,r in product(bits,masks,range(2)):
        e=pair if scheme=='correlate' else e0
        m=pair if scheme in ['lose','correlate','grow'] else tuple(a^b for a,b in zip(e,pair))
        t=e if scheme=='reread' else m
        if scheme=='tag': t=(m,r)
        if scheme=='grow': t=(m,e)
        yield dict(X=pair,E=e,M=(m,e) if scheme=='grow' else m,T=t,R=r)
# Flatten growing cut for decoders.
def control():
    allout={}
    for name in ['mask','lose','reread','correlate','tag']:
        rows=list(emit(name,[(0,0)] if name=='reread' else bits))
        allout[name]=check(rows)
    grow=list(emit('grow'))
    for item in grow:
        (x,y),e=item['M']
        item['M']=(x,y,e)
    allout['grow']=check(grow)
    tight=0
    for a,b in product(range(2,5),repeat=2):
        masks=list(product([0]*a+[1]*(4-a),[0]*b+[1]*(4-b)))
        flags=check(list(emit('mask',masks)))
        assert flags==[True,False,False,False,False]
        tight+=1
    assert allout=={'mask':[True,False,False,False,False],
        'lose':[True,False,True,False,False],'reread':[True,False,True,False,False],
        'correlate':[True,True,False,False,False],'tag':[True,False,False,False,True],
        'grow':[True,False,False,False,False]}
    # A common noise bit makes the two error coordinates correlated.
    coupled=check(list(emit('mask',[(0,0),(1,1)])))
    assert not coupled[0]
    print(json.dumps(dict(flags=['tight','source','loss','noise','tag'],controls=allout,
                          masks=tight,coupled=coupled),sort_keys=True))
if __name__=='__main__': control()
