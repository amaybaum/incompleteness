# quarter digit on the pointer: offsets F_i(own history, label) in Z4, record = floor(half of the total). Offset bit C = w1+w2+u1*u2.
import itertools,sys,time
from pysat.solvers import Cadical153
from quarter import mul,comm
def build(T,tests,n=2):
    vid={}; cl=[]; 
    def new():
        vid[len(vid),'aux']=len(vid)+1; return len(vid)
    def var(k):
        if k not in vid: vid[k]=len(vid)+1
        return vid[k]
    def xor2(a,b):
        c=new(); cl.extend([[-a,-b,-c],[a,b,-c],[a,-b,c],[-a,b,c]]); return c
    CC={}
    def C(h,p):
        k=(h,p)
        if k not in CC:
            on=[i for i in range(n) if p[i]]
            v=None
            for i in on: w=var(('w',i,h[i],p[i])); v=w if v is None else xor2(v,w)
            if len(on)==2:
                a,b=[var(('u',i,h[i],p[i])) for i in on]; c=new(); cl.extend([[-a,-b,c],[a,-c],[b,-c]]); v=xor2(v,c)
            CC[k]=v
        return CC[k]
    seenq=set()
    def rec(seq,group,Cs):
        if len(seq)==T: return
        h=tuple(tuple(q[i] for q in seq if q[i]) for i in range(n))
        for p in tests:
            c=C(h,p); t=len(seq)
            if p in group:
                s,m=group[p]; L=tuple(sorted([c]+[Cs[j] for j in range(t) if m>>j&1]))
                if (L,s) not in seenq:
                    seenq.add((L,s)); v=L[0]
                    for x in L[1:]: v=xor2(v,x)
                    cl.append([v if s else -v])
                g2=group
            else:
                g2={q:x for q,x in group.items() if comm(p,q)}
                for q,(s,m) in list(g2.items()):
                    l,ph=mul((q,2*s),(p,0)); g2[l]=(ph//2,m^(1<<t))
            rec(seq+(p,),g2,Cs+[c])
    rec((),{(0,)*n:(0,0)},[])
    return vid,cl
if __name__=='__main__':
    all2=[p for p in itertools.product(range(4),repeat=2) if any(p)]; w2=[p for p in all2 if all(p)]
    for name,t in (('joint only',w2),('all',all2)):
        for T in (3,4):
            a=time.time(); vid,cl=build(T,t); s=Cadical153(bootstrap_with=cl); print(name,T,s.solve(),len(vid),len(cl),round(time.time()-a,1),flush=True)
