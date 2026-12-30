# as design.py, but the medium is eventually periodic (period per) along all six directions; pulses may run along any axis direction. Resting medium.
import sys,itertools,time,json,os,resource
from q3 import *
from design import adj
X,x_,Y,y_,Z,z_=N6
SQ=[(-1,-1,0),(1,-1,0),(1,1,0),(-1,1,0)];SD=[(0,-1,0),(1,0,0),(0,1,0),(-1,0,0)]
R4=[(1,0,0),(0,1,0),(-1,0,0),(0,-1,0)];RD=[(1,1,0),(-1,1,0),(-1,-1,0),(1,-1,0)]
C3=[(1,0,0),(0,1,0),(0,0,1)];CD=[(1,1,0),(1,0,1),(0,1,1)]
OPT={'sq_out':(SQ,SD,(y_,X,Y,x_)),'sq_ud':(SQ,SD,(Z,z_,Z,z_)),'sq_mix':(SQ,SD,(Z,X,Z,x_)),'sq_mix2':(SQ,SD,(Z,X,z_,x_)),
 'r4_pin':(R4,RD,(X,Y,x_,y_)),'r4_mix':(R4,RD,(Z,Y,z_,y_)),'r4_mix2':(R4,RD,(X,Z,x_,z_)),
 'c3_sym':(C3,CD,(z_,y_,x_)),'c3_out':(C3,CD,(X,Z,Y)),'c3_mix':(C3,CD,(z_,X,Y))}
def go(mask,name,z1=2,per=2):
    s=S.__new__(S);s.K=[k for k in range(7) if mask>>k&1];s.F=[mask>>k&1 for k in range(7)]
    s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K]);s.n=1;s.cl=[[1]]
    Q,DD,dirs=OPT[name];A={}
    def r(z):
        while z>z1+per-1: z-=per
        while z<-z1-per+1: z+=per
        return z
    def a(c):
        k=(r(c[0]),r(c[1]),r(c[2]))
        if k not in A: A[k]=s.nv()
        return A[k]
    QS=set(Q);b=lambda c:-a(c) if c in QS else a(c)
    w=z1+per; seen=set()
    def con(val,lits):
        k=(val,tuple(sorted(lits)))
        if k in seen: return
        seen.add(k);s.eqF(val,lits)
    for p in itertools.product(range(-w,w+1),repeat=3): con(-1,[a(addv(p,e)) for e in N6])
    for p in {addv(c,e) for c in Q for e in N6}: con(-1,[b(addv(p,e)) for e in N6])
    KT=z1+2*per+4
    for V in (a,b):
        for q in Q:
            now={q};old=set();ds=[(d,v) for d,v in zip(DD,dirs) if adj(d,q)]
            for u in range(KT):
                if u==0: fl={d for d,_ in ds}
                else: fl={tuple(d[j]+u*v[j] for j in range(3)) for d,v in ds}|({q} if u==1 else {tuple(d[j]+(u-2)*v[j] for j in range(3)) for d,v in ds})
                cand={addv(c,e) for c in now for e in N6}
                if not fl<=cand: return 'BADPRED',None
                for p in cand: con(1 if p in fl else -1,[-V(c) if c in now else V(c) for c in (addv(p,e) for e in N6)])
                old,now=now,old^fl
    with Cadical153(bootstrap_with=s.cl) as so:
        if not so.solve(): return 'UNSAT',None
        M=set(x for x in so.get_model() if x>0)
        return 'FOUND',dict(mask=mask,K=s.K,name=name,z1=z1,per=per,Q=Q,DD=DD,dirs=dirs,ones=sorted(k for k in A if A[k] in M))
if __name__=='__main__':
    t0=time.time();ms=[m for m in range(1,127) if m<=sum(1<<(6-k) for k in range(7) if m>>k&1)]
    # cheap necessary filter: 101 or 010 pattern around an unflipped N, i.e. N not in K with N-1 or N+1 in K, is implied by solver; monotone and affine rules skipped
    skip={1,3,7,15,31,63,42,85,127}
    if sys.argv[1]!='all': ms=[int(x) for x in sys.argv[1].split(',')]
    i,n=map(int,sys.argv[2].split('/'));names=sys.argv[3].split(',') if len(sys.argv)>3 else list(OPT)
    for m in [m for m in ms if m not in skip][i::n]:
        out=[]
        for nm in names:
            r_,d=go(m,nm);out.append(r_[0])
            if d: json.dump(d,open('d2_%d_%s.json'%(m,nm),'w'))
        print([k for k in range(7) if m>>k&1],m,''.join(out),'%.1f'%(time.time()-t0),flush=True)
