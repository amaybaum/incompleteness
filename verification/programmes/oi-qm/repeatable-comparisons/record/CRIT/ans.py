"""Exact. PP asked first (true), then XX. Mark = copy of A's ANSWER a in each half. XX note: right if both x fit the answers; reversed if both don't; reversed with chance 1/8 if one doesn't.
r=2/5. Checks: S, single questions, all joint chances of (a,b,XX note), of (PP note,XX note); mark alone and mark+x alone against the question."""
from fractions import Fraction as F
from collections import Counter
import itertools
B=(0,1); sg=lambda b:1-2*b; r=F(2,5)
def half(s): return [((1-r)/2,a,a,a^s) for a in B]+[(r/4,a,a^1,a^s) for a in B]+[(r/4,a,a,a^s^1) for a in B]
print('S =',sum(c*sg(a)*(sg(x)+sg(s)*sg(p)) for s in B for c,a,x,p in half(s)))
def J(s,t,key,kick=True):
    C=Counter()
    for (c,a,x,p),(d,b,y,q) in itertools.product(half(s),half(t)):
        w=(x^a)+(y^b); e=(F(0),F(1,8),F(1))[w] if kick else F(0)
        for n,h in((0,1-e),(1,e)):
            if h: C[key(a,b,x,p,y,q,p^q,x^y^n)]+=c*d*h
    return C
st=list(itertools.product(B,B))
print('compatible with both answers of A, all questions:',all(J(s,t,lambda a,b,x,p,y,q,m,n:(a,b,n))==J(s,t,lambda a,b,x,p,y,q,m,n:(a,b,n),False) for s,t in st))
N=[J(s,t,lambda a,b,x,p,y,q,m,n:(m,n)) for s,t in st]; print('two notes silent:',all(n==N[0] for n in N),dict((k,str(v)) for k,v in N[0].items()))
def same(f):
    L=[]
    for s in B:
        C=Counter()
        for c,a,x,p in half(s): C[f(a,x,p)]+=c
        L.append(C)
    return L[0]==L[1]
print('independent of question s: mark alone',same(lambda a,x,p:a),'| mark and x',same(lambda a,x,p:(a,x)),'| mark and p',same(lambda a,x,p:(a,p)),'| x and p',same(lambda a,x,p:(x,p)))
