"""Independent R1 controls. Standard library, no imports from the proposed proofs."""
from collections import Counter
from functools import reduce
from itertools import product, permutations
from json import dumps
from math import prod
from operator import xor

def inner(x,y):
    return (x & y).bit_count() & 1

def pair(x,y):
    return inner((x << 1) & 0xAA | (x >> 1) & 0x55,y)

def sp4():
    # Encode q,p of source in bits 0,1, apparatus in 2,3.
    subspaces = ((0,), (0,1), (0,2), (0,3), (0,1,2,3))
    stats=Counter()
    for a,b,c,d in permutations(range(1,16),4):
        if not (pair(a,b) and pair(c,d)): continue
        if pair(a,c) or pair(a,d) or pair(b,c) or pair(b,d): continue
        images = [0,a,b,a^b]
        images += [x^e for e in (c,d,c^d) for x in images[:4]]
        assert sorted(images)==list(range(16))
        stats['maps']+=1
        for S,V in product(subspaces,repeat=2):
            z = [{images[s+4*v]>>2 for v in V} for s in S]
            h = len({images[4*v]&3 for v in V}).bit_length()-1
            delta = int(len(S)==4 and not pair(a&3,b&3))
            k = int(len(V)==1)
            count = len({frozenset(t) for t in z})
            assert count <= 1 << (k+h+delta)
            stats['disturbance_cases']+=1
            miss = sum((images[s+4*v]&3)!=s for s in S for v in V)
            if miss:
                assert 2*miss>=len(S)*len(V)
                if 2*miss==len(S)*len(V): stats['half']+=1
                if count > (1<<k): stats['leaks_if_disturbed']+=1
                continue
            stats['transparent_cases']+=1
            assert count<=1<<k
            assert all(len(t)==len(V) for t in z)
            assert all(t==u or not t&u for t in z for u in z)
            if len(S)==4:
                labels = [set(i for i,t in enumerate(z) if y in t)
                          for y in set.union(*z)]
                bits = [all(len({inner(i,m) for i in t})==1 for t in labels) for m in (1,2,3)]
                assert sum(bits)<=k and all(len(t)*count==4 for t in labels)
                if bits[-1]: stats['only_parity']+=1
                if bits[0]: stats['only_X']+=1
                if bits[1]: stats['only_Y']+=1
    assert stats['maps']==720 and stats['disturbance_cases']==18000
    assert all(stats[x] for x in ('half','leaks_if_disturbed','only_parity','only_X','only_Y'))
    return dict(stats)

def weights(n):
    # Ordered four-cell laws at denominator n, allowing empty cells.
    for a in range(n+1):
        for b in range(n-a+1):
            for c in range(n-a-b+1):
                yield a,b,c,n-a-b-c

def exponential(counts):
    # For total N, this is 2^(N*(log2(N)-H)). Zero cells contribute one.
    return prod(x**x for x in counts)

def bounds():
    # Two q-control copies with conjugate back-reaction.
    # Test all pairs of images, including non-blanks.
    def gate(i):
        x,y,a,b,c,d = [(i>>j)&1 for j in range(6)]
        return x^d | ((y^b)<<1) | ((a^x)<<2) | b<<3 | ((c^y^b)<<4) | d<<5
    for i,j in product(range(64),repeat=2):
        assert pair(gate(i),gate(j))==pair(i,j)
    for s,w in product(range(4),repeat=2):
        i = s | (w&1)<<2 | (w&2)<<3
        assert gate(i)==s | ((w^s)&1)<<2 | ((w^s)&2)<<3
    tests=0
    decoders=list(product(range(4),repeat=4))
    for n in range(1,9):
        for law in weights(n):
            # Both source-independent errors and errors correlated with the
            # source by permuting cells conditionally. Each law has identical
            # conditional entropy and largest atom for every S.
            for rho in ((0,0,0,0), (0,1,2,3), (0,1,2,1)):
                counts=[[law[s^z^rho[s]] for z in range(4)] for s in range(4)]
                for read in decoders:
                    err=[0]*4
                    for s in range(4):
                        for z,g in enumerate(read):
                            err[g^s]+=counts[s][z]
                    assert max(err)<=4*max(law)
                    assert exponential(err)<=4**(4*n)*exponential(law)**4
                    if rho==(0,0,0,0) and read==(0,1,2,3):
                        assert err==[4*x for x in law]
                    tests+=1
    # Nonempty exterior-only branch vs selecting on the hidden preparation.
    trials=[(s,w,s^w) for s,w in product(range(4),repeat=2)]
    for mask in range(1,16):
        sub=[s for s,w,z in trials if mask>>z&1]
        assert len(set(Counter(sub).values()))==1 and len(set(sub))==4
    selected=[(s,z) for s,w,z in trials if w==0]
    assert len(selected)==4 and all(s==z for s,z in selected)
    # Marginally fair apparatus, conditionally carrying X in its parity.
    correlated=[(s,e) for s,e in product(range(4),repeat=2) if pair(3,e)==s&1]
    assert Counter(e for s,e in correlated)==dict.fromkeys(range(4),2)
    assert Counter(s for s,e in correlated)==dict.fromkeys(range(4),2)
    assert all(pair(3,e)==(s&1) for s,e in correlated)
    # Reconstruct the least integer cap at every point, without looping over caps.
    cells=points=0
    for n in range(1,29):
        best={}
        for w in weights(n):
            x,y=w[0]+w[1],w[0]+w[2]
            best[x,y]=min(max(w),best.get((x,y),n))
            cells+=1
        for (x,y) in product(range(n+1),repeat=2):
            cap=max((max(x,y,n-x,n-y)+1)//2, abs(x-y),abs(x+y-n))
            assert best[x,y]==cap
            points+=1
    return dict(decoder_trials=tests, exterior_selection_events=15,
                hidden_selection=[len(selected),len(trials)], cap_laws=cells, cap_points=points)

def eliminate(rows):
    piv={}
    for x in rows:
        while x:
            i=x&-x
            if i not in piv:
                piv[i]=x
                break
            x^=piv[i]
    return piv

def rank(rows):
    return len(eliminate(rows))

def reduce_mod(row,piv):
    for bit in sorted(piv):
        if row&bit: row ^= piv[bit]
    return row

def price(n,checks):
    # Evaluate the radical by constructing the primal variation basis,
    # then taking the intersection dimension with its symplectic orthogonal.
    piv=eliminate(checks)
    assert len(piv)==len(checks)
    variation=[]
    for j in range(2*n):
        x=1<<j
        if x in piv: continue
        for bit in sorted(piv,reverse=True):
            if inner(x,piv[bit]): x |= bit
        variation.append(x)
    mask=((1<<(2*n))-1)//3
    dual=[((x&mask)<<1)|((x>>1)&mask) for x in checks]
    assert len(variation)+len(dual)==2*n
    radical=2*n-rank(variation+dual)
    assert (len(dual)-radical)%2==0
    return (len(dual)-radical)//2,radical

def q(v): return 1<<(2*v)
def p(v): return 2*q(v)
ring_mask=(1<<24)-1
given=[q(v) for v in range(1,11)]+[p(11)]

class Experiment:
    def __init__(self):
        self.edges=[set() for _ in range(12)]
        self.checks=[]
        for i in range(12): self.link(i,(i+1)%12)

    def vertex(self):
        self.edges.append(set())
        return len(self.edges)-1

    def link(self,i,j):
        assert i!=j and j not in self.edges[i]
        self.edges[i].add(j)
        self.edges[j].add(i)

    def paths(self,L,drives,tied):
        out=[]
        for i in range(1,L+1):
            a,b=self.vertex(),self.vertex()
            if i==1:
                for v in drives:
                    self.link(a,v)
                    self.link(b,v)
            else:
                self.link(out[-1][0],a)
                self.link(out[-1][1],b)
            if i<=tied:
                self.checks.extend([q(a)^q(b),p(a)^p(b)])
            out.append((a,b))
        return [None]+[a for a,b in out]

    def line(self,L):
        vs=[self.vertex() for i in range(L)]
        for a,b in zip(vs,vs[1:]): self.link(a,b)
        return vs

    def run(self,T):
        # Push a full formal basis through the installation.
        Q,P=[list(map(f,range(len(self.edges)))) for f in (q,p)]
        hist=[]
        for _ in range(T+1):
            hist.append((Q,P))
            Q,P=[reduce(xor,(Q[j] for j in edges),P[i])
                 for i,edges in enumerate(self.edges)],Q
        return hist

def inspect(g,T,ports,baseline,cut,negative):
    N=len(g.edges)-12
    state=g.run(T)
    passive=Experiment().run(T)
    piv=eliminate(g.checks)
    assert len(piv)==baseline
    changes=[]
    for t in range(T+1):
        diffs=[live^bare for a,b in zip(state[t],passive[t])
               for live,bare in zip(a,b)]
        if any(reduce_mod(x,piv) for x in diffs): changes.append(t)
    assert (changes[0] if changes else None)==negative
    current=state[cut][0]
    u,v=[current[i] for i in ports]
    assert not reduce_mod((u&ring_mask)^q(0),eliminate(given))
    assert not reduce_mod((v&ring_mask)^p(0),eliminate(given))
    e,f=[x&~ring_mask for x in (u,v)]
    words=state[cut][0][12:]+state[cut][1][12:]
    strata=[]
    for k,cal in [(0,[]),(1,[e]),(1,[f]),(1,[e^f]),(2,[e,f])]:
        checks=g.checks+cal
        cost,radical=price(N,[x>>24 for x in checks])
        assert cost==k
        labels=rank(words+checks+given)-2*N-len(given)
        assert labels==k
        strata.append((cost,radical,labels))
    assert rank(g.checks+[e,f])==baseline+2
    return state,dict(vertices=N+12,checks=baseline,
                      strata=strata,error_weights=[e.bit_count(),f.bit_count()],
                      first_possible_disturbance=negative)

def small(menu):
    g=Experiment()
    J=g.vertex()
    g.checks.append(q(J))
    A=g.paths(8,[8],8)
    B=g.paths(8,[9,A[1]],8)
    C=g.paths(8,[B[3],B[2]],6)
    H=g.paths(8,[J]+[B[i] for i in (3,2) if menu>>(3-i)&1],6)
    g.checks.extend(q(d[8])^p(d[7]) for d in (C,H))
    state,res=inspect(g,9,(B[3],B[2]),59,6,9)
    piv=eliminate(g.checks)
    out=state[6][0]
    x,y=out[B[3]],out[B[2]]
    assert not reduce_mod(out[J],piv)
    assert not reduce_mod(state[7][0][C[1]]^x^y,piv)
    assert not reduce_mod(state[7][0][H[1]]^(x if menu&1 else 0)^(y if menu&2 else 0),piv)
    assert J in g.edges[H[1]] and J not in g.edges[C[1]]
    assert len(g.edges)==77
    return res

def adjacent():
    g=Experiment()
    a,b,kick=[g.paths(31,[i],31) for i in (9,8,8)]
    j,clock=g.line(45),g.line(45)
    x_inputs=[a[4],a[6],a[10],a[12]]
    y_inputs=[a[9],a[11],b[10],b[12]]
    X,Y,R=[g.paths(1,drives,1)[1] for drives in
           (x_inputs,y_inputs,x_inputs+[j[25],j[27]])]
    wx,wy,wr=[g.paths(31,[i],31) for i in (X,Y,R)]
    use=g.paths(1,[wx[1],wx[3],wy[1],wy[3]],1)[1]
    reply=g.paths(1,[wr[1],wr[3]],1)[1]
    state,res=inspect(g,16,(X,Y),382,14,None)
    assert len(g.edges)==484 and res['error_weights']==[85,107]
    checks=list(g.checks)
    for i,(port,t) in enumerate(((X,14),(Y,14),(use,16),(R,14))):
        checks.append(state[t][0][port]&~ring_mask)
        assert price(472,[x>>24 for x in checks])[0]==i+1
    assert not any(w&q(X) for t in range(5) for w in state[t][0][:12])
    assert any(w&q(X) for w in state[5][0][:12])
    return res

if __name__=='__main__':
    assert __debug__
    assert price(1,[])==(0,0) and price(1,[1])==(0,1)
    assert price(1,[1,2])==(1,0)
    assert price(2,[2,1^4])==(1,0)  # a retained copy of the unknown q pad
    # Two pairs of twins, with and without a shared common state.
    matched=[q(0)^q(1),p(0)^p(1),q(2)^q(3),p(2)^p(3)]
    assert price(4,matched)==(0,4)
    assert price(4,matched+[q(0)^q(2),p(0)^p(2)])==(2,2)
    checks=dict(symplectic=sp4(),laws=bounds(),menus=[small(i) for i in range(4)],
                adjacent=adjacent())
    print(dumps(checks,sort_keys=True,indent=2))
