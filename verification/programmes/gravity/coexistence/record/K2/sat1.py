"""Balanced colourings s of a torus: every cell has 2,3 or 4 ones among its six neighbours -> period-4 background.
active: 2 or 4; its two minority neighbours are its inputs. Conditions switchable:
 M inputs mutual; A adjacent active cells only as inputs of each other; W inert cell has <=1 active neighbour of each colour"""
import subprocess,itertools,sys
CAD='cadical'  # SAT solver, must be on the PATH
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def solve(L,cond='MAW',tl=40,seed=0,extra=None,sh=(0,0)):
    Lx,Ly,Lz=L
    def key(x,y,z):
        k=z//Lz; z-=k*Lz; x-=k*sh[0]; y-=k*sh[1]; return (x%Lx,y%Ly,z)
    cells=[(x,y,z) for x in range(Lx) for y in range(Ly) for z in range(Lz)]
    par=(sum(sh)+Lz)%2==0 and Lx%2==0 and Ly%2==0
    assert par
    cells=[c for c in cells]
    v={}
    def V(*k): return v.setdefault(k,len(v)+1)
    cl=[]
    nb={c:[key(*[a+b for a,b in zip(c,n)]) for n in N] for c in cells}
    for c in cells:
        n=nb[c];A=V('a',c)
        for bits in itertools.product((0,1),repeat=6):
            S=sum(bits);ante=[-V('s',u) if b else V('s',u) for u,b in zip(n,bits)]
            if S<2 or S>4: cl.append(ante);continue
            cl.append(ante+[A if S!=3 else -A])
            m=1 if S==2 else 0
            for i in range(6): 
                I=V('i',c,i); cl.append(ante+[I if S!=3 and bits[i]==m else -I])
        for i in range(6):
            j=i^1
            if 'M' in cond: cl.append([-V('i',c,i),V('i',n[i],j)])
            if 'A' in cond: cl.append([-A,-V('a',n[i]),V('i',c,i)])
        if 'W' in cond:
            for i,j in itertools.combinations(range(6),2):
                u,w=n[i],n[j]
                if u==w: continue
                for e in(1,-1): cl.append([A,-V('a',u),-V('a',w),e*V('s',u),e*V('s',w)])
    cl.append([V('a',(0,0,0))])
    if extra: cl+=extra(V,key)
    s='p cnf %d %d\n'%(len(v),len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    r=subprocess.run([CAD,'-q','-t',str(tl),'--seed=%d'%seed],input=s,capture_output=True,text=True).stdout
    if 's SAT' in r:
        tr={int(a) for l in r.splitlines() if l[0]=='v' for a in l[1:].split()}
        return {c:int(V('s',c) in tr) for c in cells},{c:int(V('a',c) in tr) for c in cells}
    return 'UNSAT' if 's UNSAT' in r else 'UNKNOWN'
if __name__=='__main__':
    for cond in ('MA','MW','MAW'):
        for L in [(4,4,4),(4,4,8),(6,6,6),(4,8,8),(6,6,4),(8,8,8),(6,6,12),(10,10,10),(12,12,12)]:
            r=solve(L,cond,20); print(cond,L,r if isinstance(r,str) else 'SAT active share %.3f'%(sum(r[1].values())/len(r[1])),flush=True)
