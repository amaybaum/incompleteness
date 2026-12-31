"""search: ENDLESS readers without downward echo.  Window N x N x (2H+1), clock of T ticks (even).  World 0: no signal, T-periodic, only leaving trains outside the window.
 World 1: one signal in the centre column in this period; equal to world 0 in the last two slices (so periods can be chained for any word).
 Below the window: worlds 0 and 1 equal except for the arriving signal (option 'echo' drops this: control), nothing leaves downwards in the lane and its four neighbours.
 Reading: some cell off the lane differs inside the window.   usage: per.py N H T [echo]     needs CADICAL"""
import itertools, os, subprocess, sys, json
N,H,T=map(int,sys.argv[1:4]); opt=sys.argv[4:]; mid=N//2; echo='echo' in opt; sat_cl=[]
f=lambda v:(lambda p,k:p>k or k>=p+3)(v[0]+v[1],sum(v[2:]))
def primes(val):
    cur={v for v in itertools.product((0,1),repeat=6) if f(v)==val}; out=set()
    while cur:
        nx=set(); used=set()
        for c in cur:
            for i in range(6):
                if c[i]!=2:
                    d=c[:i]+(1-c[i],)+c[i+1:]
                    if d in cur: nx.add(c[:i]+(2,)+c[i+1:]); used|={c,d}
        out|=cur-used; cur=nx
    return out
P1,P0=primes(True),primes(False); nv=1; cl=[(1,)]
def new():
    global nv; nv+=1; return nv
memo={}
def tog(v):
    k=(tuple(sorted(v[:2])),tuple(sorted(v[2:])))
    if k in memo: return memo[k]
    g=new(); memo[k]=g
    for S,s in ((P1,1),(P0,-1)):
        for c in S: cl.append(tuple((-v[i] if c[i] else v[i]) for i in range(6) if c[i]!=2)+(s*g,))
    return g
def law(o,n,v):                       # n = o xor tog(v)
    g=tog(v); cl.extend([(-o,-g,-n),(o,g,-n),(o,-g,n),(-o,g,n)])
def eq(a,b): cl.append((-a,b)); cl.append((a,-b))
R=range(N); Zs=range(-H,H+1)
X=[{(t,x,y,z):new() for t in range(T) for x in R for y in R for z in Zs} for _ in (0,1)]
near={(mid,mid),(mid+1,mid),(mid-1,mid),(mid,mid+1),(mid,mid-1)}
def val(w,t,x,y,z):
    if not (0<=x<N and 0<=y<N): return -1
    if t<0 or t>=T: w=0; t%=T            # the neighbouring periods look like world 0 at the borders (forced below)
    if abs(z)<=H: return X[w][t,x,y,z]
    if z>H: return val(w,t-(z-H),x,y,H)
    k=-H-z
    if (x,y)==(mid,mid):
        if w==1 and t==0 and z==-H-1: return 1
        return val(1,t-k,x,y,-H) if echo and w==1 and t-k>1 else -1
    if echo and w==1: return val(1,t-k,x,y,-H)
    return val(0,t-k,x,y,-H)
for w in (0,1):
    for t in range(T):
        for x in R:
            for y in R:
                for z in range(-H-2,H+3):
                    a=(t-2,x,y,z); b=t-1
                    if echo and w==1 and z<-H: continue
                    v=[val(w,b,x,y,z-1),val(w,b,x,y,z+1),val(w,b,x-1,y,z),val(w,b,x+1,y,z),val(w,b,x,y-1,z),val(w,b,x,y+1,z)]
                    o,n=val(w,*a),val(w,t,x,y,z)
                    if w==1 and (x,y)==(mid,mid):   # signal: at -H-2 in slice -1, at -H-3 in slice -2
                        if z==-H-2 and t-2==-1: o=1
                        if t==0 and z==-H-1: v[0]=1
                        if t==1 and z==-H-2: v[0]=-1
                    elif w==1 and t==0 and z==-H-2:
                        for i,(p,q) in enumerate(((x-1,y),(x+1,y),(x,y-1),(x,y+1))):
                            if (p,q)==(mid,mid): v[2+i]=1
                    law(o,n,v)
    for t in range(T):
        for (x,y) in near:
            if w==0 or not echo: cl.append((-X[w][t,x,y,-H],)) if w==0 else None
for x in R:
    for y in R:
        for z in Zs:
            for t in (T-2,T-1): eq(X[0][t,x,y,z],X[1][t,x,y,z])
        for k in range(1,5): eq(X[0][T-k,x,y,H],X[1][T-k,x,y,H])
for t in range(1,T,2):                # a signal running up between the falling trains must not set off a neighbour cell (three wrong side cells)
    for (x,y) in near-{(mid,mid)}:
        o=[X[0][t,p,q,-H] for (p,q) in ((x+1,y),(x-1,y),(x,y+1),(x,y-1)) if (p,q)!=(mid,mid) and 0<=p<N and 0<=q<N]
        for u,v in itertools.combinations(o,2): cl.append((-u,-v))
if 'bd' in opt:                       # nothing at all leaves downwards without a signal
    for t in range(T):
        for x in R:
            for y in R: cl.append((-X[0][t,x,y,-H],))
for o in opt:
    if o.startswith('off='):          # columns that stay blank, e.g. off=00,44
        for c in o[4:].split(','):
            for w in (0,1):
                for t in range(T):
                    for z in Zs: cl.append((-X[w][t,int(c[0]),int(c[1]),z],))
    if o.startswith('max='):          # at most m wrong cells in the window in slices 0 and 1 together (sequential counter)
        m=int(o[4:]); vs=[X[0][t,x,y,z] for t in (0,1) for x in R for y in R for z in Zs]; prev=None
        for v in vs:
            s=[new() for _ in range(m+1)]; cl.append((-v,s[0]))
            if prev:
                for i in range(m+1):
                    cl.append((-prev[i],s[i]))
                    if i<m: cl.append((-v,-prev[i],s[i+1]))
            cl.append((-s[m],)); prev=s
read=[]
for k,a in X[0].items():
    if (k[1],k[2])!=(mid,mid):
        d=new(); b=X[1][k]; cl.extend([(-d,a,b),(-d,-a,-b)]); read.append(d)
if 'noread' not in opt: cl.append(tuple(read))
fn='per_%d_%d_%d_%d.cnf'%(N,H,T,echo)
with open(fn,'w') as F: F.write('p cnf %d %d\n'%(nv,len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl))
r=subprocess.run(['nice','-n','5',os.environ['CADICAL'],'-q','-t',os.environ.get('LIM','60'),fn],capture_output=True,text=True).stdout
os.remove(fn); print(N,H,T,opt,'vars',nv,'clauses',len(cl),r.split('\n')[0] if r else 'time out',flush=True)
if 's SAT' in r:
    m={int(w) for l in r.split('\n') if l[:1]=='v' for w in l[2:].split()}
    D=[[k for k,v in sorted(X[w].items()) if v in m] for w in (0,1)]
    json.dump(dict(N=N,H=H,T=T,w0=D[0],w1=D[1]),open('dev_%d_%d_%d_%d_%s.json'%(N,H,T,echo,''.join(c for c in '_'.join(opt) if c.isalnum())),'w'))
    print('  cells per period',len(D[0]),len(D[1]))
