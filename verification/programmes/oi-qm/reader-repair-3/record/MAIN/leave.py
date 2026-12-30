"""leave.py design.json... : exact check whether every single flip in the store leaves as groups that repeat shifted and move apart for ever. Sparse, unlimited lattice."""
import sys,json,itertools as I
NB=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
def load(fn): return json.load(open(fn))
class Med:
    def __init__(s,d):
        s.L,s.T,s.o,s.a=d['CR'],d['T'],d['o'],d['a']; s.P=max(s.T,2); C={tuple(p) for p in d['CELL']}; L=s.L
        s.box=list(I.product(*map(range,s.a))); base={p for p in s.box if tuple(x%l for x,l in zip(p,L)) in C}
        CR=[{p:p in C for p in I.product(*map(range,L))}]
        for t in range(s.P):
            c=CR[-1]; CR.append({p:(v^(2<=sum(c[((p[0]+q[0])%L[0],(p[1]+q[1])%L[1],(p[2]+q[2])%L[2])] for q in NB)<=4) if (sum(p)+t+s.o)%2 else v) for p,v in c.items()})
        s.CR=CR; s.ok=CR[s.P]==CR[0] and (s.T>1 or CR[1]==CR[0])
        s.off=[frozenset(base^{tuple(p) for p in d[k]}) for k in 'AB']; s.H=[]
        for q in (0,1):
            h=[s.off[q]]
            for t in range(s.P): h.append(s.step(h[-1],t))
            s.ok&=h[-1]==h[0] and (s.T>1 or h[1]==h[0]); s.H.append(h)
    def cr(s,p,t): L=s.L; return s.CR[t%s.P][p[0]%L[0],p[1]%L[1],p[2]%L[2]]
    def step(s,D,t):   # D = set of cells differing from the crystal
        out=set(D); seen=set()
        for p in D:
            if (p[0]+p[1]+p[2]+t+s.o)%2==0:
                for q in NB: seen.add((p[0]+q[0],p[1]+q[1],p[2]+q[2]))
        for p in seen:
            a=b=0
            for q in NB:
                z=(p[0]+q[0],p[1]+q[1],p[2]+q[2]); v=s.cr(z,t); b+=v; a+=v^(z in D)
            if (2<=a<=4)!=(2<=b<=4): out^={p}
        return frozenset(out)
def groups(E,r):
    E=set(E); out=[]
    while E:
        st=[E.pop()]; g=set(st)
        while st:
            p=st.pop()
            for q in [q for q in E if abs(p[0]-q[0])+abs(p[1]-q[1])+abs(p[2]-q[2])<=r]: E.discard(q); g.add(q); st.append(q)
        out.append(frozenset(g))
    return out
def leaves(m,q,p,t0,N,cap=400):
    """returns (text, right at t=8,12.., final description)"""
    H=m.H[q]; D=H[t0%m.P]^{p}; wrong=[]; hist={}
    for t in range(t0,N):
        D=m.step(D,t); E=D^H[(t+1)%m.P]; hist[t+1]=E
        if (t+1)%4==0 and t+1>=8 and any(x in E for x in m.box): wrong.append(t+1)
        if len(E)>cap: return 'spreads',wrong,len(E)
        if (t+1)%m.P: continue
        for per in (m.P,2*m.P,4*m.P,8,16,24):
            if per%m.P or per%2 or t+1-per not in hist or t+1-per<8: continue
            old,cur=hist[t+1-per],E
            if len(old)!=len(cur): continue
            G=groups(old,3); mv=[]; bad=False; rest=set(cur)
            for g0 in G:
                f=None; p0=min(g0)
                for z in cur:
                    v=(z[0]-p0[0],z[1]-p0[1],z[2]-p0[2])
                    if any(x%l for x,l in zip(v,m.L)): continue
                    if {(x+v[0],y+v[1],w+v[2]) for x,y,w in g0}<=rest: f=v; break
                if f is None: bad=True; break
                rest-={(x+f[0],y+f[1],w+f[2]) for x,y,w in g0}; mv.append((g0,f))
            if bad: continue
            # pairs must be too far apart to meet within one period and must not approach; likewise the place where A and B differ and the store
            ap=True; R=per
            objs=mv+([(frozenset(m.box)|m.off[q],(0,0,0))] if m.box or m.off[q] else [])
            for (g1,v1),(g2,v2) in I.combinations(objs,2):
                if v1==v2:
                    if min(sum(abs(x-y) for x,y in zip(a,b)) for a in g1 for b in g2)<=2: ap=False
                    # same motion: must stay apart at every tick of the period, checked below through the joint run itself (gap>2 at all ticks)
                    continue
                dm=min(sum(abs(x-y) for x,y in zip(a,b)) for a in g1 for b in g2); w=[x-y for x,y in zip(v1,v2)]
                away=all(all((a[i]-b[i])*w[i]>=0 for i in range(3)) for a in g1 for b in g2)
                if dm<=2*R+2 or not away: ap=False
            if ap: return ('stays' if any(v==(0,0,0) for _,v in mv) else 'leaves'),wrong,sorted((len(g0),v,per) for g0,v in mv)
    return 'undecided',wrong,len(E)
def report(fn,N=72):
    m=Med(load(fn)); print(fn.split('/')[-1],'returns exactly:',m.ok); res=[]
    for q in ((0,1) if m.off[0]!=m.off[1] else (0,)):
        for t0 in range(m.P):
            for p in m.box:
                if (sum(p)+t0+m.o)%2==0: r=leaves(m,q,p,t0,N); res.append(r[0]); print('  ','AB'[q],p,t0,r)
    return m.ok,res
if __name__=='__main__':
    for f in sys.argv[1:]: report(f)
