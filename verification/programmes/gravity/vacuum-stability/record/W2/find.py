"""q=2. SAT search for a space-time periodic background (one sublattice) in which
 * the column(s) W blink 0,0,1,1 uniformly in z, with all four side cells = 1 - column value (so S=2 with sides 0, or S=4 with sides 1),
 * every other cell has S in {0,3,6} (silent).   usage: Lx Ly Lz T tl"""
import sys, subprocess, itertools
CAD='cadical'
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
f=lambda S:int(S in(2,3,4))
def solve(Lx,Ly,Lz,T,tl=20,seed=0,wires=((0,0),),zero=None):
    var={};cl=[]
    key=lambda t,x,y,z:(t%T,x%Lx,y%Ly,z%Lz)
    v=lambda k:var.setdefault(k,len(var)+1)
    for t,x,y,z in itertools.product(range(T),range(Lx),range(Ly),range(Lz)):
        if (x+y+z+t)%2: continue
        nb=[v(key(t,x+a,y+b,z+c)) for a,b,c in N]; p,m=v(key(t+1,x,y,z)),v(key(t-1,x,y,z))
        W=(x,y) in wires
        for bits in itertools.product((0,1),repeat=6):
            S=sum(bits); ante=[-u if b else u for u,b in zip(nb,bits)]
            ok = (bits in((0,0,0,0,1,1),(1,1,1,1,0,0))) if W else S in(0,3,6)
            if not ok: cl.append(ante); continue
            cl+= [ante+[p,m],ante+[-p,-m]] if f(S) else [ante+[p,-m],ante+[-p,m]]
    if zero:
        for k in list(var):
            if zero(*k): cl.append([-var[k]])
    s='p cnf %d %d\n'%(len(var),len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    r=subprocess.run([CAD,'-q','-t',str(tl),'--seed=%d'%seed],input=s,capture_output=True,text=True).stdout
    if 's SAT' in r:
        tr={int(a) for l in r.splitlines() if l[0]=='v' for a in l[1:].split()}
        return {k:int(i in tr) for k,i in var.items()}
    return 'UNSAT' if 's UNSAT' in r else 'UNKNOWN'
def show(r,Lx,Ly,Lz,T):
    for t in range(T):
        print('t',t)
        for y in range(Ly): print('  '.join(''.join('.' if (t,x,y,z) not in r else str(r[t,x,y,z]) for x in range(Lx)) for z in range(Lz)))
if __name__=='__main__':
    for Lz in (2,4):
      for T in (4,8,12):
        for Lx,Ly in [(4,4),(4,6),(6,6),(4,8),(6,8),(8,8)]:
            r=solve(Lx,Ly,Lz,T,tl=4); print(Lx,Ly,Lz,T,r if isinstance(r,str) else 'SAT',flush=True)
            if not isinstance(r,str): show(r,Lx,Ly,Lz,T); sys.exit()
