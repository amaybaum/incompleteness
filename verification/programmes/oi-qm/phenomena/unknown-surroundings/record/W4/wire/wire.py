# is there a background (all cells 2..4 unlike neighbours) with a prescribed isolated wire? free boundary box or torus
import sys,random,subprocess,itertools
import os; CAD=os.environ.get('CADICAL','cadical')   # SAT solver shipped with core Lean 4.37.1
def bgsat(dim,path,torus=(0,0,0),closed=False,seed=0,fixed=None,shield=True,types=(4,2),tmo=30,ends=True,tie=0):
    """path: ordered list of cells of one wire (or list of lists). wire cell: exactly its path neighbours are its minor pair."""
    X,Y,Z=dim;n=[0];cl=[]
    def nv(): n[0]+=1;return n[0]
    cells=[(x,y,z) for x in range(X) for y in range(Y) for z in range(Z)];g={c:nv() for c in cells}
    paths=path if path and isinstance(path[0],list) else [path]
    live=set(c for p in paths for c in p)
    def nbs(c):
        r=[]
        for a in range(3):
            for s in (1,-1):
                m=list(c);m[a]+=s
                if torus[a]: m[a]%=dim[a]
                r.append(tuple(m))
        return r
    like={}
    def lk(a,b):
        k=(min(a,b),max(a,b))
        if k not in like:
            v=nv();like[k]=v;A,B=g[a],g[b];cl.extend([[-v,-A,B],[-v,A,-B],[v,A,B],[v,-A,-B]])
        return like[k]
    mt={}
    for p in paths:
        t=nv() if 2 in types else None
        for i,c in enumerate(p):
            nn=[]
            if i>0: nn.append(p[i-1])
            elif closed: nn.append(p[-1])
            if i<len(p)-1: nn.append(p[i+1])
            elif closed: nn.append(p[0])
            mt[c]=(nn,t)
    for c in cells:
        N=nbs(c)
        if any(m not in g for m in N): 
            continue
        K=[lk(c,m) for m in N]
        for S in itertools.combinations(range(6),5): cl.append([K[i] for i in S]);cl.append([-K[i] for i in S])
        if c in live:
            nn,t=mt[c]
            for m,k in zip(N,K):
                v=k if m in nn else -k
                if len(nn)==2 or m in nn:
                    if t: cl.append([-t,v]);cl.append([t,-v])
                    else: cl.append([v])
        elif shield:
            nl=[k for m,k in zip(N,K) if m not in live]
            # at least two like nonlive and two unlike nonlive
            for i in range(len(nl)):
                r=nl[:i]+nl[i+1:];cl.append(list(r));cl.append([-q for q in r])
    for c in cells:
        if tie and (c[2]<tie or c[2]>=Z-1-tie) and c[2]+1<Z: cl.append([lk(c,(c[0],c[1],c[2]+1))])
    if fixed:
        for c,v in fixed.items():
            if c in g: cl.append([g[c] if v else -g[c]])
    s='p cnf %d %d\n'%(n[0],len(cl))+'\n'.join(' '.join(map(str,c))+' 0' for c in cl)+'\n'
    o=subprocess.run([CAD,'-q','--seed=%d'%seed,'-t',str(tmo)],input=s,capture_output=True,text=True).stdout
    if 's SAT' not in o and 's SATISFIABLE' not in o: return None if 'UNSAT' in o else 'time'
    m=set(int(t) for L_ in o.splitlines() if L_.startswith('v') for t in L_[1:].split())
    return {c:int(g[c] in m) for c in cells}
if __name__=='__main__':
    def r(name,*a,**k): 
        x=bgsat(*a,**k);print(name,'UNSAT' if x is None else x if x=='time' else 'SAT',flush=True);return x
    r('straight',(9,9,9),[(4,4,z) for z in range(9)])
    r('one bend',(9,9,9),[(4,4,z) for z in range(5)]+[(x,4,4) for x in range(5,9)])
    r('S bend 1',(9,9,9),[(4,4,z) for z in range(5)]+[(5,4,z) for z in range(4,9)])
    r('S bend 2',(9,9,9),[(4,4,z) for z in range(5)]+[(5,4,4)]+[(6,4,z) for z in range(4,9)])
    r('U turn 3',(9,9,9),[(3,4,z) for z in range(5)]+[(4,4,4),(5,4,4)]+[(6,4,z) for z in range(4,-1,-1)])
    r('U turn 2',(9,9,9),[(3,4,z) for z in range(5)]+[(4,4,4)]+[(5,4,z) for z in range(4,-1,-1)])
    for a in (3,4,5,6):
        q=[(2+i,5,2) for i in range(a)]+[(2+a,5,2+i) for i in range(a)]+[(2+a-i,5,2+a) for i in range(a)]+[(2,5,2+a-i) for i in range(a)]
        r('closed square side %d'%a,(5+a,11,5+a),q,closed=True)
