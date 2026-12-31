"""Universal depth theorem by CEGAR.  Content: ARBITRARY data in the whole octant x,y,z<=0 (both slices).  Outside the octant: free to choose.
Target cell c=(-i,-j,-k).  Question: is there a content such that c has the same history up to tick T for every outside?
UNSAT => every cell with distances i,j,k from three faces of ANY finite box, with ANY content, has its history changed by some outside by tick T.
par = tick parity at which c is updated (0: c stands on slice 0; 1: slice 1).  usage: octant.py i j k par T [limit s [file of outsides made by ls]]   needs CADICAL"""
import os,sys,random,subprocess,itertools,time
CAD=os.environ.get("CADICAL","cadical")
def nb(p):
    x,y,z=p; return ((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1))
TT={}
def primes(k0,m):
    "clauses for t <-> 2<=k0+sum<=4 with m free inputs: list of (pos idx, neg idx, tsign)"
    if (k0,m) in TT: return TT[k0,m]
    out=[]
    for z in range(m+1):                                  # z zeros and w ones known, minimal, forcing the value
        for w in range(m+1-z):
            lo,hi=k0+w,k0+m-z
            val=None
            if lo>=2 and hi<=4: val=1
            elif hi<=1 or lo>=5: val=0
            if val is None: continue
            def forced(z,w):
                if z<0 or w<0: return False
                lo,hi=k0+w,k0+m-z; return (lo>=2 and hi<=4) if val else (hi<=1 or lo>=5)
            if forced(z-1,w) or forced(z,w-1): continue
            for Z in itertools.combinations(range(m),z):
                for O in itertools.combinations([i for i in range(m) if i not in Z],w): out.append((Z,O,val))
    TT[k0,m]=out; return out
class Enc:
    def __init__(s): s.H={}; s.n=1; s.cl=["1 0\n"]; s.k=1
    def new(s): s.n+=1; return s.n
    def add(s,c): s.cl.append(" ".join(map(str,c))+" 0\n"); s.k+=1
def hist(E,start,c,par,T):
    "symbolic history of c; start(p)-> literal (1 = true, -1 = false)"
    X={}
    def val(t,p):
        if t<2: return start(t,p)
        k=(t,p)
        if k in X: return X[k]
        old=val(t-2,p); ns=[val(t-1,q) for q in nb(p)]
        fr=[a for a in ns if abs(a)!=1]; k0=sum(a==1 for a in ns); m=len(fr)
        if k0>=2 and k0+m<=4: r=-old
        elif k0+m<=1 or k0>=5: r=old
        else:
            key=(k0,)+tuple(sorted(fr)); tv=E.H.get(key)          # equal sub-histories are shared between the copies
            if tv is None:
                tv=E.H[key]=E.new()
                for Z,O,v in primes(k0,m): E.add([fr[i] for i in Z]+[-fr[i] for i in O]+[tv if v else -tv])
            if old==1: r=-tv
            elif old==-1: r=tv
            elif (old,tv) in E.H: r=E.H[old,tv]
            else:
                r=E.H[old,tv]=E.new(); E.add([-r,old,tv]);E.add([-r,-old,-tv]);E.add([r,-old,tv]);E.add([r,old,-tv])
        X[k]=r; return r
    return [val(t,c) for t in range(2+par,T+1,2)]
def solve(E,tl,tag):
    f='tmp_%d_%s.cnf'%(os.getpid(),tag)
    with open(f,'w') as h: h.write("p cnf %d %d\n"%(E.n,E.k)); h.writelines(E.cl)
    r=subprocess.run([CAD,'-q','-t',str(int(tl)),f],capture_output=True,text=True).stdout; os.remove(f)
    if 's UNSAT' in r: return False
    if 's SAT' not in r: return None
    return set(int(w) for l in r.splitlines() if l[0]=='v' for w in l[2:].split())
def load(fn,T,c):
    R=range(-T-1,T+2); pos={}
    for x in R:
        for y in R:
            for z in R:
                if abs(x)+abs(y)+abs(z)<=T+1: pos[x+c[0],y+c[1],z+c[2]]=len(pos)
    return [(lambda l:lambda t,p:l[pos[p]]=='1')(l.strip()) for l in open(fn)]
def dump(fn,outs,T,c):
    R=range(-T-1,T+2); cone=[(x+c[0],y+c[1],z+c[2]) for x in R for y in R for z in R if abs(x)+abs(y)+abs(z)<=T+1]
    with open(fn,'w') as h:
        for o in outs: h.write(''.join('1' if min(p)<=0 and max(p)<=0 or False else str(int(o((sum(p)-sum(c)+PAR[0])%2,p))) for p in cone)+'\n')
PAR=[0]
def run(i,j,k,par,T,limit=600,seed=0,verbose=True,pre=None,save=None):
    c=(-i,-j,-k); inb=lambda p:p[0]<=0 and p[1]<=0 and p[2]<=0; rnd=random.Random(seed); t0=time.time()
    E=Enc(); C={}
    d=lambda p:sum(abs(a-b) for a,b in zip(p,c))
    def cv(t,p):
        if (t,p) not in C: C[t,p]=E.new()
        return C[t,p]
    refs=None; outs=[]
    PAR[0]=par
    def addout(o):
        nonlocal refs
        h=hist(E,lambda t,p: cv(t,p) if inb(p) else (1 if o(t,p) else -1),c,par,T)
        if refs is None: refs=h
        else:
            for a,b in zip(refs,h):
                if abs(a)==1 and abs(b)==1:
                    if a!=b: E.add([-1])
                else: E.add([-a,b]);E.add([a,-b])
        outs.append(o)
        if save and len(outs)>len0 and (len(outs)-len0)%5==0: dump(save,outs,T,c)
    len0=len(open(pre).readlines()) if pre else 0
    if pre:
        for o in load(pre,T,c): addout(o)
    else: addout(lambda t,p:0); addout(lambda t,p:1)
    for v in range(0 if pre else 4):
        q=rnd.random(); s=rnd.randrange(10**9); addout((lambda s:lambda t,p:random.Random(hash((s,t,p))).random()<.5)(s))
    it=0; recent=[]
    while True:
        left=limit-(time.time()-t0)
        if left<1: return 'open',len(outs),time.time()-t0,None
        m=solve(E,left,'c')
        if m is False: return 'UNSAT',len(outs),time.time()-t0,None
        if m is None: return 'open',len(outs),time.time()-t0,None
        x={kk:(v in m) for kk,v in C.items()}
        # look for an outside that changes the history of c for this content, if possible for the last contents as well
        recent.append(x); w=None
        for m in (8,3,1):
            G=Enc(); O={}; dead=False
            if m>len(recent) and m>1: continue
            for y in recent[-m:]:
                def st(t,p):
                    if inb(p): return 1 if y.get((t,p),False) else -1
                    if (t,p) not in O: O[t,p]=G.new()
                    return O[t,p]
                h=hist(G,st,c,par,T); z=hist(G,lambda t,p:(1 if y.get((t,p),False) else -1) if inb(p) else -1,c,par,T)
                if any(abs(a)==1 and a!=b for a,b in zip(h,z)): continue
                G.add([a if b==-1 else -a for a,b in zip(h,z) if abs(a)!=1])
            left=limit-(time.time()-t0); w=solve(G,max(left,1) if m==1 else 4,'o')
            if w: break
        if w is None: return 'open',len(outs),time.time()-t0,None
        if w is False: return 'SAT',len(outs),time.time()-t0,x
        D={kk:(v in w) for kk,v in O.items()}; s=rnd.randrange(10**9)
        addout((lambda D,s:lambda t,p:D.get((t,p),False))(D,s)); it+=1
        if verbose and it%20==0: print('  ',it,'outsides %.0fs'%(time.time()-t0),flush=True)
if __name__=='__main__':
    sys.setrecursionlimit(10000)
    i,j,k,par=map(int,sys.argv[1:5]); L=float(sys.argv[6]) if len(sys.argv)>6 else 100
    save=sys.argv[8] if len(sys.argv)>8 else None
    pre=sys.argv[7] if len(sys.argv)>7 else None
    for T in range(int(sys.argv[5]),40,2):
        r,n,s,x=run(i,j,k,par,T,L,pre=pre,save=save); print('depth',(i,j,k),'par',par,'T',T,r,'outsides',n,'%.1fs'%s,flush=True)
        if r=='SAT' : print('   ones in the content:',[kk for kk,v in sorted(x.items()) if v][:14])
        if r!='SAT' or pre: break
