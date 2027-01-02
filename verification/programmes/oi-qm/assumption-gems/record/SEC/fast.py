# FAST REPAIR, local and relaxed: at one moment A and B differ in a nonempty finite set U of cells of one parity (inside a w-box); no other cell is told apart
# (every p not in U behaves alike in A and B). Demand: after any single flip in U the flipped cell, and no other cell of that parity, is changed at its next update.
# Media, period T, later fate: no demand (so UNSAT holds for every medium and every T).
import resource,os
from q3 import *
def go(mask,w,par=0):
    s=S.__new__(S);s.K=[k for k in range(7) if mask>>k&1];s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K]);s.n=1;s.cl=[[1]]
    win=[c for c in itertools.product(range(w),repeat=3) if sum(c)%2==par]
    A={};B={};N={};mk=lambda M,c:M.setdefault(c,None) or M.__setitem__(c,s.nv()) or M[c]
    a=lambda c:mk(A,c)
    b=lambda c:mk(B,c) if c in ws else a(c)
    ws=set(win);v=lambda c:mk(N,c)
    ps={addv(c,e) for c in win for e in N6};f={}
    for p in ps:
        y=s.nv();f[p]=y;s.eqF(y,[a(addv(p,e)) for e in N6]);s.eqF(y,[b(addv(p,e)) for e in N6])
    qs={addv(p,e) for p in ps for e in N6};g={}
    for q in qs: g[q]=s.nv();s.eqF(g[q],[v(addv(q,e)) for e in N6])
    D={c:s.xor(a(c),b(c)) for c in win};s.cl.append(list(D.values()))
    for V in (a,b):
        for q in win:
            ch={}
            for e in N6:
                p=addv(q,e);y=s.nv();s.eqF(y,[-V(c) if c==q else V(c) for c in (addv(p,h) for h in N6)]);ch[p]=s.xor(y,f[p])
            for r in {addv(p,e) for p in ch for e in N6}:
                y=s.nv();s.eqF(y,[s.xor(v(c),ch[c]) if c in ch else v(c) for c in (addv(r,h) for h in N6)])
                z=s.xor(y,g[r]);s.cl.append([-D[q],z if r==q else -z])
    with Cadical153(bootstrap_with=s.cl) as so:
        if not so.solve(): return 'UNSAT',None
        M=set(x for x in so.get_model() if x>0);return 'SAT',[c for c in win if D[c] in M]
if __name__=='__main__':
    w=int(sys.argv[1]);lim=int(sys.argv[2]);i,n=map(int,sys.argv[3].split('/'))
    ms=[m for m in range(128) if m<=sum(1<<(6-k) for k in range(7) if m>>k&1)] if len(sys.argv)<5 else [int(x) for x in sys.argv[4].split(',')]
    for m in ms[i::n]:
        t0=time.time();pid=os.fork()
        if pid==0:
            resource.setrlimit(resource.RLIMIT_CPU,(lim,lim));r,d=go(m,w);print(m,[k for k in range(7) if m>>k&1],'w',w,r,len(d) if d else '',d if d and len(d)<9 else '','%.1fs'%(time.time()-t0),flush=True);os._exit(0)
        _,st=os.waitpid(pid,0)
        if st: print(m,[k for k in range(7) if m>>k&1],'w',w,'no answer',flush=True)
