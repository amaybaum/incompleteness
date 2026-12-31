# block of bw x bw straight adjacent wires (type 4), H0 heights; every wire is led upwards/sideways (never down) to isolated
# lanes; the far medium is any z-uniform pattern. torus QX x QY. SAT chooses pattern, routes and lanes.
import sys,random,subprocess,itertools,time,pickle
import os; CAD=os.environ.get('CADICAL','cadical')   # SAT solver shipped with core Lean 4.37.1
D=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def fan(QX,QY,block,H0,F,free,seed=0,tmo=60,H1=None,onlycore=True,turn=False):
    """free = number of layers next to the core where wires may still be adjacent"""
    n=[0];cl=[]
    def nv(): n[0]+=1;return n[0]
    Z=H0+2*F;g={};l={}
    for x in range(QX):
        for y in range(QY):
            a=nv();b=nv();la=nv();lb=nv()
            for z in range(-2,Z+2):
                g[x,y,z]=a if z<0 else b if z>=Z else nv()
                l[x,y,z]=la if z<0 else lb if z>=Z else nv()
    nb=lambda c,k:((c[0]+D[k][0])%QX,(c[1]+D[k][1])%QY,c[2]+D[k][2])
    like={}
    def lk(a,b):
        k=(min(a,b),max(a,b))
        if k not in like:
            v=nv();like[k]=v;A,B=g[a],g[b]
            if A==B: cl.append([v])
            else: cl.extend([[-v,-A,B],[-v,A,-B],[v,A,B],[v,-A,-B]])
        return like[k]
    s={}  # s[c,k]: wire goes from c in direction k (k=0..4)
    for c in ([] if turn else g):
        for k in range(5): s[c,k]=nv()
        if c[2]<0 or c[2]>=Z:   # lanes: straight up
            for k in range(4): cl.append([-s[c,k]])
            cl.append([-l[c],s[c,4]]);cl.append([l[c],-s[c,4]])
    ty={};inside=[c for c in g if -1<=c[2]<=Z]
    for c in inside: ty[c]=nv()
    for c in inside:
        z=c[2];N=[nb(c,k) for k in range(6)];K=[lk(c,m) for m in N];L=l[c];LL=[l[m] for m in N];T4=ty[c]
        for S in itertools.combinations(range(6),5): cl.append([K[i] for i in S]); cl.append([-K[i] for i in S])
        if turn:
            for S in itertools.combinations(range(6),3): cl.append([-L,-T4]+[-K[i] for i in S]); cl.append([-L,T4]+[K[i] for i in S])
            for k in range(6):
                cl.append([-L,-T4,-K[k],LL[k]]);cl.append([-L,T4,K[k],LL[k]])
                if N[k] in ty: cl.append([-L,-T4,-K[k],ty[N[k]]]);cl.append([-L,T4,K[k],-ty[N[k]]])
                if not (F-free<=z<F+H0+free): cl.append([-L,-T4,K[k],-LL[k]]);cl.append([-L,T4,-K[k],-LL[k]])
        out=inn=[None]*6
        if not turn: out=[s[c,k] for k in range(5)]+[None];inn=[s[N[k],k^1] if k!=4 else None for k in range(6)]
        # k^1: reverse direction (0<->1,2<->3,4<->5); incoming from neighbour in direction k means neighbour goes k^1; from above never
        O=[v for v in out if v];I=[v for v in inn if v]
        for A in (() if turn else (O,I)):
            cl.append([-L]+A)
            for a,b in itertools.combinations(A,2): cl.append([-a,-b])
            for a in A: cl.append([-a,L])
        for k in (() if turn else range(6)):
            lits=[v for v in (out[k],inn[k]) if v]
            if len(lits)==2: cl.append([-lits[0],-lits[1]])
            for v in lits: cl.append([-v,-T4,K[k]]);cl.append([-v,T4,-K[k]]);
            cl.append([-L,-T4,-K[k]]+lits);cl.append([-L,T4,K[k]]+lits)
            if N[k] in ty:
                for v in lits: cl.append([-v,-T4,ty[N[k]]]);cl.append([-v,T4,-ty[N[k]]])
            if not (F-free<=z<F+H0+free): cl.append([-L,-LL[k]]+lits)
        E=[];Fv=[]
        for i in range(6):
            e=nv();cl.extend([[-e,K[i]],[-e,-LL[i]]]);E.append(e)
            f=nv();cl.extend([[-f,-K[i]],[-f,-LL[i]]]);Fv.append(f)
        for S in itertools.combinations(range(6),5): cl.append([L]+[E[i] for i in S]);cl.append([L]+[Fv[i] for i in S])
        if F<=z<F+H0:
            if (c[0],c[1]) in block: cl.append([L]);cl.append([T4]);cl.append([K[4]] if z<F+H0-1 or turn<2 else [K[5]]);cl.append([K[5]] if z>F or turn<2 else [K[4]])
            elif onlycore: cl.append([-L])
    s_='p cnf %d %d\n'%(n[0],len(cl))+'\n'.join(' '.join(map(str,c)) +' 0' for c in cl)+'\n'
    t=time.time();o=subprocess.run(['nice',CAD,'-q','--seed=%d'%seed,'-t',str(tmo)],input=s_,capture_output=True,text=True).stdout
    dt=time.time()-t
    if 's SAT' not in o: return ('UNSAT' if 'UNSAT' in o else 'TIME'),dt,None
    m=set(int(t) for L_ in o.splitlines() if L_.startswith('v') for t in L_[1:].split())
    return 'SAT',dt,({c:int(g[c] in m) for c in g},{c:int(l[c] in m) for c in g})
