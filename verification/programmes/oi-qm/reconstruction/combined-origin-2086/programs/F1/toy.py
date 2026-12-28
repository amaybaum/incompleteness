# exact checks: toy bits (half knowledge of two hidden bits per cell) and the XOR lattice rule
import itertools as it, random
from fractions import Fraction as Fr
def sp(u,v,n): # u=(p bits low n, q bits high n)
    m=(1<<n)-1
    return bin((u&m)&(v>>n)).count('1')+bin((u>>n)&(v&m)).count('1')&1
dot=lambda f,x:bin(f&x).count('1')&1
def span(B):
    S={0}
    for b in B: S|={s^b for s in S}
    return frozenset(S)
def lagr(n):
    L={frozenset([0])}
    for _ in range(n):
        L={span(list(V)+[f]) for V in L for f in range(1,4**n) if f not in V and all(sp(f,v,n)==0 for v in V)}
    return L
def states(n):
    out=set()
    for V in lagr(n):
        for x0 in range(4**n):
            out.add(frozenset(x for x in range(4**n) if all(dot(v,x)==dot(v,x0) for v in V)))
    return out
S={n:states(n) for n in (1,2,3)}
print('extreme states', {n:len(S[n]) for n in S})
# linear maps as list of images of basis
def app(M,x):
    r=0
    for i,m in enumerate(M):
        if x>>i&1: r^=m
    return r
# n=2: bits p1=1,p2=2,q1=4,q2=8 ; contact: p1->p1+p2?, control reads q: q2+=q1, p1+=p2
def contact(n,i,j):
    M=[1<<k for k in range(2*n)]
    M[n+i]^=1<<(n+j)   # q_i feeds q_j
    M[j]^=1<<i         # p_j feeds p_i
    return M
def bad(n,i,j):
    M=[1<<k for k in range(2*n)]; M[n+i]^=1<<(n+j); return M
for n in (2,3):
    for i,j in it.permutations(range(n),2):
        for nm,C in (('contact',contact(n,i,j)),('control',bad(n,i,j))):
            ok=all(frozenset(app(C,x) for x in s) in S[n] for s in S[n])
            if (i,j)==(0,1) or ok!=(nm=='contact'): print(n,(i,j),nm,'keeps the states:',ok)
# conditional states: read functional f on cell 0, result b, rest is a mixture of allowed states: uniform on coset of W^perp, W isotropic
def cond_ok(n):
    for s in S[n]:
        for f in (1,1<<n,1|1<<n):
            for b in (0,1):
                T=[x for x in s if dot(f,x)==b]
                if not T: continue
                keep=[k for k in range(2*n) if k not in (0,n)]
                r=lambda x:sum((x>>k&1)<<t for t,k in enumerate(keep))
                D={}
                for x in T: D[r(x)]=D.get(r(x),0)+1
                if len(set(D.values()))!=1: return False
                P=set(D); m=n-1
                W=[g for g in range(4**m) if len({dot(g,x) for x in P})==1]
                if any(sp(g,h,m) for g in W for h in W): return False
                if len(P)*len(W)!=4**m: return False
    return True
print('state of the rest after a reading is allowed, n=2,3:',cond_ok(2),cond_ok(3))
# tables: record from x-sharp cell; characters
C=contact(2,0,1)
ch=lambda f,s: Fr(sum((-1)**dot(f,x) for x in s),len(s))
start=[s for s in S[2] if ch(1,s)==1 and ch(8,s)==1][0]   # cell sharp in p, recorder sharp in q
im=frozenset(app(C,x) for x in start)
one=[1,4,5]; two=[2,8,10]
print('table after recording',[[int(ch(a|b,im)) for b in two] for a in one],'sum of sizes',sum(abs(ch(a|b,im)) for a in one for b in two))
print('separate cells: max sum',max(sum(abs(ch(a|b,s)) for a in one for b in two) for s in S[2] if any(ch(a,s) for a in one)))
# XOR rule on lattice L^3: (prev p, cur q)->(q, p+Aq) keeps form
def rule(L,sym=True):
    N=L**3; idx=lambda x,y,z:(x%L)+L*(y%L)+L*L*(z%L)
    nb=[0]*N
    for x,y,z in it.product(range(L),repeat=3):
        ds=[(1,0,0),(0,1,0),(0,0,1)]+([(-1,0,0),(0,-1,0),(0,0,-1)] if sym else [])
        for d in ds: nb[idx(x,y,z)]^=1<<idx(x+d[0],y+d[1],z+d[2])
    m=(1<<N)-1
    def f(v):
        p,q=v&m,v>>N; r=0
        for i in range(N): r|=(bin(nb[i]&q).count('1')&1)<<i
        return q|((p^r)<<N)
    B=[f(1<<k) for k in range(2*N)]
    return all(sp(B[i],B[j],N)==(1 if abs(i-j)==N else 0) for i in range(2*N) for j in range(i))
print('XOR rule keeps the form, L=3,5:',rule(3),rule(5),' control (one-sided neighbours):',rule(3,False))
