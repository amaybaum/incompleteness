# world T, D=2, SO(2) only. Exact: Gaussian rationals as unit vectors. n cells, labels 1..2^n-1 (bit i = cell i)
from fractions import Fraction as F
from itertools import product
import random
random.seed(1)
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def inv(a): return (a[0],-a[1])
def U():
    p,q=random.randint(-9,9),random.randint(1,9); d=p*p+q*q
    return (F(p*p-q*q,d),F(2*p*q,d))
z=(F(1),F(0)); neg=lambda a:(-a[0],-a[1])
def C(s,i,j,a):   # question a, cell i -> recorder j; R z = a
    t=dict(s)
    for v in s:
        if v>>i&1:
            w=v^(1<<j)
            t[v]=mul(a,s[w]) if v==1<<i else mul(inv(a),s[w]) if w==1<<i else s[w]
    return t
# R into label e_i, R^T out of it (to e_i+e_j); other labels are only exchanged
def par(x): return bin(x).count('1')&1
def nums(s,n):    # the state: all blocks N_f
    out=[]
    for f in range(1,2**n):
        vs=[v for v in range(1,2**n) if par(f&v)]
        for idx in product((0,1),repeat=len(vs)):
            x=F(1)
            for v,k in zip(vs,idx): x*=s[v][k]
            out.append(x)
    return out
def prod_state(us):
    n=len(us); s={v:z for v in range(1,2**n)}
    for i,u in enumerate(us): s[1<<i]=u
    return s
rnd=lambda n:{v:U() for v in range(1,2**n)}
ok=lambda s,t,n: nums(s,n)==nums(t,n)
for _ in range(20):
    a,b,y,x=U(),U(),U(),U()
    for n in (2,3):
        us=[U() for _ in range(n)]
        A=prod_state([a]+us[1:]); Ap=prod_state([neg(a)]+us[1:]); Apr=prod_state([neg(a),neg(us[1])]+us[2:])
        assert ok(C(A,0,1,a),A,n) and ok(C(Ap,0,1,a),Apr,n)          # b, c from every start, no blank
        s=rnd(n); assert C(C(s,0,1,a),0,1,a)==s                       # undoable
    # free turn made of contacts: cell0 by th, cell1 by -th, hidden vector untouched
    s=rnd(2); d=U()
    t=C(s,1,0,d); t=C(t,0,1,a); t=C(t,0,1,b); t=C(t,1,0,d)
    th=mul(b,inv(a))
    assert t=={1:mul(th,s[1]),2:mul(inv(th),s[2]),3:s[3]}
print('b,c,undo, turn from four contacts ok')
i_=(F(0),F(1)); 
q=lambda s:{1:mul(i_,s[1]),2:mul(inv(i_),s[2]),3:s[3]}
y=U(); assert mul(i_,mul(i_,y))==neg(y); print('quarter turn twice = reversal ok')
# generic linear independence: products don't span (8 of 12 traceless pair numbers)
def rank(M,p=2**31-1):
    M=[[int(x.numerator)*pow(x.denominator,-1,p)%p for x in r] for r in M]; r=0
    for c in range(len(M[0])):
        k=next((i for i in range(r,len(M)) if M[i][c]),None)
        if k is None: continue
        M[r],M[k]=M[k],M[r]; iv=pow(M[r][c],-1,p); M[r]=[x*iv%p for x in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c]: g=M[i][c]; M[i]=[(u-g*w)%p for u,w in zip(M[i],M[r])]
        r+=1
    return r
print('rank incl. norm: products',rank([nums(prod_state([U(),U()]),2)+[F(1)] for _ in range(30)]),'all',rank([nums(rnd(2),2)+[F(1)] for _ in range(30)]))
# random words on 3 cells: any word that returns products must act as identity
qs=[z,(F(0),F(1)),(F(3,5),F(4,5))]
gens=[(i,j,a) for i in range(3) for j in range(3) if i!=j for a in qs]
P=[prod_state([U(),U(),U()]) for _ in range(3)]; S=[rnd(3) for _ in range(2)]
# action of a word as (perm, factors): track on symbolic frames by composing
def act(word,s):
    for g in word: s=C(s,*g)
    return s
cnt=ret=0
ident=lambda w: all(ok(act(w,s),s,3) for s in S)
def key(w):  # exact law: permutation + unit factor per label
    mark={v:(v,z) for v in range(1,8)}
    for (i,j,a) in w:
        t=dict(mark)
        for v in mark:
            if v>>i&1:
                o,f=mark[v^(1<<j)]; t[v]=(o,mul(a if v==1<<i else inv(a) if v==(1<<i|1<<j) else z,f))
        mark=t
    return tuple(mark[v] for v in range(1,8))
def sgn(f): return f in (z,neg(z))
for L in range(4000):
    w=[random.choice(gens) for _ in range(random.randint(2,5))]
    w2=[random.choice(gens) for _ in range(random.randint(1,3))]
    for word in (w, w+w2+w[::-1]+w2[::-1], (w)*6, (w)*12):
        k=key(word)
        fixes=all(k[v-1][0]==v for v in (1,2,4))
        if fixes and all(sgn(x[1]) for x in k):
            r=all(ok(act(word,s),s,3) for s in P[:1])
            if r: ret+=1; assert ident(word)
    if ret>150: break
print('words returning products:',ret,'all act as identity on generic linked states')
