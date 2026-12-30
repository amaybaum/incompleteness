# RESTING medium with full cube symmetry about the origin, eventually periodic (period 2) in every coordinate; store = any union of orbits in |c|<=rU.
# Every flip of a differing cell, both contents: box |c|<=rB undamaged at the last two of KT ticks. Damage may go anywhere. K=99 resting = K={2,3,4} with every cell flipping each time (T=4).
import os,resource
from q3 import *
import functools
def go(mask,rU,KT,rB,z1,per=2):
    s=S.__new__(S);s.K=[k for k in range(7) if mask>>k&1];s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K]);s.n=1;s.cl=[[1]]
    def red(v):
        v=abs(v)
        while v>z1+per: v-=per
        return v
    key=lambda c:tuple(sorted(map(red,c)));A={};Bd={}
    raw=lambda c:tuple(sorted(map(abs,c)))
    def a(c):
        k=key(c)
        if k not in A: A[k]=s.nv()
        return A[k]
    def b(c):
        if max(map(abs,c))>rU: return a(c)
        k=raw(c)
        if k not in Bd: Bd[k]=s.nv()
        return Bd[k]
    seen=set()
    def con(V,p):
        l=tuple(sorted(V(addv(p,e)) for e in N6))
        if l not in seen: seen.add(l);s.eqF(-1,l)
    w=z1+per+1
    for p in itertools.combinations_with_replacement(range(w+1),3): con(a,p);con(b,p)
    reps=list(itertools.combinations_with_replacement(range(rU+1),3))
    D={q:s.xor(a(q),b(q)) for q in reps};s.cl.append(list(D.values()))
    G=[(pm,sg) for pm in itertools.permutations(range(3)) for sg in itertools.product((1,-1),repeat=3)]
    ap=lambda g,c:tuple(g[1][i]*c[g[0][i]] for i in range(3))
    for V in (a,b):
        for q in reps:
            st=[g for g in G if ap(g,q)==q];can=functools.lru_cache(None)(lambda c:min(ap(g,c) for g in st))
            now={q:D[q]};old={}
            for u in range(KT):
                new=dict(old);ps={can(addv(c,e)) for c in now for e in N6}
                # all neighbours of orbit reps suffice up to symmetry
                for p in ps:
                    f=s.nv();s.eqF(f,[s.xor(V(c),now[can(c)]) if can(c) in now else V(c) for c in (addv(p,e) for e in N6)])
                    new[p]=s.xor(f,old[p]) if p in old else f
                old,now=now,new
                if u>=KT-2:
                    for c,x in now.items():
                        if max(map(abs,c))<=rB: s.cl.append([-x])
    with Cadical153(bootstrap_with=s.cl) as so:
        if not so.solve(): return 'UNSAT %d'%len(s.cl),None
        M=set(x for x in so.get_model() if x>0);v=lambda l:(l in M) if l>0 else (-l not in M)
        return 'FOUND',dict(mask=mask,z1=z1,rU=rU,KT=KT,A=[(k,int(v(A[k]))) for k in A],B=[(k,int(v(Bd[k]))) for k in Bd],D=[q for q in reps if v(D[q])])
if __name__=='__main__':
    rU,KT,rB,z1,lim=map(int,sys.argv[1:6])
    for m in map(int,sys.argv[6].split(',')):
        t0=time.time();pid=os.fork()
        if pid==0:
            resource.setrlimit(resource.RLIMIT_CPU,(lim,lim));r,d=go(m,rU,KT,rB,z1);print(sys.argv[1:5],m,[k for k in range(7) if m>>k&1],r,d['D'] if d else '','%.1fs'%(time.time()-t0),flush=True)
            if d: json.dump(d,open('sym_%d_%d_%d.json'%(m,rU,KT),'w'))
            os._exit(0)
        _,stt=os.waitpid(pid,0)
        if stt: print(sys.argv[1:5],m,[k for k in range(7) if m>>k&1],'no answer',flush=True)
