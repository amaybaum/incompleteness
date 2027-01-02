"""Shield search.  Content c of an n-box (one parity half-world, n odd, centre cell in the middle).  Is there a c such that the centre has the same history up to tick T
under each of K outsides?  UNSAT = every content of that box is penetrated by one of these K outsides within T ticks.  Needs CADICAL."""
import os,sys,random,subprocess,itertools,time
CAD=os.environ.get("CADICAL","cadical")
def ob(kind,seed,s,p):
    x,y,z=p
    if kind=='0': return 0
    if kind=='1': return 1
    if kind=='s': return (x+y+s//2+seed)%2
    if kind=='h': return 1 if (seed>>((x>0)+2*(y>0)+4*(z>0)))&1 else 0        # constant on octants
    return random.Random(hash((seed,s,p))).getrandbits(1)
def nb(p):
    x,y,z=p; return [(x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)]
SUM=[(sum(b),b) for b in itertools.product((0,1),repeat=6)]
def solve(n,T,outs,tl=60):
    h=n//2; cnt=[0]; cl=[]
    def new(): cnt[0]+=1; return cnt[0]
    one=new(); cl.append((one,)); C={}
    inb=lambda p:max(map(abs,p))<=h
    for s in (0,1):
        for p in itertools.product(range(-h,h+1),repeat=3):
            if (s+sum(p))%2==0: C[s,p]=new()
    # half-world: cells with (tick + x+y+z) even carry the new value at that tick
    cent=[]
    for kind,seed in outs:
        X={}
        def start(s,p): return C[s,p] if inb(p) else (one if ob(kind,seed,s,p) else -one)
        def val(t,p):
            if t<2: return start(t,p)
            k=(t,p)
            if k in X: return X[k]
            old=val(t-2,p); ns=[val(t-1,q) for q in nb(p)]
            g=[(1 if a==one else 0) for a in ns if abs(a)==one]; fr=[a for a in ns if abs(a)!=one]; k0=sum(g)
            res={1 if 2<=k0+sum(b)<=4 else 0 for b in itertools.product((0,1),repeat=len(fr))}
            if len(res)==1: tv=one if res=={1} else -one
            else:
                tv=new()
                for b in itertools.product((0,1),repeat=len(fr)):
                    v=1 if 2<=k0+sum(b)<=4 else 0
                    cl.append(tuple(-a if x else a for a,x in zip(fr,b))+((tv if v else -tv),))
            if tv==-one: r=old
            elif tv==one: r=-old
            elif abs(old)==one: r=tv if old==-one else -tv
            else:
                r=new(); cl.extend([(-r,old,tv),(-r,-old,-tv),(r,-old,tv),(r,old,-tv)])
            X[k]=r; return r
        sys.setrecursionlimit(10000)
        H=[]
        for t in range(2,T+1):
            for p in ([(0,0,0)] if t%2==0 else []): H.append(val(t,p))
        cent.append(H)
    for H in cent[1:]:
        for a,b in zip(cent[0],H): cl.append((-a,b)); cl.append((a,-b))
    s="p cnf %d %d\n"%(cnt[0],len(cl))+"".join(" ".join(map(str,c))+" 0\n" for c in cl)
    f='shield_%d.cnf'%os.getpid(); open(f,'w').write(s)
    r=subprocess.run([CAD,'-q','-t',str(tl),f],capture_output=True,text=True).stdout; os.remove(f)
    if 's UNSAT' in r: return 'UNSAT',None
    if 's SAT' not in r: return 'timeout',None
    m=set(int(w) for l in r.splitlines() if l[0]=='v' for w in l[2:].split())
    return 'SAT',{k:int(v in m) for k,v in C.items()}
def simulate(n,c,T,kind,seed):
    """second evaluation of a content: plain set-free run on the cone; returns history of the centre (even ticks)"""
    h=n//2; g=lambda s,p:c[s,p] if max(map(abs,p))<=h else ob(kind,seed,s,p)
    pts=[p for p in itertools.product(range(-T-1,T+2),repeat=3) if sum(map(abs,p))<=T+1]
    A={p:g(0,p) for p in pts if sum(p)%2==0}; B={p:g(1,p) for p in pts if sum(p)%2}
    out=[A[0,0,0]]
    for t in range(2,T+1):
        N={p:v^(2<=sum(B[q] for q in nb(p))<=4) for p,v in A.items() if sum(map(abs,p))<=T+1-t}
        A,B=B,N
        if t%2==0: out.append(int(N[0,0,0]))
    return out
if __name__=='__main__':
    n=int(sys.argv[1]); K=int(sys.argv[2]); tl=int(sys.argv[3])
    outs=[('0',0),('1',0),('s',0),('s',1)]+[('h',s) for s in (1,2,4,8,16,32,64,128,254,253,251,247,239,223,191,127)]
    outs=outs[:K]
    for T in map(int,sys.argv[4:]):
        t0=time.time(); r,c=solve(n,T,outs,tl); print('box',n,'T',T,'outsides',len(outs),r,'%.1fs'%(time.time()-t0),flush=True)
        if r=='UNSAT': break
