# relax.py cols H KT r0 lim masks... : RESTING medium, damage confined to tube; outer neighbours = free static bits, no demand on them (relaxed => UNSAT covers every resting medium)
# masks 'cand' i/n : the non-monotone classes with open1 SAT.   needs: every flip of a differing cell, both contents, gone from window +-r0 at the last two ticks
import sys,os,itertools,time,json,resource
from q3 import *
def cand():
    out=[]
    for l in open('open1.log'):
        if ' SAT ' in l and l[0]=='[': out.append(int(l.split(']')[1].split()[0]))
    return out
def go(mask,cols,H,KT,r0):
    s=S.__new__(S);s.K=[k for k in range(7) if mask>>k&1];s.F=[mask>>k&1 for k in range(7)]
    s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K]);s.n=1;s.cl=[[1]]
    C=set(cols);tube=lambda c:(c[0],c[1]) in C;W=lambda c:tube(c) and 0<=c[2]<H
    A={};B={}
    def a(c):
        if c not in A: A[c]=s.nv()
        return A[c]
    def b(c):
        if not W(c): return a(c)
        if c not in B: B[c]=s.nv()
        return B[c]
    win=[(x,y,z) for x,y in cols for z in range(H)]
    for x,y in cols:
        for z in range(-KT-1,H+KT+2):
            c=(x,y,z);s.eqF(-1,[a(addv(c,e)) for e in N6])
            if -1<=z<=H: s.eqF(-1,[b(addv(c,e)) for e in N6])
    D={c:s.xor(a(c),b(c)) for c in win};s.cl.append(list(D.values()))
    for V in (a,b):
        for q in win:
            now={q:D[q]};old={}
            for u in range(KT):
                y={c:s.xor(V(c),x) for c,x in now.items()};new=dict(old)
                for p in {addv(c,e) for c in now for e in N6}:
                    if not tube(p): continue
                    f=s.nv();s.eqF(f,[y.get(addv(p,e)) or V(addv(p,e)) for e in N6])
                    new[p]=s.xor(f,old[p]) if p in old else f
                old,now=now,new
                if u>=KT-2:
                    for c,x in now.items():
                        if -r0<=c[2]<H+r0: s.cl.append([-x])
    with Cadical153(bootstrap_with=s.cl) as so:
        if not so.solve(): return 'UNSAT',None
        M=set(x for x in so.get_model() if x>0);v=lambda l:(l in M) if l>0 else (-l not in M)
        return 'SAT',dict(mask=mask,cols=cols,H=H,A=[c for c in A if v(A[c])],zero=[c for c in A if not v(A[c])],D=[c for c in win if v(D[c])])
if __name__=='__main__':
    cols=[tuple(map(int,x)) for x in sys.argv[1].split(',')];H,KT,r0,lim=map(int,sys.argv[2:6])
    ms=cand() if sys.argv[6]=='cand' else [int(x) for x in sys.argv[6].split(',')]
    i,n=map(int,sys.argv[7].split('/')) if len(sys.argv)>7 else (0,1)
    for m in ms[i::n]:
        t0=time.time();pid=os.fork()
        if pid==0:
            resource.setrlimit(resource.RLIMIT_CPU,(lim,lim))
            r,d=go(m,cols,H,KT,r0);print(sys.argv[1:6],[k for k in range(7) if m>>k&1],m,r,'%.1fs'%(time.time()-t0),flush=True)
            if d: json.dump(d,open('rel_%d_%s_%d_%d.json'%(m,sys.argv[1].replace(',','_'),H,KT),'w'));print('   D',d['D'],flush=True)
            os._exit(0)
        _,st=os.waitpid(pid,0)
        if st: print(sys.argv[1:6],[k for k in range(7) if m>>k&1],m,'no answer',flush=True)
