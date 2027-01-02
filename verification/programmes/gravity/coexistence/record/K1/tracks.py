# q=2, period-4 media: pattern p on a torus L^3, every neighbour sum in {2,3,4}; "track" = line of cells whose odd pair of neighbours is the opposite pair on that line
# usage: tracks.py L sym(0/1) alltracks(0/1) [mincount per axis]
import sys,subprocess,itertools
CAD='cadical'  # SAT solver, must be on the PATH
def solve(L,sym,allt,need=1,seed=0,extra=None,sym2=0):
    idx={};nv=0
    def new():
        nonlocal nv;nv+=1;return nv
    cells=list(itertools.product(range(L),repeat=3))
    for c in cells:
        k=min((c[i:]+c[:i]) for i in range(3)) if sym else c
        if k not in idx: idx[k]=new()
        idx[c]=idx[k]
    tau={(c,a):new() for c in cells for a in range(3)};cl=[]
    sh=lambda c,a,s:tuple((x+s*(i==a))%L for i,x in enumerate(c))
    for c in cells:
        nb=[idx[sh(c,a,s)] for a in range(3) for s in(1,-1)];t=[tau[c,a] for a in range(3)]
        for v in itertools.product((0,1),repeat=6):
            bad=[(-x if b else x) for x,b in zip(nb,v)];S=sum(v);ax=None
            if S in(2,4):
                w=1 if S==2 else 0;o=[i for i in range(6) if v[i]==w]
                if o[0]//2==o[1]//2: ax=o[0]//2
            if (S==3 and not allt) or ax is not None:
                for a in range(3): cl.append(bad+[t[a] if a==ax else -t[a]])
            else: cl.append(bad)
        for a in range(3): cl.append([-tau[c,a],tau[sh(c,a,1),a]])
    for a in range(3): 
        if need: cl.append([tau[c,a] for c in cells])
    if need>1: # sequential counter on axis 0: at least `need` tracks (lines)
        ls=[tau[(0,y,z),0] for y in range(L) for z in range(L)]
        for a in range(3):
            ls=[tau[tuple(0 if i==a else (u if i==(a+1)%3 else w) for i in range(3)),a] for u in range(L) for w in range(L)]
            prev=None
            for i,x in enumerate(ls):
                cur=[new() for _ in range(need)]
                for j in range(need):
                    # cur[j] true -> at least j+1 among first i+1
                    if prev is None:
                        cl.append([-cur[j],x] if j==0 else [-cur[j]])
                    else:
                        cl.append([-cur[j],prev[j],x])
                        if j: cl.append([-cur[j],prev[j],prev[j-1]])
                prev=cur
            cl.append([prev[-1]])
    if extra: cl+=extra(idx,tau,cells)
    s='p cnf %d %d\n'%(nv,len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    r=subprocess.run([CAD,'-q','-t','60','--seed=%d'%seed],input=s,capture_output=True,text=True).stdout
    if 's UNSAT' in r: return 'UNSAT'
    if 's SATIS' not in r: return 'timeout'
    m=set(int(x) for l in r.splitlines() if l[0]=='v' for x in l[1:].split())
    p={c:int(idx[c] in m) for c in cells};ty={c:next((a for a in range(3) if tau[c,a] in m),None) for c in cells}
    return p,ty
if __name__=='__main__':
    L,sy,al=map(int,sys.argv[1:4]);need=int(sys.argv[4]) if len(sys.argv)>4 else 1
    r=solve(L,sy,al,need)
    if isinstance(r,str): print(L,sy,al,need,r)
    else:
        p,ty=r;print(L,sy,al,need,'SAT cells on x,y,z tracks, none:',[sum(v==a for v in ty.values()) for a in(0,1,2,None)],'of',L**3)
        print(''.join(str(p[c]) for c in sorted(p)))
