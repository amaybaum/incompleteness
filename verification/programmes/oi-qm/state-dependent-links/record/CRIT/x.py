# CRIT, own programs. 1: dependent pairs. 2: mirror-equal start. 3: attack with six neighbours + later answer.
import itertools
from fractions import Fraction as F
from collections import defaultdict
# --- 1 two pairs with definite digits simply shown; hidden: c (which pair is linked), l1,l2 (shared digits), w (parity of the other pair)
def pair(linked,l,w,s):      # returns A's answer, B's x, B's p after A asked s (digits 0/1)
    if linked: return l, l, l^s
    x=l; p=l^w
    return (x, x, p) # other pair, no link: a=x for both questions
H=list(itertools.product((0,1),repeat=4))
sg=lambda b:1-2*b
S=[0,0]
for c,l1,l2,w in H:
    for k,l in((0,l1),(1,l2)):
        v=0
        for s,q in itertools.product((0,1),repeat=2):
            a,x,p=pair(c==k,l,w,s); v+=(-1 if s and q else 1)*sg(a^(p if q else x))
        S[k]+=F(v,16)
print('values of the two pairs:',S)
def table(note):
    r={}
    for s,t in itertools.product((0,1),repeat=2):
        d=defaultdict(F)
        for c,l1,l2,w in H:
            _,x1,p1=pair(c==0,l1,w,s); _,x2,p2=pair(c==1,l2,w,t); d[note(x1,p1,x2,p2)]+=F(1,16)
        r[s,t]=dict(d)
    return all(r[k]==r[0,0] for k in r)
for n,f in {'both agreements together':lambda x,p,X,P:(x^X,p^P),'x1,x2':lambda x,p,X,P:(x,X),'x1,p2':lambda x,p,X,P:(x,P),'p1,x2':lambda x,p,X,P:(p,X),'p1,p2':lambda x,p,X,P:(p,P)}.items(): print('  B sees nothing of A in',n,':',table(f))
# --- 2 additive law by sets of sites
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def nxt(cur,prev):
    c=set(prev)
    for q in cur:
        for e in E: c^={tuple(a+b for a,b in zip(q,e))}
    return c
prev,cur=set(),{(0,0,0)}
for t in range(1,17):
    prev,cur=cur,nxt(cur,prev)
    fix=lambda f:sum(f(q)==q for A in(cur,prev) for q in A)
    print('steps',t,'digits',len(cur)+len(prev),'| left if start equals its mirror image: plane',fix(lambda q:(-q[0],q[1],q[2])),'| point',fix(lambda q:(-q[0],-q[1],-q[2])))
