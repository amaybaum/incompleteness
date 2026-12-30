# hand-made idea: store cells q (static, differ in A and B), detectors d (common neighbours of two q), each detector sends one pulse up/down a line. RESTING medium, T=1.
# lateral period P; vertically: periodic (period per) above z1 and below -z1. Everything local, so exact on the unlimited lattice.
import sys,itertools,time,json
from q3 import *
SH={'ring4':([(1,0,0),(0,1,0),(-1,0,0),(0,-1,0)],[(1,1,0),(-1,1,0),(-1,-1,0),(1,-1,0)]),
    'corner3':([(1,0,0),(0,1,0),(0,0,1)],[(1,1,0),(1,0,1),(0,1,1)])}
def adj(a,b): return sum(abs(x-y) for x,y in zip(a,b))==1
def go(mask,shape,dirs,P,z1=2,per=2):
    s=S.__new__(S);s.K=[k for k in range(7) if mask>>k&1];s.F=[mask>>k&1 for k in range(7)]
    s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K]);s.n=1;s.cl=[[1]]
    Q,DD=SH[shape];A={}
    def key(c):
        z=c[2]
        while z>z1+per-1: z-=per
        while z<-z1-per+1: z+=per
        return (c[0]%P,c[1]%P,z)
    def a(c):
        k=key(c)
        if k not in A: A[k]=s.nv()
        return A[k]
    a0=lambda c:a(c); QS=set(Q)
    b=lambda c:-a(c) if c in QS else a(c)
    for x in range(P):
        for y in range(P):
            for z in range(-z1-2*per,z1+2*per+1): s.eqF(-1,[a(addv((x,y,z),e)) for e in N6])
    for p in {addv(c,e) for c in Q for e in N6}: s.eqF(-1,[b(addv(p,e)) for e in N6])
    KT=2*z1+4*per+4;seen=set()
    for i,V in enumerate((a,b)):
        for q in Q:
            now={q};old=set();ds=[(d,v) for d,v in zip(DD,dirs) if adj(d,q)]
            for u in range(KT):
                # predicted cells that flip in this step
                if u==0: fl={d for d,_ in ds}
                else:
                    fl={tuple(d[j]+u*v[j] for j in range(3)) for d,v in ds}|(({q} if u==1 else {tuple(d[j]+(u-2)*v[j] for j in range(3)) for d,v in ds}))
                cand={addv(c,e) for c in now for e in N6}
                if not fl<=cand: return 'BADPRED',None
                for p in cand:
                    nb=[addv(p,e) for e in N6];lits=[-V(c) if c in now else V(c) for c in nb]
                    k=(p in fl,tuple(sorted(lits)))
                    if k in seen: continue
                    seen.add(k);s.eqF(1 if p in fl else -1,lits)
                old,now=now,old^fl
    with Cadical153(bootstrap_with=s.cl) as so:
        if not so.solve(): return 'UNSAT',None
        M=set(x for x in so.get_model() if x>0)
        return 'FOUND',dict(mask=mask,K=s.K,shape=shape,dirs=dirs,P=P,z1=z1,per=per,Q=Q,ones=sorted(k for k in A if A[k] in M))
if __name__=='__main__':
    U,Dn=(0,0,1),(0,0,-1)
    opts=[('ring4',(U,U,U,U)),('ring4',(U,Dn,U,Dn)),('ring4',(U,U,Dn,Dn)),('corner3',(Dn,U,U)),('corner3',(Dn,U,(-1,0,0)))]
    Ps=[int(x) for x in sys.argv[1].split(',')];t0=time.time()
    ms=[m for m in range(1,127) if m<=sum(1<<(6-k) for k in range(7) if m>>k&1)] if len(sys.argv)<3 else [int(x) for x in sys.argv[2].split(',')]
    for m in ms:
        out=[]
        for (sh,di) in opts[:4]:
            for P in Ps:
                r,d=go(m,sh,di,P);out.append(r[0])
                if d: json.dump(d,open('des_%d_%s_%d_%d.json'%(m,sh,opts.index((sh,di)),P),'w'))
        if 'F' in out or m%8==1: print([k for k in range(7) if m>>k&1],m,''.join(out),'%.1f'%(time.time()-t0),flush=True)
