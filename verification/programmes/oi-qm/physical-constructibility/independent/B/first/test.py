"""Exact bit-parallel graph controls. Run with plain Python 3. No dependencies."""
from collections import Counter
from itertools import product
import json

N=1<<14
ALL=(1<<N)-1
def bit(i):
    m=1<<i
    return ALL//((1<<(2*m))-1)*(((1<<m)-1)<<m)

S=[bit(i) for i in range(14)]
X,Y,J=S[0],S[1],S[13]
wire=lambda i,k,d: ('arm',i,k,d)
out=lambda a,k: ('out',a,k)
send=lambda a,k,j,d: ('send',a,k,j,d) if d else out(a,k)
par=lambda d,k: ('par',d,k)
ring=list(range(12))

def graph(mode,ablate='',extra=None):
    edges={}
    def link(u,v):
        assert u!=v and v not in edges.get(u,[])
        edges.setdefault(u,[]).append(v)
        edges.setdefault(v,[]).append(u)
    def path(u,w):
        for v in w:
            link(u,v)
            u=v
    for i in ring:
        link(i,(i+1)%12)
    if mode=='ring':
        return edges
    for a,L in [('B',16),('Q',16),('clk',17)]:
        path((a,0),[(a,i) for i in range(1,L)])
    if extra:
        for a in 'xy':
            path((a,0),[(a,i) for i in range(1,16)])
    for i,k in product((8,9),range(2)):
        path(i,[wire(i,k,d) for d in range(1,36)])
    taps={'x':[(9,3),(9,9)],'y':[(9,4),(8,3)],'-':[],'h':[(8,2)],'z':[(9,2),(9,4)]}
    for a,k in product('xyR',range(2)):
        r=out(a,k)
        for j in range(2):
            path(r,[send(a,k,j,d) for d in range(1,36)])
        if extra and a!='R': link((a,0),r)
        for i,t in taps[mode if a=='R' else (extra[a] if extra else a)]:
            for d in [15-t,17-t]:
                if ablate=='one' and a=='y' and i==8 and k==1 and d==12: continue
                if ablate=='all8' and i==8: continue
                if ablate=='noecho' and d==17-t: continue
                if a=='R' and mode=='z' and d==13: continue  # identical taps cancel
                link(wire(i,0,d),r)
        if a=='R':
            link(('B',0),r)
            link(('Q',0),r)
    for d,k in product((0,4),range(2)):
        for a,delay in product('xy',(d,d+2)):
            if ablate!='bypass':
                link(par(d,k),send(a,0,0,delay))
    return edges

def load(g,rows=S,b=0,tag=ALL):
    q=dict.fromkeys(g,0)
    p=q.copy()
    q[0],p[0],q[11]=rows[:3]
    for i in range(1,11): p[i]=rows[i+2]
    if ('B',15) in g: q['B',15],q['clk',16]=b,tag
    return q,p

def step(g,q,p):
    v=p.copy()
    for i,nbr in g.items():
        for j in nbr: v[i]^=q[j]
    return v,q

def run(g,b=0,when=13,revisit=False,reservoir=False,blip=False):
    q,p=load(g,b=ALL*b)
    if reservoir: q['Q',15]=J
    h=[]
    for t in range(30):
        if t==when and not reservoir and ('Q',2) in q: q['Q',2]^=J
        if t>=13 and revisit:
            for i in ring: q[i]=0
        if blip and t==0: q[wire(8,0,1)]=ALL
        h.append(q)
        q,p=step(g,q,p)
    return h

ref=run(graph('ring'))
def histogram(samples):
    masks=[ALL]
    for v in samples:
        masks=[m for r in masks for m in [r&v,r&(ALL^v)] if m]
    return [len(masks),sorted(set(m.bit_count()//2 for m in masks))]
def output(h,t=16):
    return [h[t][out(a,0)] for a in 'xyR']
def measures(h,t=16):
    x,y,r=output(h,t)
    good=lambda a,b: ALL^a^b
    m,n=good(x,X),good(y,Y)
    first=next((t for t in range(len(h)) if any(h[t][i]!=ref[t][i] for i in ring)),None)
    arm=next((t for t in range(1,len(h)) if any(h[t][wire(i,0,1)]!=h[t-1][i] for i in [8,9])),None)
    return dict(firstRing=first,firstArm=arm,
        both8192=[z.bit_count()//2 for z in [m,n,m&n]],
        late8192=[(good(r,X)&(ALL^J)).bit_count(),(good(r,Y)&J).bit_count()])
def table(h):
    x,y,r=output(h)
    for i,j,k in product(range(2),repeat=3):
        mask=(X if i else ALL^X)&(Y if j else ALL^Y)&(J if k else ALL^J)
        assert mask.bit_count()==2048
        yield (mask&(ALL^r^(Y if k else X))).bit_count()

def general(g):
    """24 unconstrained ring coordinates plus all four known signal coordinates."""
    q=dict.fromkeys(g,0)
    p=q.copy()
    for i in ring: q[i],p[i]=1<<i,1<<(i+12)
    q['Q',15],q['B',15],q['clk',16],q['Q',2]=(1<<i for i in range(24,28))
    q0,p0=q.copy(),p.copy()
    r=graph('ring')
    a={i:q[i] for i in ring}
    b={i:p[i] for i in ring}
    for t in range(1,20001):
        q,p=step(g,q,p)
        a,b=step(r,a,b)
        assert all(q[i]==a[i] for i in ring)
        if t%12==0 and q==q0 and p==p0:
            return t
    raise AssertionError("no simultaneous period under test bound")

res={}
for mode in '-xy':
    g=graph(mode)
    P=general(g)
    cost={'vertices':len(g),'edges':sum(map(len,g.values()))//2,
          'degree':max(map(len,g.values())),'periodBound':P}
    for b in range(2):
        h=run(g,b)
        for t in range(30):
            for i in ring: assert h[t][i]==ref[t][i]
            for i in [8,9]:
                for d in range(1,36):
                    expected=ref[t-d][i] if t>=d else 0
                    assert all(h[t][wire(i,k,d)]==expected for k in range(2))
            assert h[t]['clk',0]==(ALL if t in [16,18] else 0)
        for a,z in zip('xyR',[X,Y,{'x':X,'y':Y,'-':0}[mode]^J^(ALL*b)]):
            for k in range(2):
                assert h[16][out(a,k)]==z
                for j in range(2):
                    for d in range(1,14):
                        assert h[16+d][send(a,k,j,d)]==z
        assert output(h,28)[:2]==[X,Y]
        for d,k in product([0,4],range(2)):
            assert h[17+d][par(d,k)]==X^Y
        for ctrl in [run(g,b,revisit=True),run(g,b,reservoir=True),run(graph(mode,'bypass'),b)]:
            assert output(ctrl)==output(h)
        res[mode+str(b)]={'ready':cost,'correctPer2048_xyJ':list(table(h)),**measures(h)}
if True:
    h=run(graph('y'),1)
    cut=h[13]
    tr=lambda i,n:[cut[wire(i,0,13-t)] for t in range(n)]
    z=ref[3][8]^ref[3][10]
    res['classesAndFiber8192']={
        '9':histogram(tr(9,12)),
        '9+z':histogram(tr(9,12)+[z]),
        '9+8tick3':histogram(tr(9,12)+[cut[wire(8,0,10)]]),
        '9+8':histogram(tr(9,12)+tr(8,12)),
        'delivery':histogram(output(h)[:2])}
    witness=(1<<1)|(1<<8)
    assert not any(((v>>witness)^v)&1 for v in tr(9,12))
    assert all(((v>>witness)^v)&1 for v in [cut[wire(8,0,10)],output(h)[1]])
    res['faults']={a:measures(run(graph('y',a),1)) for a in ['one','all8','noecho']}
    res['faults'].update(early=measures(h,15),late=measures(h,17),
        lateJ=measures(run(graph('y'),1,when=14)),badBlank=measures(run(graph('y'),1,blip=True)))

# Family of deterministic ready graphs for the simultaneous task.
attained={}
bound=[0,0,0]
for a,b in product('-xy',repeat=2):
    g=graph('x',extra={'x':a,'y':b})
    bound=list(map(max,bound,[len(g),sum(map(len,g.values()))//2,max(map(len,g.values()))]))
    for u,v in product(range(2),repeat=2):
        q,p=load(g)
        q['x',15],q['y',15]=u*ALL,v*ALL
        expected=tuple({'-':0,'x':X,'y':Y}[mode]^(bit*ALL) for mode,bit in [(a,u),(b,v)])
        ex,ey=expected
        for t in range(22):
            assert all(q[i]==ref[t][i] for i in ring)
            if t==16:
                assert tuple(q[out(letter,0)] for letter in 'xy')==expected
            if t in [17,21]:
                assert q[par(t-17,0)]==ex^ey
            if t in [17,20]:
                assert tuple(q[send(letter,0,0,t-16)] for letter in 'xy')==expected
            q,p=step(g,q,p)
        m,n=ALL^ex^X,ALL^ey^Y
        key=','.join(str(z.bit_count()//2) for z in [m,n,m&n])
        attained.setdefault(key,[a,u,b,v])
assert len(attained)==11
res['secondaryExtension']={'bound':bound,'counts8192':attained}

# Exact two-use control. Sufficient to test a linear basis including two
# independent sets of launches and request bits. Swap out ring at P,
# then swap the surviving old request for the fresh late request at P+13.
for mode in ['x','y']:
    g=graph(mode)
    P=res[mode+'0']['ready']['periodBound']
    sets=[[1<<(14*k+i) for i in range(14)] for k in range(2)]
    bias,clock=1<<28,1<<29
    q,p=load(g,sets[0],bias,clock)
    for t in range(P+22):
        if t==P:
            q0,p0=load(g,sets[0],bias,clock)
            assert all((q[i],p[i])==(q0[i],p0[i]) for i in ring)
            q1,p1=load(g,sets[1],bias,clock)
            for i in ring: q[i],p[i]=q1[i],p1[i]
        if t%P==13:
            if t>P:
                assert q['Q',2]==sets[0][13]
                q2,p2=q1,p1
                for _ in range(13): q2,p2=step(g,q2,p2)
                assert p==p2 and all(q[i]==q2[i] for i in g if i!=('Q',2))
            q['Q',2]=sets[t//P][13]
        if t%P in [16,17,20,21]:
            rows=sets[t//P]
            desired=[rows[0],rows[1],rows[mode=='y']^bias^rows[13]]
            if t%P==16: assert [q[out(i,0)] for i in 'xyR']==desired
            if t%P in [17,20]:
                assert [q[send(i,0,0,t%P-16)] for i in 'xyR']==desired
            if t%P in [17,21]: assert q[par(t%P-17,0)]==rows[0]^rows[1]
        q,p=step(g,q,p)
    res[mode+'TwoUses']={'period':P,'coverage':'two independent 13+1 inputs and bias, clock'}

# Free decoder as a mathematical control. Tables indexed by 2X+Y or
# 4X+2Y+R where R=X xor J. Includes every truth table of the given arity.
def decoder(k):
    counts=set()
    for table in range(1<<(1<<k)):
        hits=[0,0]
        for x,y,j in product(range(2),repeat=3):
            w=2*x+y
            if k==3: w=w*2+(x^j)
            hits[j]+=((table>>w)&1)==[x,y][j]
        counts.add(tuple(hits))
    return sorted(counts)
res['externalDecoderPer4']={k:decoder(k) for k in [2,3]}
assert (3,3) in decoder(2) and (4,4) not in decoder(2) and (4,4) in decoder(3)

for mode in ['h','z']:
    g=graph(mode)
    h=run(g)
    d=ref[2][8] if mode=='h' else ref[2][9]^ref[4][9]
    assert d==(S[9]^S[11] if mode=='h' else Y^S[8])
    assert output(h)==[X,Y,d^J]
    for t in range(30):
        assert all(h[t][i]==ref[t][i] for i in ring)
    for t in [17,21]:
        assert h[t][par(t-17,0)]==X^Y
    for t in [17,20]:
        assert h[t][send('R',0,0,t-16)]==d^J
    groups=[]
    for a in range(2):
        mask=ALL&~X&~J&~S[11]&(S[9] if a else ~S[9])
        assert mask.bit_count()==1024
        groups.append([(mask&v).bit_count() for v in output(h)])
    res[mode+'diag']={'onesXYRper1024_H000_H100':groups,'edges':sum(map(len,g.values()))//2,
        'degree':max(map(len,g.values())),**measures(h)}
print(json.dumps(res,sort_keys=True,indent=2))
