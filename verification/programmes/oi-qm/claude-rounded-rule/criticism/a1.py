# CR own code for A. Move = (x tuple of cells, w tuple of steps); everything from the definitions.
import itertools as it, collections as co, sys
D={'0':(0,0),'1':(1,0),'2':(-1,0),'3':(0,1),'4':(0,-1)}; S='01234'; R=dict(zip('01234','02143'))
b=2;k=1
def dist(p,q): return abs(p[0]-q[0])+abs(p[1]-q[1])
def nb(x): return sum(dist(p,q)==1 for p,q in it.combinations(x,2))
def go(x,w,s=1): return tuple((p[0]+s*D[c][0],p[1]+s*D[c][1]) for p,c in zip(x,w))
def ke(w): return sum(c!='0' for c in w)
def mom(w): return (sum(D[c][0] for c in w),sum(D[c][1] for c in w))
def ok(y): return len(set(y))==len(y)
W={n:[''.join(t) for t in it.product(S,repeat=n)] for n in(1,2,3)}
def groups(x):
    g=[{i} for i in range(len(x))]
    for i,j in it.combinations(range(len(x)),2):
        if dist(x[i],x[j])<=3:
            A=next(s for s in g if i in s);B=next(s for s in g if j in s)
            if A is not B: A|=B; g.remove(B)
    return g
def canon(x):
    o=min(x); return tuple(sorted((p[0]-o[0],p[1]-o[1]) for p in x))
box=[(i,j) for i in range(0,7) for j in range(-6,7) if (i,j)>(0,0)]
TR=[((0,0),p,q) for p,q in it.combinations(box,2) if len(groups(((0,0),p,q)))==1]
PR=[((0,0),p) for p in box if dist(p,(0,0))<=3]
def counts(x,k,b,rule,excl=True):
    """per P: list of thresholds of arriving, leaving moves"""
    I=co.defaultdict(list);O=co.defaultdict(list);n=nb(x)
    for w in W[len(x)]:
        for s,T in((-1,I),(1,O)):
            y=go(x,w,s)
            if excl and not ok(y): continue
            m=nb(y)
            end=n if s==-1 else m   # bonds where the move ends (the state)
            T[mom(w)].append(k*ke(w)-b*(end if rule==0 else min(n,m)))
    return I,O
def bad(x,k,b,rule,excl=True):
    I,O=counts(x,k,b,rule,excl); r=[]
    for P in set(I)|set(O):
        for e in sorted(set(I[P]+O[P])):
            a=sum(t<=e for t in I[P]);c=sum(t<=e for t in O[P])
            if a!=c:r.append((e,P,a,c))
    return sorted(r)
print("pairs",len(PR),"triples",len(TR))
for S_ in(PR,TR):
    print("control b=0 no excl",sum(bool(bad(x,1,0,0,False)) for x in S_), "b=0 excl",sum(bool(bad(x,1,0,0)) for x in S_))
    for kk,bb in((1,1),(1,2),(2,1),(1,3)):
        print(kk,bb,"as stated bad",sum(bool(bad(x,kk,bb,0)) for x in S_),"more in than out somewhere:",sum(any(q[2]>q[3] for q in bad(x,kk,bb,0)) for x in S_),"rule G1 bad",sum(bool(bad(x,kk,bb,1)) for x in S_))
print("pair",[q for q in bad(((0,0),(1,0)),1,2,0) if q[1]==(0,0)])
L=((0,0),(0,1),(1,0)); print("L G1",[q for q in bad(L,1,2,1) if q[1] in((2,0),(-2,0))][:4]); print("L b=0",[q for q in bad(L,1,0,1) if q[1]==(1,1)])
# ---- the table
T={}
for l in open('../A/table.txt'):
    r=l.split()
    if not r: continue
    n=int(r[0]); x=tuple((int(r[1+2*i]),int(r[2+2*i])) for i in range(n)); T.setdefault((x,int(r[1+2*n])),{})[r[-2]]=r[-1]
def step(x,w,E):
    """x any 3 cells (order arbitrary); None if not a state"""
    out=[None]*3; e=E; gs=groups(x)
    for g in gs:
        if len(g)==1:
            i,=g; out[i]=w[i]; e-=ke(w[i])
    big=[g for g in gs if len(g)>1]
    if not big: return w if e>=0 else None
    g=sorted(big[0],key=lambda i:x[i]); o=x[g[0]]; c=tuple((x[i][0]-o[0],x[i][1]-o[1]) for i in g)
    q=T.get((c,min(e,len(g))),{}).get(''.join(w[i] for i in g))
    if q is None: return None
    for i,z in zip(g,q): out[i]=z
    return ''.join(out)
X=set(TR)
for x in TR:
    for w in W[3]:
        y=go(x,w,-1)
        if ok(y): X.add(canon(y))
f=co.Counter(); st=co.Counter(); ex=[]
for x in sorted(X):
    lk=len(groups(x))==1
    for E in range(-4,6):
        A={w:step(x,w,E) for w in W[3]}; A={w:o for w,o in A.items() if o is not None}
        f['states']+=len(A); im=set(A.values()); f['two-to-one']+=len(A)-len(im)
        # departures permitted by the state space (all of them must be hit)
        dep=set()
        for w in W[3]:
            y=go(x,w)
            if ok(y) and step(y,w,E) is not None: dep.add(w)
        f['image no state']+=len(im-dep); f['state never reached']+=len(dep-im)
        for w,o in A.items():
            f['P']+=mom(w)!=mom(o); y=go(x,o); h=E-ke(w)+b*nb(x); h2=E-ke(o)+b*nb(y); f['heat<0']+=h<0 or h2<0; f['clash']+=not ok(y) or not ok(go(x,w,-1))
            if ok(y): f['reversal']+= A.get(''.join(R[c] for c in o))!=''.join(R[c] for c in w)
            if lk and E<=3:
                fr=go(x,w); d=nb(y)-nb(x); st['linked']+=1; st['bondchange']+=d!=0; st['bond number differs from free motion']+= (not ok(fr)) or nb(fr)!=nb(y)
                st['only velocities permuted']+= o!=w and sorted(o)==sorted(w)
                if d<0:
                    st['break']+=1; st['break h=0']+=h==0
                    fb= ok(fr) and nb(fr)==nb(y); st['break h=0, free motion would give another bond number']+= h==0 and not fb
                    if h==0: st['h=0 break, bonds %d->%d, K %d->%d, h2 %d'%(nb(x),nb(y),ke(w),ke(o),h2)]+=1
                if d>0: st['form']+=1; st['form h=0']+=h==0
print("shapes",len(X),dict(f)); 
for a in st.items(): print(a)
