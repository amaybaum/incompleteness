"""q=2: as wiresat, but the structure is a finite rod: all cells outside a KxM cross-section are 0 for ever."""
import sys, subprocess, itertools
CAD='cadical'
def f(S): return 1 if S in(2,3,4) else 0
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def solve(K,M,Lz,T,w,ss=(1,),strict=0,tl=20,seed=0,extra=None,vac=0):
    var={}
    def key(t,x,y,z): return (t%T,x,y,z%Lz)
    def v(k):
        if not(0<=k[1]<K and 0<=k[2]<M): return None
        return var.setdefault(k,len(var)+1)
    cl=[]
    for t,x,y,z in itertools.product(range(T),range(K),range(M),range(Lz)):
        if (x+y+z+t)%2: continue
        nb=[key(t,x+a,y+b,z+c) for a,b,c in N]; vs=[v(k) for k in nb]
        p,m=v(key(t+1,x,y,z)),v(key(t-1,x,y,z))
        W=(x,y)==w; nw=[i for i,k in enumerate(nb) if (k[1],k[2])==w]
        for bits in itertools.product((0,1),repeat=6):
            if any(b and u is None for u,b in zip(vs,bits)): continue
            S=sum(bits); ante=[-u if b else u for u,b in zip(vs,bits) if u]
            ok=True
            if W:
                if sum(bits[:4]) not in ss or (vac==0 and (bits[4] or bits[5])): ok=False
            elif nw:
                r=sum(b for i,b in enumerate(bits) if i not in nw)
                ok=f(r)==f(r+1)
                if strict and r not in(0,3): ok=False
            elif strict>1 and S not in(0,3,6): ok=False
            if not ok: cl.append(ante); continue
            cl+= [ante+[p,m],ante+[-p,-m]] if f(S) else [ante+[p,-m],ante+[-p,m]]
    for z in range(Lz):
        if vac==0:
            for t in range(T):
                if (w[0]+w[1]+z+t)%2: cl.append([-v(key(t,*w,z))])
    if extra: cl+=extra(v,key)
    s='p cnf %d %d\n'%(len(var),len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    r=subprocess.run([CAD,'-q','-t',str(tl),'--seed=%d'%seed],input=s,capture_output=True,text=True).stdout
    if 's SAT' in r:
        tr={int(a) for l in r.splitlines() if l[0]=='v' for a in l[1:].split()}
        return {k:int(i in tr) for k,i in var.items()}
    return 'UNSAT' if 's UNSAT' in r else 'UNKNOWN'
def show(r,K,M,Lz,T):
    for t in range(T):
        print('t',t)
        for y in range(M): print('  '.join(''.join('.' if (t,x,y,z) not in r else str(r[(t,x,y,z)]) for x in range(K)) for z in range(Lz)))
if __name__=='__main__':
    for K,M,w in [(3,3,(1,1)),(5,5,(2,2)),(4,4,(1,1)),(5,4,(2,1)),(6,6,(2,2)),(7,7,(3,3))]:
        for Lz,T in [(2,2),(2,4),(4,4),(2,6),(2,12),(4,12)]:
            r=solve(K,M,Lz,T,w,tl=6); print(K,M,Lz,T,r if isinstance(r,str) else 'SAT',flush=True)
            if not isinstance(r,str): show(r,K,M,Lz,T); break
