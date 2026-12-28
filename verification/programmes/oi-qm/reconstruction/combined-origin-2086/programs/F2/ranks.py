# T1 on the machine: form-rank of the knowledge about all cells but memory partners, at every tick.
from machine import *
def nullrank(vecs,mem):
    """vecs: list of cells (qmask,pmask); mem: masks known. Returns rank of form on functionals f with f in span(mem,1)."""
    # eliminate over unknown coins, tracking combos
    rows=[(v&~1,0) for v in mem]; 
    fl=[v for c in vecs for v in c]
    rows+=[(v&~1,1<<i) for i,v in enumerate(fl)]
    piv={}; ker=[]
    for v,t in rows:
        while v:
            b=v.bit_length()
            if b not in piv: piv[b]=(v,t); break
            v^=piv[b][0]; t^=piv[b][1]
        if v==0 and t: ker.append(t)
    om=lambda a,b:sum((a>>2*i&1)&(b>>2*i+1&1)^(a>>2*i+1&1)&(b>>2*i&1) for i in range(len(vecs)))&1
    M=[sum(om(a,b)<<k for k,b in enumerate(ker)) for a in ker]; r=0
    while M:
        x=M.pop()
        if x:
            r+=1; l=x&-x; M=[y^x if y&l else y for y in M]
    return r
def scan(data,edit=None,extra=None):
    w=build(data,edit); mx=0; 
    ids=list(w.pul)
    for _ in range(w.period*len(data)+6):
        # memory: every g ever set, and all consulted cells' q (they equal g); partner of M left out while M rests
        mem=[c[2] for c in w.pul.values()]+[w.rest[3][0]]
        cells=[c[:2] for c in w.pul.values()]+[w.rest[x][:2] for x in(1,2,4,5)]
        mx=max(mx,nullrank(cells,mem)); w.tick()
    return mx
D=list(product((0,1),repeat=2))
print('max form rank, ordinary, all 16 two-run data:',max(scan(d) for d in product(D,repeat=2)))
def spy(p):
    def e(w,P):
        Q=[]
        for n,c in P:
            Q.append((n,c))
            if n=='load S': Q.append(('spy',[0,0 if p else w.coin(),0,W(S='b')]))
        return Q
    return e
for k in(0,1):
    res=[]
    for d in product(D,repeat=1):
        w=build(d,spy(k)); qS=[c for c in w.pul.values() if c[3]==W(S='w')][0][0]
        sp=[c for c in w.pul.values() if c[3]==W(S='b')][0]
        out,w=outputs(d,spy(k)); 
        spq=[c for c in w.pul.values() if c[3]==W(S='b')][0][0]
        res.append((d[0],'spy has q_S',spq==qS or bin(spq),'output=h',out[0]==d[0][0]))
    print('spy with',('fair','known')[k],'partner:',res,'machine right:',sum(good(d,spy(k)) for d in product(D,repeat=2)),'of 16; form rank',scan([(0,1)],spy(k)))
# misuse of the deciding step: consult the linked pair, then let its partner bits work again; all supplies balanced
def misuse(w,P):
    Q=[]
    for n,c in P:
        if n=="R'": c=[c[0],c[1],0,W(X='b',S='b',O='w')]
        Q.append((n,c))
        if n=="R'": Q+=[('y',[0,w.coin(),0,W(X='c',O='c')])]   # one pulse: g = q_R + (q_R' after recording)
    return Q
for d in D:
    w=build([d],misuse); qS=w.pul[0][0]; start=nullrank([c[:2] for c in w.pul.values()]+[z[:2] for z in w.rest.values()],[])
    out,w=outputs([d],misuse); y=[c for c in w.pul.values() if c[3]==W(X='c',O='c')][0]
    print('misuse',d,'start rank',start,' g = q_S:',y[2]==qS,' output=h:',out[0]==d[0])
