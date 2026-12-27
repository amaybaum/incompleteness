# exact: toy bits (x,z) in F2^2; n cells = tuples; state of knowledge = set of hidden states, all equally likely
from itertools import permutations, product
from fractions import Fraction as F
P=[(0,0),(0,1),(1,0),(1,1)]
Q={'X':lambda s:s[0],'Z':lambda s:s[1],'Y':lambda s:s[0]^s[1]}
sharp={frozenset(s for s in P if q(s)==v):(n,v) for n,q in Q.items() for v in (0,1)}
def num(perm):   # action on the three numbers: axis -> (axis, sign)
    r={}
    for n in Q:
        for v in (0,1):
            im=frozenset(perm[s] for s in P if Q[n](s)==v); r[n,v]=sharp[im]
    return r
perms=[dict(zip(P,p)) for p in permutations(P)]
ident=[p for p in perms if all(num(p)[k]==k for k in num(p))]
print("4. one-cell laws that do nothing visible to a free cell:",len(ident),"(the identity:",ident==[{s:s for s in P}],")")
for n,t in (('X',(0,1)),('Z',(1,0)),('Y',(1,1))):
    S={s:(s[0]^t[0],s[1]^t[1]) for s in P}
    roots=[p for p in perms if all(p[p[s]]==S[s] for s in P)]
    print("6. half turn about",n,": one-to-one square roots",len(roots),"; keeping the answer to",n,":",sum(num(p)[n,0]==(n,0) for p in roots),"; mapping it to its opposite:",sum(num(p)[n,0]==(n,1) for p in roots))
def one(p,c): return lambda s: s[:c]+(p[s[c]],)+s[c+1:]
def cnot(a,b):
    def f(s):
        s=[list(u) for u in s]; s[b][0]^=s[a][0]; s[a][1]^=s[b][1]; return tuple(map(tuple,s))
    return f
sh={s:(s[0],s[0]^s[1]) for s in P}; sw={s:(s[1],s[0]) for s in P}
def orbit(n):
    gens=[one(p,c) for c in range(n) for p in (sh,sw,{s:(s[0]^1,s[1]) for s in P})]+[cnot(a,a+1) for a in range(n-1)]
    H=list(product(P,repeat=n)); tab=[{s:g(s) for s in H} for g in gens]
    st=frozenset(s for s in H if all(u[0]==0 for u in s)); seen={st}; q=[st]
    while q:
        a=q.pop()
        for g in tab:
            b=frozenset(g[s] for s in a)
            if b not in seen: seen.add(b); q.append(b)
    return seen
two=orbit(2); three=orbit(3)
prod2={frozenset(product(a,b)) for a in sharp for b in sharp}
print("pure states: pair",len(two),"of them products",len(two&prod2),"; triple",len(three))
# 3
bad=0
for s in three:
    for c in range(3):
        m=frozenset(u[c] for u in s)
        if len(m)==2:
            rest={u[:c]+u[c+1:] for u in s}
            if len(rest)*2!=len(s) or frozenset(rest) not in two: bad+=1
print("3. triples with a sharp cell that is linked to the rest:",bad)
# 5
bad=0
for s in three:
    for c in range(3):
        for q in Q.values():
            for v in (0,1):
                k=[u for u in s if q(u[c])==v]
                if not k: continue
                cnt={}
                for u in k: r=u[:c]+u[c+1:]; cnt[r]=cnt.get(r,0)+1
                if len(set(cnt.values()))!=1 or frozenset(cnt) not in two: bad+=1
print("5. pair states given a result on the third cell that aren't ordinary pair states:",bad)
# 2
g=cnot(0,1); ok=True
for n,q in Q.items():
    p=next(p for p in perms if num(p)[n,0]==('X',0)); ip={b:a for a,b in p.items()}
    f=lambda s:one(ip,0)(g(one(p,0)(s)))
    H=list(product(P,repeat=2))
    ok&=all(f(f(s))==s and q(f(s)[0])==q(s[0]) for s in H)
    out=lambda v,b:sorted(f((a,y))[1] for a in P if q(a)==v for y in b)
    X0=[(0,0),(0,1)];Z0=[(0,0),(1,0)];Z1=[(0,1),(1,1)]
    ok&=not set(out(0,X0))&set(out(1,X0)) and out(0,Z0)==out(1,Z0)
    ok&=all(f((a,y))[0]==a for a in P for y in Z0)
    ok&=all(Q[m](f((a,y))[0])==Q[m](a)^(m!=n) for m in Q for a in P for y in Z1)
print("2. contact for each of X,Y,Z: undoable, answer kept, perfect record / none, off = nothing, reversed off = half turn:",ok)
# sign
s=frozenset(u for u in product(P,repeat=2) if u[0]==u[1])
E=lambda n:F(sum((-1)**(Q[n](u[0])^Q[n](u[1])) for u in s),len(s))
print("linked pair: <XX>,<ZZ>,<YY> =",E('X'),E('Z'),E('Y'),"product +1; quantum bits: product -1")
# covert world: cell (x,z,w), S_X: z+1,w+x ; S_Z: x+1 ; contact reads w
def SX(s): return (s[0],s[1]^1,s[2]^s[0])
def SZ(s): return (s[0]^1,s[1],s[2])
H=list(product((0,1),repeat=3)); L={s:SX(SZ(SX(SZ(s)))) for s in H}
print("covert world: S_X S_Z S_X S_Z on (x,z):",all(L[s][:2]==s[:2] for s in H)," on hidden w: flips always:",all(L[s][2]!=s[2] for s in H))
