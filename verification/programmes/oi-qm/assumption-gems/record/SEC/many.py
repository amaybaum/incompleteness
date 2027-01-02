"""K={0,2} and mirror K={4,6}: explicit resting medium. Own simulator (different formula from verify.py): full arrays not used, set-based, endless.
(1) n stores along the diagonal, all 2^n contents rest; every flip of every store cell in random/all contents; (2) second flip g ticks later (all pairs)."""
import itertools,sys
def zero0(x,y,z):  # zeros belonging to one store at the origin
    if (x,y,z) in CORE: return True
    if x<=-1: return (y,z) in ((0,1),(1,0),(2,1))
    if y<=-1: return (x,z) in ((0,1),(2,1),(1,0))
    if z<=-1: return (x,y) in ((0,1),(1,0),(2,1))
    return False
CORE={(0,1,2),(1,0,2),(0,2,1),(1,2,0),(2,0,1),(2,1,0),(1,1,1)}
Q=[(1,0,0),(0,1,0),(0,0,1)];E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
G=int(sys.argv[1]);N=int(sys.argv[2])
def med(c): return 0 if any(zero0(c[0]-k*G,c[1]-k*G,c[2]-k*G) for k in range(N)) else 1
def cells(k): return [tuple(v+k*G for v in q) for q in Q]
import functools;med=functools.lru_cache(None)(med)
nbs=lambda p:[(p[0]+a,p[1]+b,p[2]+c) for a,b,c in E]
def world(bits): 
    fl={q for k in range(N) if bits[k] for q in cells(k)};return lambda c:med(c)^(c in fl)
for mir in (0,1):
    K={0,2} if not mir else {4,6}
    ok=rest=tot=0;R=range(-4,G*(N-1)+6)
    for bits in itertools.product((0,1),repeat=N):
        W=world(bits);w=(lambda c:1-W(c)) if mir else W
        near=[c for c in itertools.product(R,repeat=3)] if bits in((0,)*N,(1,)*N) else {p for k in range(N) for q in cells(k) for p in nbs(q)}
        rest+=all(sum(w(q) for q in nbs(p)) not in K for p in near)
        def step(D,par):
            c={p for d in D if (sum(d))%2==par for p in nbs(d)}
            return D^{p for p in c if sum(w(q)^(q in D) for q in nbs(p)) in K}   # medium rests, so flips = damage changes
        for k in range(N):
            for q in cells(k):
                D={q};par=sum(q)%2;wrong=0;S={x for j in range(N) for x in cells(j)}
                for t in range(12+4*G*N):
                    D=step(D,(par+t)%2)
                    if t>=1: wrong+=bool(D&S)
                far=len(D)==4 and all(min(d)<-6 for d in D);tot+=1;ok+=(not wrong) and far
    print('K',K,'stores',N,'spacing',G,'contents that rest',rest,'of',2**N,'| flips repaired from tick 2 on, 4 damaged cells far away:',ok,'of',tot)
if N==1:
    K={0,2};w=None
    for g in range(1,9):
        good=0;n=0
        for b in (0,1):
            W=world((b,))
            for q in Q:
                for r in Q:
                    D={q}
                    for t in range(60):
                        if t==g: D^={r}
                        c={p for d in D if (sum(d)+t)%2==1 for p in nbs(d)}
                        D=D^{p for p in c if sum(W(x)^(x in D) for x in nbs(p)) in K}
                        if t>=g+30 and D&set(Q): break
                    else: good+=all(min(d)<-6 for d in D)
                    n+=1
        print('second flip',g,'ticks after the first:',good,'of',n,'end right with all damage gone')
