"""sumup.py ext files : per design: rests?; store cells; how many differ; do all store flips leave (exact); how many of all differing cells are protected"""
import sys,os; sys.path.insert(0,os.path.dirname(__file__)); from tfollow import *
import io,contextlib
for fn in sys.argv[1:]:
    d=json.load(open(fn)); d['E']=d.get('h_ext') if d.get('h_ext') is not None else (int(fn.split('_e')[1][0]) if '_e' in fn else 0); T=Tube(d); A,B=T.H; dif=set().union(*[A[t]^B[t] for t in range(4)])
    def prot(p): return all(T.follow(q,p,t0)[0]=='leaves' for q in (0,1) for t0 in range(4) if (sum(p)+t0+T.o)%2==0)
    st=set(T.store); ps={p for p in st if prot(p)}; pd={p for p in dif if prot(p)}
    nq=sum(prot(p) for p in I.product(range(T.wx),range(T.wy),range(-d['E'],T.h+d['E'])))
    print('%-46s rests %s | store %d, protected %d, differing %d | differing cells %d, protected %d | places near the store %d, protected in both %d'%(os.path.basename(fn),T.ok,len(st),len(ps),len(st&dif),len(dif),len(pd),T.wx*T.wy*(T.h+2*d['E']),nq),flush=True)
