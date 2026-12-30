# resting media, no periodicity: exists finite S within w-box such that in BOTH contents every S-cell flip changes >=1 neighbour (open edge)?
import sys,itertools,time
from q3 import *
w=int(sys.argv[1]);sec=5
def go(mask):
    s=S.__new__(S);s.K=[k for k in range(7) if mask>>k&1];s.F=[mask>>k&1 for k in range(7)]
    s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K]);s.n=1;s.cl=[[1]]
    win=list(itertools.product(range(w),repeat=3));W=set(win)
    r1=W|{addv(c,e) for c in win for e in N6};r2=r1|{addv(c,e) for c in r1 for e in N6}
    r3=r2|{addv(c,e) for c in r2 for e in N6}
    A={c:s.nv() for c in r3};B={c:s.nv() if c in W else A[c] for c in r3}
    for c in r2:
        s.eqF(-1,[A[addv(c,e)] for e in N6])
        if c in r1: s.eqF(-1,[B[addv(c,e)] for e in N6])
    D={c:s.xor(A[c],B[c]) for c in win};s.cl.append(list(D.values()))
    for V in (A,B):
        for q in win:
            ys=[]
            for e in N6:
                p=addv(q,e);y=s.nv();s.eqF(y,[-V[q] if addv(p,f)==q else V[addv(p,f)] for f in N6]);ys.append(y)
            s.cl.append([-D[q]]+ys)
    with Cadical153(bootstrap_with=s.cl) as so:
        r=so.solve()
        if not r: return 'UNSAT',None
        M=set(x for x in so.get_model() if x>0);return 'SAT',[c for c in win if D[c] in M or -D[c] in M and 0]
t0=time.time()
for m in range(128):
    r=sum(1<<(6-k) for k in range(7) if m>>k&1)
    if m>r: continue
    x=go(m);print([k for k in range(7) if m>>k&1],m,x[0],len(x[1]) if x[1] else '','%.1f'%(time.time()-t0),flush=True)
