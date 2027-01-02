"""q=2: SAT search for a space-time periodic background with a column whose four side neighbours always sum to s in {1,3}
(then the column obeys x' = x_old + (a or b), 'rule 54'), insulated.  usage: Lx Ly Lz T mode tl"""
import sys, subprocess, itertools
CAD='cadical'
def f(S): return 1 if S in(2,3,4) else 0
def solve(Lx,Ly,Lz,T,mode,tl=50,shift=(0,0),wires=None):
    var={}; cl=[]
    wires=wires or {(0,0)}
    def key(t,x,y,z):
        k,z=divmod(z,Lz); x-=k*shift[0]; y-=k*shift[1]
        return (t%T,x%Lx,y%Ly,z)
    def v(*a):
        k=key(*a)
        if k not in var: var[k]=len(var)+1
        return var[k]
    N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
    for t,x,y,z in itertools.product(range(T),range(Lx),range(Ly),range(Lz)):
        if (x+y+z+t)%2: continue     # cell evaluated at slice t (neighbours at t, itself at t+-1)
        nb=[key(t,x+a,y+b,z+c) for a,b,c in N]; vs=[v(*k) for k in nb]
        p,m=v(t+1,x,y,z),v(t-1,x,y,z)
        W=(x,y) in wires; nw=[i for i,k in enumerate(nb) if (k[1],k[2]) in wires]
        for bits in itertools.product((0,1),repeat=6):
            S=sum(bits); ante=[-u if b else u for u,b in zip(vs,bits)]
            ok=True
            if W:
                if bits[4] or bits[5]: ok=False
                if S!=1: ok=False
            elif nw:
                r=sum(b for i,b in enumerate(bits) if i not in nw)
                if len({f(r+k) for k in range(len(nw)+1)})>1: ok=False
                if mode>=2 and r not in(0,3): ok=False
            elif mode>=1 and S not in(0,3,6): ok=False
            if not ok: cl.append(ante); continue
            F=f(S)
            if F: cl+= [ante+[p,m],ante+[-p,-m]]
            else: cl+= [ante+[p,-m],ante+[-p,m]]
    s='p cnf %d %d\n'%(len(var),len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    r=subprocess.run([CAD,'-q','-t',str(tl)],input=s,capture_output=True,text=True).stdout
    if 's SAT' in r:
        tr={int(w) for l in r.splitlines() if l[0]=='v' for w in l[1:].split()}
        return {k:int(i in tr) for k,i in var.items()}
    return 'UNSAT' if 's UNSAT' in r else 'UNKNOWN'
if __name__=='__main__':
    a=list(map(int,sys.argv[1:7])); r=solve(*a)
    print(a, r if isinstance(r,str) else 'SAT')
    if not isinstance(r,str):
        Lx,Ly,Lz,T=a[:4]
        for t in range(T):
            print('t',t)
            for y in range(Ly):
                print('  '.join(''.join('.' if (t,x,y,z) not in r else str(r[(t,x,y,z)]) for x in range(Lx)) for z in range(Lz)))
