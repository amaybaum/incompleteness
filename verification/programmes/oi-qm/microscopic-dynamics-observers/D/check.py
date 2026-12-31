"""Independent local enumerations and finite-support cross-checks. Python stdlib only."""
from itertools import combinations, product, permutations
from collections import Counter
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def neg(x): return tuple(-a for a in x)
def axes(d): return [tuple(s*int(i==j) for j in range(d))
                     for i in range(d) for s in (1,-1)]
def plus(P,Q,sgn=1,q=5):
    out={x:(P.get(x,0)+sgn*Q.get(x,0))%q for x in set(P)|set(Q)}
    return {x:b for x,b in out.items() if b}
def shift(P,e): return {add(x,e):a for x,a in P.items()}
def step5(P,d,mutate=False,deflt=0):
    E=axes(d)
    table={():0,(1,):0,(2,):1,(3,):0,(4,):2,(1,2):3,(1,1):0,
           (1,3):1,(3,3):0,(1,)*(2*d-2)+(2,):0,(1,1)+(3,)*(2*d-2):4}
    if mutate: table[2,]=0
    out={}
    for x in {add(y,e) for y in P for e in E}:
        w=tuple(sorted(P[add(x,e)] for e in E if add(x,e) in P))
        if (b:=table.get(w,deflt)): out[x]=b
    return out
def nonlinear_check(d):
    E=axes(d)
    O=(0,)*d
    e=E[0]
    W={O:2, **{v:1 for v in E[2:]}}
    P={**W,**shift(W,neg(e))}
    Q={O:4,e:1,neg(e):1,**{v:3 for v in E[2:]}}
    assert step5({O:2},d)=={v:1 for v in E}
    assert step5({O:1},d)=={}
    assert step5(P,d,True)!=plus(Q,shift(Q,neg(e)))
    for b in range(5):
        assert step5(P,d,deflt=b)==plus(Q,shift(Q,neg(e)))
        assert step5(Q,d,deflt=b)==plus(P,shift(P,e))
        prev,curr=shift(Q,neg(e)),P
        for t in range(20):
            prev,curr=curr,plus(step5(curr,d,deflt=b),prev,-1)
        assert curr==shift(P,tuple(10*s for s in e))
        assert prev==shift(Q,tuple(9*s for s in e))
    return d,len(P),len(Q)
def line(a,b,op='or'):
    f={'or':lambda u,v:u|v,'xor':lambda u,v:u^v,'and':lambda u,v:u&v,
       'zero':lambda u,v:False}[op]
    C={i+j for i in b for j in [-1,1]}
    return b, a^{i for i in C if f(i-1 in b,i+1 in b)}
def charges(a,b):
    isolated=sum(i-1 not in y and i+1 not in y for x,y in [(a,b),(b,a)] for i in x)
    return tuple(isolated+sum(i-j in a for i in b) for j in (1,-1))
def line_checks():
    good=bad=0
    for bits in product(range(4), repeat=6):
        a,b=[{i for i,h in enumerate(bits) if h&m} for m in [1,2]]
        K=charges(a,b)
        assert .5*(len(a)+len(b))<=sum(K)<=2*(len(a)+len(b))
        assert K==charges(*line(a,b))
        good+=1
        if K!=charges(*line(a,b,'xor')): bad+=1
    assert bad>0
    assert line(set(),{0})==({0},{-1,1})
    for op in ['or','xor','and','zero']:
        read=[]
        for R,L in product(range(2),repeat=2):
            a=({-3} if R else set())|({3} if L else set())
            b=({-2} if R else set())|({2} if L else set())
            hist=[]
            for t in range(11):
                if t in [9,10]: hist.append(tuple(int(j in a|b) for j in [-5,5]))
                if op=='or' and R==L==1 and t in [3,4]: assert a|b=={0}
                a,b=line(a,b,op)
            read.append(hist)
        if op=='or':
            assert all(x==[(int(n==3),)*2]*2 for n,x in enumerate(read))
        if op=='xor': assert not any(sum(v) for r in read for v in r)
    return good,bad
if __name__=='__main__':
    print('line states and wrong-gate charge failures', line_checks())
    for d in range(2,8): print('scalar d sizes P Q',nonlinear_check(d))
def momentum(B,d):
    E=axes(d)
    return tuple(sum(E[v][k] for v in B) for k in range(d))
def transform(B,g): return frozenset(g[i] for i in B)
def col(B,d):
    n={i for i in range(2*d) if (i in B)==(i^1 in B)}
    return B^n if len(B&n)*2==len(n) else B
def symmetry_count(d):
    # Enumerate possible image of an orbit representative by intersecting all
    # constraints from the finite signed permutation group and raw sums.
    U=set(range(2*d))
    states={frozenset(t) for k in range(2*d+1) for t in combinations(U,k)}
    mul={B:(len(B),momentum(B,d)) for B in states}
    G=[tuple(2*p[v//2]+(v%2 ^ s[v//2]) for v in range(2*d))
       for p in permutations(range(d)) for s in product(range(2),repeat=d)]
    pending=states.copy()
    count=1
    reps=0
    while pending:
        B=next(iter(pending))
        orb={transform(B,g) for g in G}
        stabilizer=[g for g in G if transform(B,g)==B]
        assert len(orb)*len(stabilizer)==len(G)
        pending.difference_update(orb)
        images={D for D in states if mul[B]==mul[D] and
                all(transform(D,g)==D for g in stabilizer)}
        assert images=={B,col(B,d)}
        count*=len(images)
        reps+=1
    for B in states:
        assert col(col(B,d),d)==B and mul[B]==mul[col(B,d)]
    assert col(frozenset({0}),d)==frozenset({0})
    if d>=3: assert col(frozenset({0,1}),d)==frozenset({0,1})
    if d==3: assert col(frozenset({0,1,2}),d)==frozenset({2,4,5})
    return d,len(states),reps,count,sum(col(B,d)!=B for B in states)
def gas(Z,d):
    E=axes(d)
    out={}
    for x,S in Z.items():
        for v in col(S,d):
            out.setdefault(add(x,E[v]),set()).add(v)
    return out
def gas_check():
    d=3
    E=axes(d)
    for w in product([0,1],repeat=3):
        Z={tuple(-5*u for u in E[v]):{v} for v,b in enumerate(w) if b}
        for t in range(15):
            assert sum((x[k]-t*E[v][k])**2 for x,B in Z.items()
                       for v in B for k in range(3))==25*sum(w)
            if t in (9,10):
                for i in (4,5):
                    W={tuple(u*s for u in E[i]) for s in [4,5]}
                    assert bool(W&set(Z))==all(w)
            Z=gas(Z,3)
    for w in product([0,1],repeat=3):
        logical=int(sum(w)>=2)
        assert tuple([logical]*3)==((0,0,0) if sum(w)<=1 else (1,1,1))
    return 8
def encounter(d,odd):
    E=axes(d)
    O=(0,)*d
    e=E[0]
    W={O:2, **{v:1 for v in E[2:]}}
    P={**W,**shift(W,neg(e))}
    Q={O:4,e:1,neg(e):1,**{v:3 for v in E[2:]}}
    def left(t):
        return shift(P if t%2==0 else Q,tuple((t//2-3)*s for s in e))
    def right(t):
        return {(odd-x[0],*x[1:]):a for x,a in left(t).items()}
    def free(t): return plus(left(t),right(t))
    assert not (set(left(0))&set(right(0)))
    prev,curr=free(-1),free(0)
    for t in range(1,21):
        prev,curr=curr,plus(step5(curr,d),prev,-1)
        if t==4: assert curr==free(t)
    return d,odd,len(prev),len(curr),prev==free(19) and curr==free(20)
if __name__=='__main__':
    for d in range(1,5): print('channel d words orbits laws changed_words',symmetry_count(d))
    print('gas records input cases',gas_check())
    for d in [2,3]:
        for odd in [0,1]: print('encounter d offset final masses free',encounter(d,odd))
