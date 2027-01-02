"""World of settled answers with honest kicks ("two heaps").  Exact counts.
A body holds three signs x, y, z.  A contact for the letter Z between helper h and body b: h is half-turned about X if z_b = -, b is half-turned about Z if x_h = -.
A single question reads the sign and half-turns the body about the letter asked, by a fair coin.  Quarter turn: x' = y, y' = -x."""
import numpy as np, itertools as I
C=list(I.product((1,-1),repeat=3)); IX={c:i for i,c in enumerate(C)}
half=lambda c,a:tuple(v if i==a else -v for i,v in enumerate(c))
def perm(f,n):
    """a one-to-one act on n bodies as an index map"""
    P=np.zeros((8,)*n,int)
    for c in I.product(range(8),repeat=n): P[c]=np.ravel_multi_index([IX[x] for x in f([C[i] for i in c])],(8,)*n)
    return P.ravel()
class Act:
    def __init__(s,n): s.n=n
    def act(s,P,v): r=np.zeros_like(v); np.add.at(r,P,v); return r
n=3                     # 0 helper, 1, 2 bodies
def on(b,f): return perm(lambda c:[f(x) if i==b else x for i,x in enumerate(c)],n)
def contact(b,a=2):     # letter a (Z or X or Y); helper sure in Z, other letter X
    def f(c):
        c=list(c); h,k=c[0],c[b]
        c[0]=half(h,0) if k[a]<0 else h; c[b]=half(k,a) if h[0]<0 else k
        return c
    return perm(f,n)
G=np.array(list(I.product(range(8),repeat=n)))
val=lambda b,a:np.array([C[i][a] for i in G[:,b]])
A=Act(n)
def ask(b,a,s,v):       # twice the count, so that the coin stays a whole number
    w=v*(val(b,a)==s)[:,None]; return w+A.act(HT[b,a],w)
HT={(b,a):on(b,lambda c,a=a:half(c,a)) for b in range(n) for a in range(3)}
K={b:contact(b) for b in (1,2)}
v=np.eye(8**n,dtype=int)          # every single content as a start, all at once
eq=lambda a,b:(a==b).all()
k=lambda b,v:A.act(K[b],v)
S=(1,-1)
ok={}
ok['separate acts show no order']=all(eq(ask(b,a,s,k(3-b,v)),k(3-b,ask(b,a,s,v))) for b in (1,2) for a in range(3) for s in S) and all(eq(ask(b,a,s,ask(0,e,t,v)),ask(0,e,t,ask(b,a,s,v))) for b in (1,2) for a in range(3) for e in range(3) for s in S for t in S)
cnt=lambda w:w.sum(0)
ok['law of one contact, settled helper']=all(eq(cnt(ask(b,2,a,ask(0,2,d,k(b,u)))),(2*cnt(ask(b,2,a,u)) if d==c*a else 0*cnt(u))) for b in (1,2) for c in S for u in [v*(val(0,2)==c)[:,None]] for a in S for d in S)
ok['contact spares the other letter of the helper']=all(eq(ask(0,0,e,k(b,v)),k(b,ask(0,0,e,v))) for b in (1,2) for e in S)
ok['helper settled there: nothing, or a half turn']=all(eq(k(b,u),u if e==1 else A.act(HT[b,2],u)) for b in (1,2) for e in S for u in [ask(0,0,e,v)])
ka=lambda b,a,v:A.act(contact(b,a),v)
ok['both faces for each letter X, Y, Z, settled helper used or fresh']=all(eq(cnt(ask(b,a,s,ask(0,2,d,ka(b,a,u)))),(2*cnt(ask(b,a,s,u)) if d==c*s else 0*cnt(u))) for a in range(3) for b in (1,2) for c in S for u in [v*(val(0,2)==c)[:,None]] for s in S for d in S) and all(eq(ask(0,0,e,ka(b,a,v)),ka(b,a,u)) and eq(ka(b,a,u),u if e==1 else A.act(HT[b,a],u)) for a in range(3) for b in (1,2) for e in S for u in [ask(0,0,e,v)])
def cmp(a,c,v):         # comparison of letter a with a fresh helper (Z sure, x fair, handedness fair); helper read and dropped
    f=np.zeros_like(v)  # v: law of bodies 1, 2 with helper index 0; spread the helper over its four contents with z=+
    w=v.reshape(8,64,-1).sum(0); t=np.zeros((8,64,w.shape[1]),int)
    for i,x in enumerate(C):
        if x[2]==1: t[i]=w
    t=t.reshape(512,-1)
    for b in (1,2): t=A.act(contact(b,a),t)
    t=t*(val(0,2)==c)[:,None]; w=t.reshape(8,64,-1).sum(0); r=np.zeros((8,64,w.shape[1]),int); r[0]=w; return r.reshape(512,-1)
base=np.zeros((512,64),int); base[np.arange(64),np.arange(64)]=1     # all contents of bodies 1, 2
pr=lambda a:val(1,a)*val(2,a)
ok['sum rule for every start, linked and sorted']=all(eq(cnt(cmp(a,c,cmp(d,e,base))),4*cnt(cmp(d,e,base)*(pr(a)==c)[:,None])) for a in range(3) for d in range(3) for c in S for e in S)
ok['gentle to the fitting products']=all(eq(cnt(sum(cmp(d,e,base) for e in S)*(pr(a)==c)[:,None]),4*cnt(base*(pr(a)==c)[:,None])) for a in range(3) for d in range(3) for c in S)
for x,y in ok.items(): print(f'{x}: {y}')
# one body: later answers depend on three averages only
def one(mu,a,s):
    w=[mu[i]*(C[i][a]==s) for i in range(8)]; r=[0]*8
    for i in range(8): r[i]+=w[i]; r[IX[half(C[i],a)]]+=w[i]
    return r
avg=lambda mu:tuple(sum(m*C[i][a] for i,m in enumerate(mu)) for a in range(3))
E=np.eye(8,dtype=int)
print('one body: size and averages after a reading depend on the three averages before only:',all((sum(one(E[i],a,s)),avg(one(E[i],a,s)))==((2,tuple(2*s*(j==a) for j in range(3))) if C[i][a]==s else (0,(0,0,0))) for i in range(8) for a in range(3) for s in S))
hand=[int(np.prod(c)) for c in C]
R=[int(h==1) for h in hand]; L=[int(h==-1) for h in hand]
print('the two heaps, one body: averages',avg(R),avg(L),'(alike for every one-body plan; never separable by one-body acts that start fair: readings keep the handedness, a quarter turn reverses it:',all(np.prod((c[1],-c[0],c[2]))==-np.prod(c) for c in C),')')
rel=lambda g:[int(hand[i]*hand[j]==g) for i in range(8) for j in range(8)]
tab=lambda m:[sum(w*([1]+list(C[i]))[a]*([1]+list(C[j]))[b] for w,(i,j) in zip(m,I.product(range(8),repeat=2))) for a in range(4) for b in range(4)]
print('two bodies of equal / of opposite handedness: same table of all single answers:',tab(rel(1))==tab(rel(-1)),'; product XX.YY.ZZ: + always / - always')
X=[int(C[i][0]==1 and C[j][0]==1) for i in range(8) for j in range(8)]
print('two fresh bodies, both X sure: product + in',sum(w*(hand[i]*hand[j]==1) for w,(i,j) in zip(X,I.product(range(8),repeat=2))),'of',sum(X),'contents')
