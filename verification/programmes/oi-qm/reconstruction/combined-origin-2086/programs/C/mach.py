"""My own machine, written from the prose of REPORT2 only. Words derived from the action table."""
import numpy as np, itertools, random
TAG=['X','K','M','S','O']      # sites 1..5
WORDS={1:dict(S='w'),2:dict(X='w'),3:dict(X='b',S='b'),4:dict(K='a'),5:dict(K='b',M='a'),
       6:dict(X='w',M='c',S='u'),7:dict(S='P',O='w'),8:dict(K='w'),9:dict(M='w')}
def meet(L,q,p,g,Q,P,mul):
    if L=='w': return Q,P,g,q,p
    if L=='a': return q,p^P,g,Q^q,P
    if L=='b': return q^Q,p,g,Q,P^p
    if L=='P': return q^P,p,g,Q^p,P
    if L=='c': return q,p,g^Q,Q,P
    if L=='u': return q^mul(g,Q),p,g,Q,P^mul(g,p)
    return q,p,g,Q,P
def mulf(g,x): assert g in(0,1),"g not sharp"; return x if g else 0
class Coins:
    def __init__(s): s.n=0
    def __call__(s): s.n+=1; return 1<<s.n
def rank(v):
    b=[]
    for x in v:
        for y in b: x=min(x,x^y)
        if x: b.append(x)
    return len(b)
def world(runs,words=WORDS,drop=(),over={},g0=0,ready=True,seed_rest=None):
    c=Coins(); rest={t:[c(),c()] for t in TAG}
    if ready: rest['K'][0]=0; rest['M'][0]=0
    pulses=[]
    for i,(h,j) in enumerate(runs):
        cells={1:[c(),h],2:[c(),0],3:[0,c()],4:[j,c()],5:[0,c()],6:[c(),c()],7:[0,c()],8:[0,c()],9:[0,c()]}
        for k in range(1,10):
            if k in drop: continue
            q,p=over.get(k,lambda c,h,j,o:o)(c,h,j,cells[k])
            pulses.append(dict(run=i,k=k,x=-(9*i+k),q=q,p=p,g=g0,w=words[k]))
    return rest,pulses,c
def go(runs,**kw):
    """tick by tick on the line; returns O at the end of every run, and whether O's q is h / fresh"""
    rest,pulses,c=world(runs,**kw); out=[]; T=9*len(runs)+8; hist=[]
    for t in range(T+1):
        for u in pulses:
            u['x']+=1
            if 1<=u['x']<=5:
                tag=TAG[u['x']-1]; r=rest[tag]
                u['q'],u['p'],u['g'],r[0],r[1]=meet(u['w'].get(tag),u['q'],u['p'],u['g'],r[0],r[1],mulf)
                if u['k']==7 and tag=='O': out.append(r[0])
        hist.append(({k:tuple(v) for k,v in rest.items()},[dict(u) for u in pulses]))
    return out,hist
def ok(runs,**kw):
    out,h=go(runs,**kw); 
    return all((o==hh) if j else (o>1) for o,(hh,j) in zip(out,runs)) and (rank([o>>1 for o,(hh,j) in zip(out,runs) if not j])==sum(1-j for _,j in runs))
if __name__=="__main__":
    B=list(itertools.product((0,1),repeat=2))
    print("letters one-to-one:",all(len({meet(L,*s,lambda g,x:g&x) for s in itertools.product((0,1),repeat=5)})==32 for L in 'wabPcu.'))
    for n in(1,2,3): print("runs",n,sum(ok(list(r)) for r in itertools.product(B,repeat=n)),"of",4**n)
    # same thing by brute force over every hidden value, one run
    for h,j in B:
        N=18; I=np.arange(1<<N); bits=[(I>>i&1).astype(np.uint8) for i in range(N)]; z=0*bits[0]; it=iter(bits)
        n=lambda: next(it)
        rest=dict(X=[n(),n()],K=[z,n()],M=[z,n()],S=[n(),n()],O=[n(),n()])
        cell={1:(n(),z^h),2:(n(),z),3:(z,n()),4:(z^j,n()),5:(z,n()),6:(n(),n()),7:(z,n()),8:(z,n()),9:(z,n())}
        for k in range(1,10):
            q,p=cell[k];g=z
            for tag in TAG:
                r=rest[tag]; q,p,g,r[0],r[1]=meet(WORDS[k].get(tag),q,p,g,r[0],r[1],lambda a,b:a&b)
        print("  brute h,j",h,j,"P(O=1)=",rest['O'][0].mean(),"K,M ready:",not rest['K'][0].any() and not rest['M'][0].any())
    print("drop one pulse, of 16 pairs:",{k:sum(ok(list(r),drop=(k,)) for r in itertools.product(B,repeat=2)) for k in WORDS})
    print("O (form) without pulse 3 = nothing recorded about S's q:",{b:go([b],drop=(3,))[0] for b in B})
    print("without pulse 4 (nothing recorded in K):",{b:go([b],drop=(4,))[0] for b in B})
    print("K blank and j=0 give same O law:",all(go([(h,0)],drop=(4,))[0][0]>1 for h in(0,1)))
    print("g of pulses starts at 1:",{b:go([b],g0=1)[0] for b in B})
    # rank of form on known functions of all 14 cells given sharp M and g : cells are forms; coins fair
    def known_rank(st):
        rest,pul=st; cells=[(v[0],v[1]) for v in rest.values()]+[(u['q'],u['p']) for u in pul]
        rows=[]  # combos of the 2N coordinates whose coin part vanishes
        vec=[]
        for i,(q,p) in enumerate(cells): vec+= [(q>>1,1<<(2*i)),(p>>1,1<<(2*i+1))]
        basis=[];ker=[]
        for a,m in vec:
            for (b,mb) in basis:
                if a^b<a: a^=b;m^=mb
            if a: basis.append((a,m)); basis.sort(reverse=True)
            else: ker.append(m)
        E=sum(1<<(2*i) for i in range(len(cells)))
        om=lambda x,y: bin((x&E)&((y>>1)&E)).count('1')+bin((y&E)&((x>>1)&E)).count('1')&1
        return rank([sum(om(x,y)<<i for i,y in enumerate(ker)) for x in ker]),len(ker),len(cells)
    print("form rank at every tick, 1 and 2 runs:",{known_rank(s)[0] for n in(1,2) for r in itertools.product(B,repeat=n) for s in go(list(r))[1]})
    print("control: pulse 6 fully known q=p=0 at start:",known_rank(go([(0,1)],over={6:lambda c,h,j,o:[0,0]})[1][0])[0])
    # undo the consulted record: extra pulse between 6 and 7 un-tells M using K
    W=dict(WORDS); W[8]=dict(K='b',M='a')   # pulse 8 now removes j from M again (after consultation)
    W[9]=dict(K='w')
    def one_run(b):
        out,h=go([b],words=W); return out[0]>1 if not b[1] else out[0]==b[0], h[-1][0]['M'][0], max(known_rank(s)[0] for s in h)
    print("M consulted, then un-told: (O right, M's q, worst rank)",{b:one_run(b) for b in B})
