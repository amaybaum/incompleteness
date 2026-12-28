"""One uniform one-to-one rule on the square lattice, cells (q,p), no program on the pulses.
Site = fixed tag + a resting cell + four mover slots (E,W,N,S), each empty or holding a cell.
One tick at a site: vertical part, then horizontal part; then every mover takes one step.
 '.' nothing        '/' E<->N, W<->S       '\\' E<->S, W<->N       'H' every passing cell is turned: q<->p
 'M' N,S movers touch the resting cell: q+=Q, P+=p ;  E,W movers change places with it
 'D' if Q=1 the slots E and S are exchanged (E turns down) ; then a W mover changes places with the resting cell
Numbers are XOR-forms: bit 0 = constant 1, higher bits = independent fair coins (so all hidden values are covered)."""
from itertools import product
import random, sys
STEP={'E':(1,0),'W':(-1,0),'N':(0,1),'S':(0,-1)}
def site(tag,m,rest,cell,law):
    """m: dict slot->cell id ; rest: id ; cell: id->[q,p]. returns new m, rest"""
    if tag=='/': return {dict(E='N',N='E',W='S',S='W')[d]:c for d,c in m.items()},rest
    if tag=='\\': return {dict(E='S',S='E',W='N',N='W')[d]:c for d,c in m.items()},rest
    if tag=='H':
        for c in m.values(): cell[c].reverse(); law['log'].append(('H',c))
    if tag=='M':
        m=dict(m)
        for d in 'NS':
            if d in m:
                a,b=cell[m[d]],cell[rest]; a[0]^=b[0]
                if law['kick']: b[1]^=a[1]
                law['log'].append(('b',m[d],rest))
        for d in 'EW':
            if d in m: m[d],rest=rest,m[d]
    if tag=='D':
        m=dict(m); Q=cell[rest][0]; 
        if 'E' in m or 'S' in m:
            assert Q in(0,1),'door not sharp'
            if law['door'](Q): m={dict(E='S',S='E').get(d,d):c for d,c in m.items()}
        if 'W' in m: m['W'],rest=rest,m['W']
    return m,rest
TAGS={(0,3):'M',(0,0):'M',(7,1):'M',(2,0):'M',(4,3):'D',(1,0):'H',(0,8):'H',(10,8):'H',(7,-5):'H',
      (-4,3):'\\',(-6,0):'\\',(0,-3):'\\',(4,-3):'/',(7,3):'\\',(10,1):'/'}
X,S,K,O,DD=(0,3),(0,0),(7,1),(2,0),(4,3)
BATH=dict(X=(-4,9),S=(-6,10),R=(0,13),J=(10,12),A=(7,-7))      # where a lane touches the surrounding
# lane: (start column, direction, tick offset so that y0 = sgn*(t-t0)+off, first device)
TIMES=dict(record=('J',2),load_R=('X',0),link=('R',16),load_S=('S',18),take_R=('X',18),read=('A',15),take_S=('S',37))
class World:
    def __init__(w,runs,P,mode='put in',drop=(),shift={},times=TIMES,known=(),bathlaw='fresh',spare=0,kick=True,door=lambda Q:Q,j0=0,t0=-45):
        w.n=0;w.cell=[];w.t=t0;w.mv={};w.law=dict(kick=kick,door=door,log=[]);w.kind=[];w.init=[]
        w.tag=dict(TAGS); w.rest={}
        for s in(X,S,K,O): w.rest[s]=w.new(w.coin(),w.coin(),'rest')
        w.rest[DD]=w.new(j0,w.coin(),'rest'); T=len(runs)*P+30; w.name={}
        if mode=='bath':
            for l,b in BATH.items():
                w.tag[b]='M'; w.rest[b]=w.new(w.coin(),w.coin(),'bath')
            shared={}
            for l,b in BATH.items():
                for t in range(t0+1,T):
                    if bathlaw=='fresh': q=w.coin(),w.coin()
                    elif bathlaw=='known': q=0,0
                    else: q=shared.setdefault(t//40,(w.coin(),w.coin()))    # same surrounding used again and again
                    w.put(b[0]-(t-t0),b[1],'E',w.new(*q,'bath'))
        for i,(h,j) in enumerate(runs):
            for n,(l,t) in times.items():
                if n in drop: continue
                a=t+i*P+shift.get(n,0)-t0
                x,y,d={'X':(-4,a-1,'S'),'S':(-6,a-6,'S'),'R':(0,a+3,'S'),'J':(10,a-2,'S'),'A':(7,1-a,'N')}[l]
                turned=l in 'RJA'; val={'record':j,'load_S':h}.get(n,0)
                # the cell wanted is (fair,val), then turned to (val,fair) in lanes R,J,A
                fair=spare if mode=='bath' or n in known else w.coin()
                c=w.new(fair,val,'supply'); w.name[c]=(i,n); w.put(x,y,d,c)
        w.start=[tuple(c) for c in w.cell]
    def coin(w): w.n+=1; return 1<<w.n
    def new(w,q,p,k): w.cell.append([q,p]); w.kind.append(k); return len(w.cell)-1
    def put(w,x,y,d,c): m=w.mv.setdefault((x,y),{}); assert d not in m; m[d]=c
    def tick(w):
        out={}
        for s,m in w.mv.items():
            if s in w.tag: m,r=site(w.tag[s],m,w.rest.get(s),w.cell,w.law); w.rest[s]=r
            for d,c in m.items():
                q=(s[0]+STEP[d][0],s[1]+STEP[d][1]); out.setdefault(q,{})[d]=c
        w.mv=out; w.t+=1
    def until(w,t):
        while w.t<t: w.tick()
        return w
    def rank(w,reach=('rest','supply')):
        """known functions of the reachable cells: rank of the form on them"""
        ids=[i for i,k in enumerate(w.kind) if k in reach]; piv={}; ker=[]
        for a,i in enumerate(ids):
            for b in(0,1):
                v,t=w.cell[i][b]>>1,1<<(2*a+b)
                while v:
                    l=v.bit_length()
                    if l not in piv: piv[l]=(v,t); break
                    v^=piv[l][0]; t^=piv[l][1]
                if not v: ker.append(t)
        E=sum(1<<2*a for a in range(len(ids))); rows=[]
        for f in ker: rows.append(sum(((bin(f&E&(g>>1)).count('1')+bin(g&E&(f>>1)).count('1'))&1)<<k for k,g in enumerate(ker)))
        r=0
        while rows:
            x=rows.pop()
            if x: r+=1; l=x&-x; rows=[y^x if y&l else y for y in rows]
        return r
def run(runs,P,**k):
    w=World(runs,P,**k); out=[]
    for i in range(len(runs)): w.until(i*P+42); out.append(w.cell[w.rest[O]][0]); 
    return out,w
def indep(v):
    b=[]
    for x in v:
        for y in b:x=min(x,x^y)
        if not x: return False
        b.append(x)
    return True
def good(runs,P,**k):
    try: out,w=run(runs,P,**k)
    except AssertionError: return False
    return all(o==h for o,(h,j) in zip(out,runs) if j) and indep([o>>1 for o,(h,j) in zip(out,runs) if not j])
B=list(product((0,1),repeat=2)); pairs=list(product(B,repeat=2))
P0=38
def signs(w):
    """quantum check (balanced supplies): every sharp combination of final q's is pulled back through the contacts as a
    signed product of Z and X; it must be a sharp start value with the same sign; all other q-tables are then uniform in both."""
    ids=range(len(w.cell)); piv={}; ker=[]
    for i in ids:
        v,t=w.cell[i][0]>>1,1<<i
        while v:
            l=v.bit_length()
            if l not in piv: piv[l]=(v,t); break
            v^=piv[l][0]; t^=piv[l][1]
        if not v: ker.append(t)
    ok=True
    for f in ker:
        z=[f>>i&1 for i in ids]; x=[0 for i in ids]; r=0
        for op in reversed(w.law['log']):
            if op[0]=='H': c=op[1]; r^=x[c]&z[c]; x[c],z[c]=z[c],x[c]
            else: # controlled-not, control = resting cell, target = mover
                _,t,c=op; r^=x[c]&z[t]&(x[t]^z[c]^1); x[t]^=x[c]; z[c]^=z[t]
        val=0; form=0
        for i in ids:
            if x[i] and z[i]: ok=False      # Y at the start never occurs in a sharp start value
            if z[i]: form^=w.start[i][0]
            if x[i]: form^=w.start[i][1]
        now=0
        for i in ids:
            if f>>i&1: now^=w.cell[i][0]
        ok&= form in(0,1) and (form^r)==now
    return ok,len(ker)
def main():
    print("A. one-to-one, all 2500 states of every tag:",end=' ')
    slots=[None]+B; res=[]
    for tag in './\\HMD':
        im=set()
        for st in product(slots,repeat=4):
            for rc in B:
                cell=[list(c) if c else None for c in st]+[list(rc)]
                m,r=site(tag,{d:i for i,d in enumerate('EWNS') if st[i] is not None},4,cell,dict(kick=1,door=lambda q:q,log=[]))
                im.add((tuple(tuple(cell[m[d]]) if d in m else None for d in 'EWNS'),tuple(cell[r])))
        res.append(len(im)==2500)
    print(res)
    for mode in('put in','bath'):
        print("B.",mode,": right runs, pairs",sum(good(list(r),P0,mode=mode) for r in pairs),"of 16; triples",sum(good(list(r),P0,mode=mode) for r in product(B,repeat=3)),"of 64")
    random.seed(4); print("   twenty random runs:",good([random.choice(B) for _ in range(20)],P0))
    print("C. rank of the form. put in: worst over all ticks",end=' '); mx=0
    for r in pairs:
        w=World(list(r),P0)
        while w.t<2*P0+20: w.tick(); mx=max(mx,w.rank())
    print(mx)
    def bathrank(**k):
        w=World([(1,1),(0,0)],P0,mode='bath',**k); a=w.rank(('rest','supply')); w.until(2*P0+20)
        return dict(start=a,end=w.rank(),end_if_surrounding_caught=w.rank(('rest','supply','bath')) if k['bathlaw']=='fresh' else None)
    for l in('fresh','shared','known'): print("   supplies fully known at the start; surrounding",l,bathrank(bathlaw=l))
    print("   supplies all sharing one coin in the spare bit:",bathrank(bathlaw='fresh',spare=1<<5000)['end'],"; spare bits all 1:",bathrank(bathlaw='fresh',spare=1)['end'])
    print("   all 16 pairs, end rank with fresh surrounding:",{World(list(r),P0,mode='bath').until(2*P0+20).rank() for r in pairs})
    print("D. of 16 pairs right when left out:",{n:sum(good(list(r),P0,drop=(n,)) for r in pairs) for n in TIMES})
    print("   one tick early, late:",{n:[sum(good(list(r),P0,shift={n:s}) for r in pairs) for s in(-1,1)] for n in TIMES})
    def tamper(b,where,t):
        w=World([b],P0).until(t); c=w.rest[K] if where=='K' else None
        if c is not None: w.cell[c][0]^=1
        w.until(42); return w.cell[w.rest[O]][0]
    print("E. flip the record at tick 10: ",{b:'h' if tamper(b,'K',10)==b[0] else 'fresh coin' for b in B}," at tick 16 (already read):",{b:'h' if tamper(b,'K',16)==b[0] else 'fresh coin' for b in B})
    print("   record still sharp at tick 35:",all(World([b],P0).until(35).cell[World([b],P0).until(35).rest[K]][0]==b[1] for b in B))
    print("F. altered laws, of 16: door always open",sum(good(list(r),P0,door=lambda q:1) for r in pairs),", never",sum(good(list(r),P0,door=lambda q:0) for r in pairs),", no act-back",sum(good(list(r),P0,kick=False) for r in pairs),"with rank",max(run([b],P0,kick=False)[1].rank() for b in B))
    print("G. one supply fully known (rank, right pairs):",{n:(max(run([b],P0,known=(n,))[1].rank() for b in B),sum(good(list(r),P0,known=(n,)) for r in pairs)) for n in TIMES})
    print("H. quantum signs:",[signs(run([b],P0)[1]) for b in B])
    from fractions import Fraction as F
    def bias(k,e):
        s=F(0)
        for v in product((0,1),repeat=k):
            pr=F(1)
            for x in v: pr*=e if x else 1-e
            s+=pr*(-1)**(sum(v)%2)
        return s
    print("I. left-over bias after k contacts with cells that show 1 with chance 1/4:",[str(bias(k,F(1,4))) for k in(1,2,3,4,8)])
    w=World([(1,0)],P0); r=[c for c,(i,n) in w.name.items() if n=='load_R'][0]
    for b in((1,0),(1,1)):
        w=World([b],P0); pos={}
        while w.t<45:
            w.tick()
            for s,m in w.mv.items():
                for d,c in m.items():
                    if c==r: pos[w.t]=s
        print("J. path of R, j=",b[1],[(t,pos[t]) for t in sorted(pos) if t in(19,22,25,29,33,35,38,44)])
if __name__=='__main__': main()
