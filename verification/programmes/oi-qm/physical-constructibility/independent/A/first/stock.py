"""Independent backward response calculation on the same actual graph."""
import json
from apparatus import Adjacent, Graph, require

def rank(rows):
    pivot={}
    for x in rows:
        while x:
            k=x.bit_length()-1
            if k in pivot: x^=pivot[k]
            else:
                pivot[k]=x
                break
    return len(pivot)

def main():
    g=Adjacent()
    n=len(g.nb)
    mask=(1<<n)-1
    root=(1<<12)-1
    ring=root|(root<<n)
    X,Y=1,1<<n
    def pull(graph,r,t):
        while t:
            x,y=r&mask,r>>n
            z=y
            tmp=x
            while tmp:
                i=(tmp&-tmp).bit_length()-1
                for j in graph.nb[i]: z^=1<<j
                tmp^=1<<i
            r=z|(x<<n)
            t-=1
        return r
    def bracket(a,b):
        return (((a>>n)&b)^((b>>n)&a)).bit_count()&1
    def gram(rows):
        return [sum(bracket(a,b)<<i for i,b in enumerate(rows)) for a in rows]
    base=[1<<i for i in range(1,11)]+[1<<(11+n)]
    pairs=[(1<<(i+d))^(1<<(j+d)) for i,j in g.match for d in (0,n)]
    require(len(set(u for pair in g.match for u in pair))==2*len(g.match),'disjoint')
    require(rank(pairs)==len(pairs) and rank(gram(pairs+base))==0,'pair calibration')
    out=[pull(g,1<<i,t) for i,t in ((g.x[0],14),(g.y[0],14),(g.use[0],16),(g.r[0],14))]
    expected=[X,Y,X^Y,X]
    tests=[]
    for z,w in zip(out,expected):
        require(rank(base+[z&ring^w])==len(base),'passive source action')
        tests.append(z&~ring)
    # Back-propagate the inverse ring's two recovering forms.
    ringGraph=Graph()
    def inv(s,t):
        for _ in range(t):
            x,y=s&mask,s>>n
            u=x
            for i in range(12):
                if y>>i&1:
                    for j in ringGraph.nb[i]:u^=1<<j
            s=y|(u<<n)
        return s
    atsource=[inv(w,14) for w in (X,Y)]
    require([pull(ringGraph,z,14) for z in atsource]==[X,Y],'inversion')
    source=[pull(g,z,14) for z in atsource]
    require(rank(pairs+[source[0]^X,source[1]^Y])==len(pairs),'idle pullback')
    four=[source[0]^X,source[1]^Y,out[0]^X,out[1]^Y]
    require(gram(four)==[8,4,10,5],'paired lower invariant')
    require(rank(gram(four))==4,'four masks')
    strata=[]
    for k in range(5):
        H=base+pairs+tests[:k]
        strata.append(dict(auxiliary_constraints=rank(H)-len(base),
                     test_rows=k,pairing_rank=rank(gram(H))))
    require(strata[2]['pairing_rank']==4,'tight delivery')
    require(strata[2]['auxiliary_constraints']==len(pairs)+2,'threshold')
    # Source separation under arbitrary impulses at the post-acquisition cut.
    for i,t in [(g.x[0],14),(g.y[0],14),(g.r[0],14),(g.use[0],16),(g.reply[0],16)]:
        for c in range(10,t+1):
            require((pull(g,1<<i,t-c)&ring)==0,'post-cut intervention detected')
    # Recheck stock-only synthesis independently by backward rows on the
    # benchmark domain, and locate first field returned to each sensor.
    from apparatus import Synthetic
    syn=Synthetic()
    require(len(syn.nb)<2*n,'separate register size')
    def synth_pull(i,t):
        width=len(syn.nb)
        r=1<<i
        for _ in range(t):
            z=r>>width
            x=r&((1<<width)-1)
            for j in range(width):
                if x>>j&1:z^=sum(1<<k for k in syn.nb[j])
            r=z|(x<<width)
        return (r&root)|(((r>>width)&root)<<n)
    for t in range(12):
        expected=pull(ringGraph,1<<9,t)
        if t in (4,6,8,10): expected^=pull(ringGraph,1<<8,3)
        require(rank(base+[synth_pull(syn.z[0],t+2)^expected])==len(base),'synthetic record')
    # Exact joint region when calibration is an external supply of affine
    # blank tests at the two output ports. Uniformity over every legal coset
    # follows from equal fibre size and rank of the independent blank tests.
    rows=tests[:2]+[tests[0]^tests[1]]
    region=[]
    masks=[((),())]
    for i in range(3):
        for c in (0,1): masks.append(((i,),(c,)))
    for c in (0,1):
        for d in (0,1): masks.append(((0,1),(c,d)))
    for ids,cs in masks:
        H=base+pairs+[rows[i] for i in ids]
        cost=rank(gram(H))
        require(cost==2*len(ids),'wrong rank')
        errors=[(a,b) for a in (0,1) for b in (0,1)
                if all((a,b,a^b)[i]==c for i,c in zip(ids,cs,strict=True))]
        require(len(errors)==4>>len(ids),'affine fibres')
        region.append(dict(rank=cost,choices=ids,labels=cs,
            numerators=[sum(a==0 for a,b in errors),sum(b==0 for a,b in errors),
                        sum((a,b)==(0,0) for a,b in errors)],den=len(errors)))
    print(json.dumps(dict(region=region,status='checked',equal_pairs=len(g.match),gram_rows_low_column_first=gram(four),
         calibration=strata,aux_row_weights=[r.bit_count() for r in tests],
         postcut_ring_slices_tested=sum(t-9 for t in [14,14,14,16,16])),indent=2))
if __name__=='__main__':main()
