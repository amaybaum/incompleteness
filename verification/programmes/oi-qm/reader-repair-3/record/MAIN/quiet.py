"""quiet.py design.json... : share of (place, tick) flips in one unit cell of the medium that leave as pulses"""
import sys,itertools as I; sys.path.insert(0,'MAIN'); from leave import *
def quiet(d,N=48,cap=60):
    m=Med(dict(d,A=[p for p in map(tuple,[(0,0,0)]) if tuple(p) in set(map(tuple,d['CELL']))],B=[p for p in map(tuple,[(0,0,0)]) if tuple(p) in set(map(tuple,d['CELL']))],a=[1,1,1])); m.box=[]
    r={}
    for p in I.product(*map(range,m.L)):
        for t0 in range(m.P):
            if (sum(p)+t0+m.o)%2==0: r[p,t0]=leaves(m,0,p,t0,N,cap)
    return m,r
if __name__=='__main__':
    for f in sys.argv[1:]:
        m,r=quiet(load(f)); n={}
        for v in r.values(): n[v[0]]=n.get(v[0],0)+1
        pl=[p for p in I.product(*map(range,m.L)) if all(r[q,t][0]=='leaves' for (q,t) in r if q==p)]; print(f.split('/')[-1],'ok',m.ok,n,'places quiet at every tick',len(pl),'of',m.L[0]*m.L[1]*m.L[2],flush=True)
