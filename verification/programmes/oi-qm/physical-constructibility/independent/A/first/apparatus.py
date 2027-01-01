"""Exact, bit-sliced synchronous simulation. No third-party modules."""
import json
from collections import Counter

def require(predicate,reason):
    if not predicate: raise ValueError(reason)

class Graph:
    def __init__(self):
        self.nb=[set() for _ in range(12)]
        self.match=[]
        for v in range(12): self.edge(v,(v+1)%12)
    def edge(self,u,v):
        require(u!=v,'self edge')
        for a,b in ((u,v),(v,u)):
            if b in self.nb[a]: self.nb[a].remove(b)
            else: self.nb[a].add(b)
    def new(self):
        self.nb.append(set())
        return len(self.nb)-1
    def pair(self):
        self.match.append((self.new(),self.new()))
        return self.match[-1]
    def wire(self,src,n):
        w=[src]
        for i in range(n):
            v=self.new()
            if w[-1] is not None: self.edge(w[-1],v)
            w.append(v)
        return w
    def twins(self,src,n=31):
        a,b=self.wire(src,n),self.wire(src,n)
        self.match.extend(zip(a[1:],b[1:]))
        return a,b
    def tap(self,dst,wire,lag):
        require(2<=lag<len(wire)-1,'tap length')
        for v in dst:
            for d in [lag-1,lag+1]: self.edge(v,wire[d])
    def counts(self):
        return dict(vertices=len(self.nb),edges=sum(map(len,self.nb))//2,
                    maxdegree=max(map(len,self.nb)))
    def run(self,q,p,tmax,loads=(),modify=None):
        n=len(self.nb)
        a,b=q+[0]*(n-12),p+[0]*(n-12)
        for v,x,y in loads: a[v],b[v]=x,y
        out=[]
        for t in range(tmax+1):
            if modify: modify(t,a,b)
            out.append(a[:])
            c=b[:]
            for v,S in enumerate(self.nb):
                for u in S: c[v]^=a[u]
            b,a=a,c
        return out

class Adjacent(Graph):
    """9 and 8 only. J, F separate launch lines. Twin leaf on each use."""
    def __init__(self):
        super().__init__()
        a,b=self.twins(9)[0],self.twins(8)[0]
        self.front=(b,a)
        self.kick=self.twins(8)[0][3]
        self.x,self.y,self.r=self.pair(),self.pair(),self.pair()
        self.query=self.wire(None,45)[1:]
        self.clock=self.wire(None,45)[1:]
        for v in (self.x,self.r):
            self.tap(v,a,11)
            self.tap(v,a,5)
        self.tap(self.y,a,10)
        self.tap(self.y,b,11)
        self.tap(self.r,[None]+self.query[1:],26)
        self.wx,self.wy,self.wr=[self.twins(v[0])[0] for v in (self.x,self.y,self.r)]
        self.use,self.reply=self.pair(),self.pair()
        for w in (self.wx,self.wy): self.tap(self.use,w,2)
        self.tap(self.reply,self.wr,2)
    def loads(self,j,k,one,flip=0,alpha=0,beta=0,rho=0):
        # A right-travelling pulse starting at 12 and a second from 0.
        out=[(self.query[12],j,0),(self.query[11],0,j),(self.query[0],k,0),
             (self.clock[12],one,0),(self.clock[11],0,one),(self.clock[0],one,0),
             (self.kick,flip,0)]
        for pair,program in ((self.x,alpha),(self.y,beta),(self.r,rho)):
            out.extend((v,program,0) for v in pair)
        return out

class Synthetic(Graph):
    """Extra roots. Imitate all twelve currents of a preset trace at delay 2."""
    def __init__(self):
        super().__init__()
        w={r:self.twins(r)[0] for r in (0,5,6,8,9,10,11)}
        self.z=self.pair()
        self.tap(self.z,w[9],2)
        for s in (4,6,8,10):
            for r,shift in ((6,-1),(8,-1),(10,-1),(5,0),(6,1),(8,1),(0,1),(11,2)):
                self.tap(self.z,w[r],2+s+shift)
        self.wz=self.twins(self.z[0])[0]
        self.x,self.y=self.pair(),self.pair()
        self.tap(self.x,self.wz,13)
        self.tap(self.x,self.wz,7)
        self.tap(self.y,self.wz,12)
        self.wx,self.wy=[self.twins(v[0])[0] for v in (self.x,self.y)]
        self.use=self.pair()
        self.tap(self.use,self.wx,2)
        self.tap(self.use,self.wy,2)

def ref(q,p,forced,kind):
    # Independent cyclic-index rule and continuation.
    rows=[]
    for t in range(31):
        if t==3:
            if kind=='set': q[8]=forced
            if kind=='xor': q[8]^=forced
        rows.append(q[:])
        q,p=[p[i]^q[i-1]^q[(i+1)%12] for i in range(12)],q
    return rows

def rootcheck(run,expected):
    return all(row[:12]==b for row,b in zip(run,expected,strict=True))

def counts(words,n):
    bins=Counter(sum(((x>>i)&1)<<j for j,x in enumerate(words)) for i in range(n))
    return [len(bins),min(bins.values()),max(bins.values())]

def findfirst(z,ref):
    return [(t,(d&-d).bit_length()-1) for t,(x,y) in enumerate(zip(z,ref,strict=True)) if (d:=x^y)][:1]

def main():
    n=8192
    all1=(1<<n)-1
    def var(k):
        block=1<<k
        return all1//((1<<block)+1)<<block
    x,y=var(0),var(1)
    q,p=[x]+[0]*10+[var(2)],[y]+[var(i) for i in range(3,13)]+[0]
    wideq,widep=[1<<i for i in range(12)],[1<<i for i in range(12,24)]
    require(counts(q+p,n)==[n,1,1],'stock multiplicity')
    controls={}
    ring=Graph()
    direct,ideal,flip=[ref(q[:],p,all1 if k=='xor' else 0,k) for k in ('free','set','xor')]
    for qi,pi in ((q,p),(wideq,widep)):
        require(rootcheck(ring.run(qi,pi,30),ref(qi[:],pi,0,'free')),'ring baseline')
    d=direct[3][8]
    require(d==q[11]^p[6]^p[8]^p[10] and d.bit_count()==4096,'missing bit')
    for k,exp in [(0,ideal),(all1,ref(q[:],p,all1,'set'))]:
        require((exp[3][9]^exp[9][9],exp[4][9]^k)==(x,y),'preset diagnostic')
        require(counts(exp[2]+exp[3],n)==[n,1,1],'restricted injectivity')
    controls['logs']={}
    for name,history in (('passive',direct),('ideal0',ideal),('flip',flip)):
        log=[row[9] for row in history[:12]]
        controls['logs'][name]=dict(order='log,log+X,log+Y,log+X+Y',
          counts=[counts(log+rest,n) for rest in ([],[x],[y],[x,y])])
    require(controls['logs']['flip']==controls['logs']['passive'],'common phase shift')
    controls['adjacent']=counts([row[v] for row in direct[:12] for v in (8,9)],n)
    require(controls['adjacent']==[n,1,1],'adjacent tomography')
    controls['resetPair']=[counts(ideal[2]+ideal[3],n),counts([d,y],n)]
    static=Graph()
    m=static.new()
    for i in (6,8,10):static.edge(i,m)
    fixed=static.run(q,p,30)
    require(rootcheck(fixed[:3],direct[:3]),'static launch')
    require(fixed[2][m]==d and fixed[3][8]==0,'static raw reset')
    require(all(fixed[3][i]^direct[3][i]==(d if i in (6,8,10) else 0)
                for i in range(12)),'static collateral')
    require(fixed[4][9]==direct[4][9],'two perturbations cancel')
    rawlog=[row[9] for row in fixed]
    controls['static']=dict(graph=static.counts(),d_mismatch_q10=d.bit_count(),
        weights_3_9_x=(all1^fixed[3][9]^fixed[9][9]^x).bit_count(),
        weight_4_y=(all1^fixed[4][9]^y).bit_count(),
        classes_0_30=[counts(rawlog+rest,n) for rest in ([],[x],[y],[x,y])])
    g=Adjacent()
    z=Synthetic()
    controls['graphs']={'adjacent':g.counts(),'synthetic':z.counts()}
    # Hitting a common input after the cut must not affect the credited uses.
    def sabotage(c):
        def event(t,a,b):
            if t>=c:
                for v in range(12): a[v],b[v]=q[v]^all1,p[v]^all1
        return event
    def hits(v):return (all1^v).bit_count()
    bins=[(a,b,(x if a else all1^x)&(y if b else all1^y)) for a in (0,1) for b in (0,1)]
    record=g.run(q,p,10)
    controls['adjacent_visible_cut']={}
    for c in (9,10):
        data=[record[c][w[d2]] for d2 in range(c,0,-1) for w in g.front]
        require(data==[r[v] for r in direct[:c] for v in (8,9)],'double tape')
        controls['adjacent_visible_cut'][c]=counts(data,n)
    directweights=[]
    for f in (0,all1):
      for j in (0,all1):
       for k in (0,all1):
        loads=g.loads(j,k,all1,f)
        run=g.run(q,p,30,loads)
        cutrun=g.run(q,p,16,loads,sabotage(10))
        require(rootcheck(run,flip if f else direct),'fixed kick or passive load')
        for t,J in [(14,j),(26,k)]:
            for w in ([run,cutrun] if t==14 else [run]):
                for pair,val in ((g.x,x),(g.y,y),(g.r,x^J)):
                    require(all(w[t][u]==val for u in pair),'actual endpoints')
                require(w[t][g.clock[26]]==all1,'timing pulse')
                require(w[t+1][g.wx[1]]==x and w[t+1][g.wy[1]]==y,'memory')
                require(all(w[t+2][u]==x^y for u in g.use),'joint use')
                require(all(w[t+2][u]==x^J for u in g.reply),'reply transmission')
        if not f and not k:
            r=run[14][g.r[0]]
            directweights.append(dict(j=int(bool(j)),ok=hits(r^(y if j else x)),
                by_xy=[(a,b,mask.bit_count(),(mask&(all1^r^(y if j else x))).bit_count())
                    for a,b,mask in bins]))
    controls['byQuery']=directweights
    external=0
    for j in (0,all1):
      for k in (0,all1):
        first=g.run(q,p,30,g.loads(j,k,all1))
        def give(t,a,b):
            if t in (10,22):
                require(a[g.query[22]]==b[g.query[21]]==0,'nonblank injection')
                a[g.query[22]]=b[g.query[21]]=j if t==10 else k
        served=g.run(q,p,30,g.loads(0,0,all1),give)
        require(all(first[t][v]==served[t][v] for v in range(len(g.nb)) if v not in g.query
                    for t in range(31)),'external boundary differs')
        # Two independent specimens. Separate variation from zero in both
        # components suffices because propagation and source replacement
        # are linear in both. Receiver and all its by-products remain installed.
        for a,b,c,d2 in ((q,p,[0]*12,[0]*12),([0]*12,[0]*12,q,p)):
            def replace(t,Q,P):
                give(t,Q,P)
                if t==12: Q[:12]=c; P[:12]=d2
            fresh=g.run(a,b,28,g.loads(0,0,all1),replace)
            for t,J,xx,yy in ((14,j,a[0],b[0]),(26,k,c[0],d2[0])):
                require((fresh[t][g.x[0]],fresh[t][g.y[0]],fresh[t][g.r[0]],
                     fresh[t+2][g.use[0]],fresh[t+2][g.reply[0]])==
                     (xx,yy,xx^J,xx^yy,xx^J),'replacement collision')
            external+=1
    controls['replacement_blocks']=external
    controls['paired_entry_scripts_equal_to_30']=4
    controls['secondary']=[]
    for a in (0,all1):
     for b in (0,all1):
      for r in (0,all1):
        w=g.run(q,p,16,g.loads(0,0,all1,alpha=a,beta=b,rho=r))
        e,h=w[14][g.x[0]]^x,w[14][g.y[0]]^y
        require((e,h,w[14][g.r[0]]^x)==(a,b,r),'independent offsets')
        if not r: controls['secondary'].append([hits(e),hits(h),hits(e|h)])
    zr=z.run(q,p,30)
    zlog=[row[z.z[0]] for row in zr[2:14]]
    require(zlog==[row[9] for row in ideal[:12]],'synthetic transcript')
    require([zr[14][z.wz[12-i]] for i in range(12)]==zlog,'transcript retained')
    for s in [zr,z.run(q,p,20,modify=sabotage(14))]:
        require((s[18][z.x[0]],s[18][z.y[0]],s[20][z.use[0]])==(x,y,x^y),'synthetic use')
    require(rootcheck(zr,direct),'synth idle')
    # Wider domain and sensitivity controls. Each bit indexes a basis vector.
    wide=ref(wideq[:],widep,0,'free')
    widen=ref(wideq[:],widep,0,'set')
    wg=g.run(wideq,widep,30)
    wz=z.run(wideq,widep,30)
    ws=static.run(wideq,widep,30)
    require(rootcheck(wg,wide) and rootcheck(wz,wide),'every launch direction')
    controls['first_wide_fail_local_index_basis']=dict(
        static=findfirst([ws[3][8]],[0]),
        synthetic=findfirst([row[z.z[0]] for row in wz[2:14]],[row[9] for row in widen[:12]]),
        adjacentX=findfirst([wg[14][g.x[0]]],[wideq[0]]),
        adjacentY=findfirst([wg[14][g.y[0]]],[widep[0]]))
    require(all(controls['first_wide_fail_local_index_basis'].values()),'overreach falsifier')
    # Misloading a single receiver twin is observable. A changed source and
    # the resulting first difference are calculated, with no sign assumed.
    bad=g.run(q,p,30,[(g.x[0],all1,0)])
    badchange=[t for t in range(31) if bad[t][:12]!=direct[t]]
    require(badchange,'asymmetric load invisible')
    controls['badload_first_t']=badchange[0]
    # An equal-X,Y pair split by the earliest variable auxiliary path.
    two=g.run([0]*12,[0]*8+[1]+[0]*3,14)
    require(two[2][g.y[0]]==0,'surprise early output')
    sample=[v for v in range(12,len(g.nb)) if two[2][v]]
    require(sample and all(two[t][v]==0 for v in range(12,len(g.nb)) for t in range(2)),
        'first observed return')
    require(two[14][g.x[0]]==two[14][g.y[0]]==0,'same two labels')
    controls['p8_flip_first_aux_tick2_sites']=sample
    controls['late_weight_sum'] = sum(h['ok'] for h in directweights)
    controls['synthetic_secondary_marginals'] = [hits(zr[18][z.x[0]]^x),hits(zr[18][z.y[0]]^y)]
    print(json.dumps({'status':'checked','direct_trials_per_query':n,
        'wider_basis':24,'results':controls},sort_keys=True,indent=2))

if __name__=='__main__': main()
