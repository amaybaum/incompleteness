# q3.py T Kmask tube(wxh cols) P Pz H ticks margin seconds : store of two contents, crystal medium, damage confined to tube along z
import sys,itertools,time,random,json,os
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'../py'))
from pysat.solvers import Cadical153
N6=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
def addv(p,e): return (p[0]+e[0],p[1]+e[1],p[2]+e[2])
def runs(vals):
    r=[];
    for v in sorted(vals):
        if r and r[-1][1]==v-1: r[-1][1]=v
        else: r.append([v,v])
    return r
def pat(vals): # clauses (index sets) forbidding n in vals
    out=[]
    for lo,hi in runs(vals):
        for I in itertools.combinations(range(6),lo):
            for J in itertools.combinations([i for i in range(6) if i not in I],6-hi): out.append((I,J))
    return out
class S:
    def __init__(s,T,mask,wx,wy,P,Pz,H,KT,r0,mind=3,seed=1):
        s.T=T;s.K=[k for k in range(7) if mask>>k&1];s.F=[mask>>k&1 for k in range(7)]
        s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K])
        s.wx,s.wy,s.P,s.Pz,s.H,s.KT,s.r0=wx,wy,P,Pz,H,KT,r0
        s.n=1;s.cl=[[1]];s.seed=seed
        s.build(mind)
    def nv(s): s.n+=1;return s.n
    def eqF(s,y,xs): # y <-> F(count xs)
        c=s.cl
        for I,J in s.on: c.append([y]+[-xs[i] for i in I]+[xs[j] for j in J])
        for I,J in s.off: c.append([-y]+[-xs[i] for i in I]+[xs[j] for j in J])
    def xor(s,a,b):
        if a==-1: return b
        if b==-1: return a
        z=s.nv();s.cl.extend([[-z,a,b],[-z,-a,-b],[z,-a,b],[z,a,-b]]);return z
    def tube(s,c): return 0<=c[0]<s.wx and 0<=c[1]<s.wy
    def m(s,c): return (c[0]%s.P,c[1]%s.P,c[2]%s.Pz)
    def W(s,c): return s.tube(c) and 0<=c[2]<s.H
    def bg(s,k,c,t):
        t%=s.T
        if k and s.W(c): return s.B[t][c]
        return s.A[t][s.m(c)]
    def bf(s,k,c,t):
        if s.T==1: return -1
        t%=s.T
        return s.fB[t].get(c) or s.fA[t][s.m(c)] if k else s.fA[t][s.m(c)]
    def build(s,mind):
        P,Pz=s.P,s.Pz;cells=[(x,y,z) for x in range(P) for y in range(P) for z in range(Pz)]
        win=[(x,y,z) for x in range(s.wx) for y in range(s.wy) for z in range(s.H)]
        s.win=win
        s.A=[{c:s.nv() for c in cells}];s.B=[{c:s.nv() for c in win}];s.fA=[];s.fB=[]
        ring=set(win)|{addv(c,e) for c in win for e in N6}
        for t in range(s.T):
            fa={};na=dict(s.A[t]);fb={};nb=dict(s.B[t])
            for c in cells:
                if s.T>1 and (sum(c)+t)%2==0: continue
                y=-1 if s.T==1 else s.nv();fa[c]=y
                s.eqF(y,[s.A[t][s.m(addv(c,e))] for e in N6])
                if s.T>1: na[c]=s.xor(s.A[t][c],y)
            s.fA.append(fa)
            for c in ring:
                if s.T>1 and (sum(c)+t)%2==0: continue
                w=s.W(c)
                y=-1 if s.T==1 else (s.nv() if w else fa[s.m(c)]);
                if w: fb[c]=y
                s.eqF(y,[s.bg(1,addv(c,e),t) for e in N6])
                if s.T>1 and w: nb[c]=s.xor(s.B[t][c],y)
            s.fB.append(fb)
            if s.T>1: 
                if t<s.T-1: s.A.append(na);s.B.append(nb)
                else:
                    for X,Y in ((na,s.A[0]),(nb,s.B[0])):
                        for c in X: s.cl.extend([[-X[c],Y[c]],[X[c],-Y[c]]])
        s.D=[{c:s.xor(s.A[t][s.m(c)],s.B[t][c]) for c in win} for t in range(s.T)]
        s.cl.append([s.D[t][c] for t in range(s.T) for c in win])
        s.U={}
        for c in win:
            if s.T==1: s.U[c]=s.D[0][c]
            else:
                u=s.nv();s.U[c]=u
                for t in range(s.T): s.cl.append([-s.D[t][c],u])
                s.cl.append([-u]+[s.D[t][c] for t in range(s.T)])
        s.flips=[(k,c,t) for k in (0,1) for c in win for t in range(s.T if s.T>1 else 1) if s.T==1 or (sum(c)+t)%2==0]
        s.neednow=False
    def case(s,k,q,tf):
        g=s.U[q];now={q:s.nv()};old={}   # damage active only if U(q)
        s.cl.extend([[-now[q],g],[now[q],-g]])
        for u in range(s.KT):
            t=tf+u;y={c:s.xor(s.bg(k,c,t),x) for c,x in now.items()}
            new=dict(old)
            for p in {addv(c,e) for c in now for e in N6}:
                nb=[y.get(addv(p,e)) or s.bg(k,addv(p,e),t) for e in N6]
                f0=s.bf(k,p,t)
                if not s.tube(p): s.eqF(f0,nb);continue
                f1=s.nv();s.eqF(f1,nb);z=s.xor(f1,f0)
                new[p]=s.xor(z,old[p]) if p in old else z
            old,now=now,new
            if u>=s.KT-2:
                for c,x in now.items():
                    if -s.r0<=c[2]<s.H+s.r0: s.cl.append([-x])
    def check(s,M,k,q,tf):
        if s.U[q] not in M: return True
        val=lambda l:(l in M) if l>0 else (-l not in M)
        now={q};old=set()
        for u in range(s.KT):
            t=tf+u;new=set(old)
            for p in {addv(c,e) for c in now for e in N6}:
                a=b=0
                for e in N6:
                    c=addv(p,e);v=val(s.bg(k,c,t));a+=v;b+=v^(c in now)
                if s.F[a]!=s.F[b]:
                    if not s.tube(p): return False
                    new^={p}
            old,now=now,new
            if u>=s.KT-2 and any(-s.r0<=c[2]<s.H+s.r0 for c in now): return False
        return True
    def solve(s,sec):
        random.seed(s.seed);TL=time.time()+sec;done=0;use=[]
        from threading import Timer
        with Cadical153() as so:
            while 1:
                for c in s.cl[done:]: so.add_clause(c)
                done=len(s.cl)
                if time.time()>TL: return 'noanswer %d'%len(use),None
                if not so.solve(): return 'UNSAT flips=%d'%len(use),None
                M=set(x for x in so.get_model() if x>0)
                bad=[p for p in s.flips if not s.check(M,*p)]
                if not bad:
                    val=lambda l:(l in M) if l>0 else (-l not in M)
                    d=dict(T=s.T,K=s.K,P=s.P,Pz=s.Pz,tube=[s.wx,s.wy],H=s.H,
                      A=[[c for c in s.A[t] if val(s.A[t][c])] for t in range(s.T)],D=[[c for c in s.win if val(s.D[t][c])] for t in range(s.T)])
                    return 'FOUND',d
                b=random.choice(bad);use.append(b);s.case(*b)
if __name__=='__main__':
    T=int(sys.argv[1]);masks=sys.argv[2];wx,wy,P,Pz,H,KT,r0=map(int,sys.argv[3].split(','));sec=float(sys.argv[4])
    if masks=='all':
        ms=[]
        for m in range(1,127):
            r=sum(1<<(6-k) for k in range(7) if m>>k&1)
            if m<=r: ms.append(m)
        i,n=map(int,sys.argv[5].split('/'));ms=ms[i::n]
    else: ms=[int(x) for x in masks.split(',')]
    for m in ms:
        t0=time.time();r,d=S(T,m,wx,wy,P,Pz,H,KT,r0).solve(sec)
        print(T,sys.argv[3],'K=',[k for k in range(7) if m>>k&1],m,r,'%.1fs'%(time.time()-t0),flush=True)
        if d: json.dump(d,open('hit_T%d_%d_%s.json'%(T,m,sys.argv[3].replace(',','_')),'w'));print('  D',d['D'],flush=True)
