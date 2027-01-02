import itertools, random
F=[list(map(int,l.split())) for l in open("found3.txt")]
sw=lambda q:(q&3)*4+q//4; h=[0,2,1,3]
def orb(T):
    g=[lambda q:h[q//4]*4+(q&3),lambda q:(q//4)*4+h[q&3],lambda q:T[q],lambda q:sw(T[sw(q)])]
    s={frozenset((4,8,12))};st=list(s)
    while st:
        m=st.pop()
        for f in g:
            r=frozenset(f(q) for q in m)
            if r not in s: s.add(r); st.append(r)
    return s
L={frozenset((4*a,b,4*a+b)) for a in(1,2,3) for b in(1,2,3)}
c={}
for v in F:
    if v[0]!=1: continue
    T=[0]+[abs(x) for x in v[7:]]; k=("quantum" if v[2] else "ordinary","no-sum rule kept" if v[4] else "not kept","x,p,y of ONE cell can come into one table:",bool(orb(T)&L)); c[k]=c.get(k,0)+1
print(c)
# two-question cell: averages (a,b), a,b in {1,x,p}; same class, both turn directions trivial
Q=[(a,b) for a in range(3) for b in range(3) if (a,b)!=(0,0)]; t=[0,2,1]; lines=[((a,0),(0,b),(a,b)) for a in(1,2) for b in(1,2)]
n=0;z=0
rest=[q for q in Q if q not in((1,0),(0,1),(1,1))]
for p in itertools.permutations(rest):
  for s in itertools.product((1,-1),repeat=5):
    T={(1,0):((1,0),1),(1,1):((0,1),1),(0,1):((1,1),1)}; T.update({q:(r,e) for q,r,e in zip(rest,p,s)})
    T2={(b,a):((r[1],r[0]),e) for (a,b),(r,e) in T.items()}
    G=[{q:((t[q[0]],q[1]),1) for q in Q},{q:((q[0],t[q[1]]),1) for q in Q},T,T2]
    seen=set();st=[]
    for l in lines: x=(frozenset(l),1);seen.add(x);st.append(x)
    ok=True
    while st and ok:
        m,e=st.pop()
        for l in lines:
            k=len(m&set(l))
            if k==2 or(k==3 and e<0): ok=False
        for g in G:
            e2=e
            for q in m: e2*=g[q][1]
            x=(frozenset(g[q][0] for q in m),e2)
            if x not in seen: seen.add(x);st.append(x)
    if ok: n+=1; z+=T[(0,2)]==((0,2),1) and T[(2,2)]==((2,0),1) and T[(2,0)]==((2,2),1)
print("two-question cells: contacts passing",n,"with Z1",z)
# ordinary world with three independent digits per cell: Z1 on digits, reversible, no table L
def copy(s,i,j): s=[list(c) for c in s]; s[j][0]^=s[i][0]; s[i][1]^=s[j][1]; return tuple(map(tuple,s))
C=list(itertools.product(itertools.product((0,1),repeat=3),repeat=2))
print("three-digit world: one-to-one",len({copy(s,0,1) for s in C})==64)
# two starts equal in all separate questions, different afterwards
def tab(M): return {(a,b):sum(p*(-1)**((s[0][a-1] if a else 0)+(s[1][b-1] if b else 0)) for s,p in M.items()) for a in range(4) for b in range(4)}
A={s:1/32 for s in C if (s[0][0]+s[0][2]+s[1][0])%2==0}; B={s:1/32 for s in C if (s[0][0]+s[0][2]+s[1][0])%2==1}
im=lambda M:{copy(s,0,1):p for s,p in M.items()}
print("equal tables before",tab(A)==tab(B),"| after",tab(im(A))==tab(im(B)),"| y1 with x2 after:",tab(im(A))[3,1],tab(im(B))[3,1])
