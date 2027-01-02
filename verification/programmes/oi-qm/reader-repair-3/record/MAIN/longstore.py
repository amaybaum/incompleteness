"""longstore.py cap.json m [all]: finite store: top cap at 0..e-1, middle column free of length 4m-1 below it, mirrored cap below (mirror z -> -4m-z). Exact follow-up of every single flip.
Writes MAIN/long_<cap>_m.json (shifted up so that the lowest cap cell has z = 0)."""
import sys,os; sys.path.insert(0,os.path.dirname(__file__)); from tfollow import *
c=json.load(open(sys.argv[1])); m=int(sys.argv[2]); e=c['e']; col=tuple(c['col']); med={tuple(p) for p in c['medium']}; pz=c['pz']; X=list(I.product(range(c['wx']),range(c['wy'])))
half=[{},{}]
for q in (0,1):
    caps={tuple(p) for p in c['caps'][q]}
    for x,y in X:
        for z in range(-2*m,e): half[q][x,y,z]=int((x,y,z) in caps) if z>=0 else (int(z%pz in c['col2']) if q and (x,y)==col else int((x,y,z%pz) in med))
for x,y in X:
    for z in range(pz): assert ((x,y,z) in med)==((x,y,-z%pz) in med),'medium not mirror symmetric'
S=4*m+e-1; S+=(-S)%4   # shift by a multiple of 4
full=[{} for q in (0,1)]
for q in (0,1):
    for (x,y,z),v in half[q].items(): full[q][x,y,z+S]=v; full[q][x,y,-4*m-z+S]=v
lo=min(p[2] for p in full[0]); hi=max(p[2] for p in full[0]); 
d=dict(wx=c['wx'],wy=c['wy'],o=c['o'],pz=pz,h=hi+1,E=0,phase=c['phase'],medium=c['medium'],contents=[[p for p in sorted(f) if f[p]]+[(x,y,z) for x,y in X for z in range(lo) if (x,y,z%pz) in med] for f in full],store=[],caps=e,m=m,col=col)
# the walls must be mirror symmetric too: layered about an integer height: yes
T=Tube(d); A,B=T.H; dif=set().union(*[A[t]^B[t] for t in range(4)]); mid=[p for p in dif if lo+e<=p[2]<=hi-e and p[:2]==col]; print('   differing cells outside the column:',sorted(p for p in dif if p[:2]!=col))
json.dump(dict(d,store=mid),open(os.path.dirname(sys.argv[1])+'/long_'+os.path.basename(sys.argv[1])[4:-5]+'_m%d.json'%m,'w'))
def out(p): return [T.follow(q,p,t0,N=200+8*m,cap=300) for q in (0,1) for t0 in range(4) if (sum(p)+t0+T.o)%2==0]
print('m=%d rests %s height %d..%d; differing cells %d (every tick: %s); in the middle %d'%(m,T.ok,lo,hi,len(dif),[len(A[t]^B[t]) for t in range(4)],len(mid)))
R={p:out(p) for p in dif}; good=[p for p in dif if all(r[0]=='leaves' for r in R[p])]
print('   value cells protected in both contents: middle %d of %d, ends %d of %d; slowest clean at tick %d'%(len(set(mid)&set(good)),len(mid),len(set(good)-set(mid)),len(dif)-len(mid),max([r[1] for p in good for r in R[p]] or [-1]))); print("   ",{p:[r[:3] for r in R[p]] for p in mid[:3]})
if len(sys.argv)>3:
    from collections import Counter
    Z=[(x,y,z) for x,y in X for z in range(lo,hi+1)]; oth=[p for p in Z if p not in dif]; K=Counter()
    for p in oth:
        rr=out(p); K['leaves' if all(r[0]=='leaves' for r in rr) else '/'.join(sorted({r[0].split(',')[0] for r in rr}))]+=1
    print('   other cells of the piece:',len(oth),dict(K)); print('   ends:',{p:[r[0][:14] for r in R[p]] for p in sorted(set(dif)-set(mid))})
