# separate quantum calculation of one run: 14 qubits + 1 decision qubit, integer amplitudes in a dictionary
from collections import Counter
from fractions import Fraction as F
from itertools import product
from machine import build,W
order=['loadS','Rin','R1','J','rd','dec','out','fK','fM']; ci={n:i for i,n in enumerate(order)}; rest={n:9+i for i,n in enumerate('XKMSO')}; G=14
def q(h,j):
    a={0:1}
    def ap(f):
        nonlocal a
        n=Counter()
        for x,v in a.items():
            for y,u in f(x): n[y]+=v*u
        a={x:v for x,v in n.items() if v}
    H=lambda k:ap(lambda x:[(x&~(1<<k),1),(x|1<<k,-1 if x>>k&1 else 1)])
    X=lambda k:ap(lambda x:[(x^1<<k,1)])
    CN=lambda c,t,g=None:ap(lambda x:[(x^((x>>c&1)<<t) if g is None or x>>g&1 else x,1)])
    def SW(c,t): CN(c,t);CN(t,c);CN(c,t)
    if h: X(0)
    H(0);H(1)
    if j: X(3)
    X_,K,M,S,O=[rest[n] for n in'XKMSO']
    SW(0,S);SW(1,X_);CN(X_,2);CN(S,2);CN(3,K);CN(K,4);CN(4,M);SW(5,X_);CN(M,G);CN(S,5,G)
    H(S);CN(S,6);H(S);SW(6,O);SW(7,K);SW(8,M)
    T=Counter()
    for x,v in a.items(): T[tuple(x>>k&1 for k in range(14))]+=v*v
    n=sum(T.values()); return {k:F(v,n) for k,v in T.items()}
def c(h,j):
    # classical whole: joint law of all 14 q's from the masks, with coins that the quantum supply fixes at q=0 set to 0
    w=build([(h,j)]); zero=0
    for x in(1,4,5): zero|=w.rest[x][0]
    for p in w.pul.values():
        if p[3]==W(X='w',M='c',S='u'): zero|=p[0]
    pos=sorted(w.pul,reverse=True)
    for _ in range(14): w.tick()
    m=[w.pul[x+14][0] for x in pos]+[w.rest[x][0] for x in range(1,6)]
    m=[v&~zero for v in m]; used=0
    for v in m: used|=v
    coins=[i for i in range(1,used.bit_length()) if used>>i&1]; T=Counter()
    for bits in product((0,1),repeat=len(coins)):
        s=1|sum(b<<i for b,i in zip(bits,coins)); T[tuple(bin(v&s).count('1')&1 for v in m)]+=1
    n=sum(T.values()); return {k:F(v,n) for k,v in T.items()}
for h,j in product((0,1),repeat=2): print(h,j,'joint table of all 14 q-readings equal:',q(h,j)==c(h,j),len(q(h,j)))
