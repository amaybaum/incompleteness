"""Exact finite worlds for the three-body rules.  Fractions and whole numbers only.
Each world: start, turn1, read(k) (k=0: ZZ of 12 into note n; k=1: ZZ of 23 into note m), single(w,q), full(w,p,q).
Answers and notes are +1/-1.  Every rule is checked as equality of whole laws (all products), for every reached preparation."""
import itertools as I
from fractions import Fraction as F
AX='XYZ'; PAIRS=[(0,1),(0,2),(1,2)]; PM=(1,-1)
def add(d,k,v):
    if v: d[k]=d.get(k,0)+v
def other(p): return 3-sum(p)
def ask(p,A,q):
    r=[None]*3; r[p[0]]=r[p[1]]=A; r[other(p)]=q; return tuple(r)
def coins(n): return I.product(PM,repeat=n)
def full_from_singles(single,sg):
    """the only full-comparison law allowed by sum rule + constant product"""
    def full(w,p,q):
        k=other(p); C={}; P={}
        for A in AX:
            for o,v in single(w,ask(p,A,q)).items():
                add(C,(A,o[k],o[3],o[4]),v*o[p[0]]*o[p[1]])
                if A=='Z': add(P,(o[k],o[3],o[4]),v)
        r={}
        for x,y in coins(2):
            z=x*y*sg[p]
            for c,v in P.items():
                u=(v+x*C.get(('X',)+c,0)+y*C.get(('Y',)+c,0)+z*C.get(('Z',)+c,0))/4
                add(r,(x,y,z)+c,u)
        return r
    return full
BACK={'X':('Y',1),'Y':('X',-1),'Z':('Z',1)}
def marg(d,f):
    r={}
    for o,v in d.items(): add(r,f(o),v)
    return {k:v for k,v in r.items() if v}
class W:
    def __init__(s,name,start,turn,read,single,full,sg,fresh=None,bodies=(0,),):
        s.__dict__.update(locals())
    def states(s):
        seen=[s.start]
        for w in seen:
            for v in [s.turn(w,b) for b in s.bodies]+[s.read(0,w),s.read(1,w)]:
                if v not in seen: seen.append(v)
        return seen
    def check(s):
        R={k:True for k in ['positive','start','sum','sum, untouched','silent','product','gentle pair','gentle overlap','repeatable','turn','right average']}
        st=s.states(); S={};Fu={}
        for w in st:
            for q in I.product(AX,repeat=3):
                S[w,q]=d=s.single(w,q); R['positive']&=min(d.values())>=0 and sum(d.values())==1
            for p in PAIRS:
                for q in AX:
                    Fu[w,p,q]=d=s.full(w,p,q); R['positive']&=min(d.values())>=0 and sum(d.values())==1
        R['start']=all(o[:3]==(1,1,1) for o in S[s.start,('X',)*3])
        for w in st:
            for p in PAIRS:
                k=other(p)
                for q in AX:
                    d=Fu[w,p,q]
                    R['product']&=all(o[0]*o[1]*o[2]==s.sg[p] for o in d)
                    R['silent']&=marg(d,lambda o:o[:3]+o[4:])==marg(Fu[w,p,'Z'],lambda o:o[:3]+o[4:])
                    for i,A in enumerate(AX):
                        ok=marg(d,lambda o:(o[i],)+o[3:])==marg(S[w,ask(p,A,q)],lambda o:(o[p[0]]*o[p[1]],o[k],o[3],o[4]))
                        R['sum']&=ok
                        if s.fresh is None or s.fresh(w): R['sum, untouched']&=ok
            for k,p in ((0,(0,1)),(1,(1,2))):
                v=s.read(k,w)
                for q in AX:
                    R['repeatable']&=all(o[4+k]==o[2] for o in Fu[v,p,q])
                    g=lambda o:o[:4]+(o[5-k],); R['gentle pair']&=marg(Fu[v,p,q],g)==marg(Fu[w,p,q],g)
                    g=lambda o:o[:3]+(o[4-k],); Q=ask(p,'Z',q); R['gentle overlap']&=marg(S[v,Q],g)==marg(S[w,Q],g)
                    R['right average']&=marg(Fu[v,p,q],lambda o:(o[4+k],o[3]))==marg(Fu[w,p,q],lambda o:(o[2],o[3]))
            for b in s.bodies:
                v=s.turn(w,b)
                for q in I.product(AX,repeat=3):
                    a,g=BACK[q[b]]; q0=q[:b]+(a,)+q[b+1:]
                    R['turn']&=S[v,q]==marg(S[w,q0],lambda o:o[:b]+(g*o[b],)+o[b+1:])
        return len(st),R
EVEN={p:1 for p in PAIRS}; ODD={p:-1 for p in PAIRS}
DIR=[('X',1),('Y',-1),('X',-1),('Y',1)]   # where a body with X sure points after t quarter turns (asked Y it answers minus the old X)
def point(q,c):   # law of one answer: contents c=(letter,sign) or None
    return {c[1]:F(1)} if c and q==c[0] else {1:F(1,2),-1:F(1,2)}
def prod_law(q,cs,n,m):
    r={}
    for a in point(q[0],cs[0]).items():
        for b in point(q[1],cs[1]).items():
            for c in point(q[2],cs[2]).items(): add(r,(a[0],b[0],c[0],n,m),a[1]*b[1]*c[1])
    return r
def mix(ls):
    r={};N=len(ls)
    for l in ls:
        for k,v in l.items(): add(r,k,v/N)
    return r
X0=('X',1)
turn3=lambda w,b:((w[0]+1)%4,)+w[1:]
read3=lambda k,w:(w[0],True,w[2]) if k==0 else (w[0],w[1],True)
notes=lambda w:[(n,m) for n in (PM if w[1] else (1,)) for m in (PM if w[2] else (1,))]
# --- quantum: exact amplitudes in Gaussian whole numbers
UN={'X':{1:(1,1),-1:(1,-1)},'Y':{1:(1,-1j),-1:(1,1j)},'Z':{1:(1,0),-1:(0,1)}}   # conjugate vectors
def q_single(w,q):
    t,a,b=w; r={}; nz=sum(x=='Z' for x in q)
    for (n,m) in notes(w):
        for o in coins(3):
            s=0
            for z in I.product((0,1),repeat=3):
                if a and (-1)**(z[0]+z[1])!=n: continue
                if b and (-1)**(z[1]+z[2])!=m: continue
                # body 1 after t turns: |0>+(-i)^t|1>, so that asked Y it answers minus the old X
                s+=UN[q[0]][o[0]][z[0]]*UN[q[1]][o[1]][z[1]]*UN[q[2]][o[2]][z[2]]*((-1j)**t if z[0] else 1)
            add(r,o+(n,m),F(round(abs(s)**2),8*2**(3-nz)))
    return r
ws=[W('quantum bodies',(0,False,False),turn3,read3,q_single,full_from_singles(q_single,ODD),ODD)]
# --- settled yes/no contents, no constant product: body 1 turns, rest all +
def set_single(w,q):
    c={0:(1,1),1:(1,-1),2:(-1,-1),3:(-1,1)}[w[0]]; return {((c['XY'.index(q[0])] if q[0]!='Z' else 1),1,1,1,1):F(1)}
def set_full(w,p,q):
    o=lambda A:next(iter(set_single(w,A))); k=other(p)
    return {tuple(o((A,)*3)[p[0]]*o((A,)*3)[p[1]] for A in AX)+(o((q,)*3)[k],1,1):F(1)}
ws.append(W('settled answers X, Y, Z',(0,),turn3,lambda k,w:w,set_single,set_full,EVEN))
# --- settled X, Z with Y = XZ: no quarter turn (the act does nothing)
yes=lambda w,q:{(1,1,1,1,1):F(1)}
ws.append(W('settled bits, Y = XZ',0,lambda w,b:w,lambda k,w:w,yes,lambda w,p,q:{(1,)*6:F(1)},EVEN))
# --- Z sure, X and Y fair: no preparation with X sure
zs=lambda w,q:prod_law(q,[('Z',1)]*3,1,1)
ws.append(W('only Z can be made sure',0,lambda w,b:w,lambda k,w:w,zs,full_from_singles(zs,EVEN),EVEN))
# --- labels: single answers never linked, comparisons kept in a label of the pair
lab_s=lambda w,q:mix([prod_law(q,[DIR[w[0]],X0,X0],n,m) for n,m in notes(w)])
sep=full_from_singles(lab_s,EVEN)
def lab_f(w,p,q):
    hit=(p==(0,1) and w[1]) or (p==(1,2) and w[2])
    if not hit: return sep(w,p,q)
    k=other(p); d=DIR[w[0]] if p==(0,1) else X0; c=X0 if k==2 else DIR[w[0]]; r=[]
    for n,m in notes(w):
        z=n if p==(0,1) else m
        for u in PM:
            x=d[1] if d[0]=='X' else u*1
            if d[0]=='Y': y=d[1]*0+u; x=y*z    # cross link is sure, XX and YY are fair with product ZZ
            else: y=x*z
            for a,v in point(q,c).items(): r.append({(x,y,z,a,n,m):v})
    N=len(r); t={}
    tot=sum(sum(l.values()) for l in r)
    for l in r:
        for o,v in l.items(): add(t,o,v/tot)
    return t
ws.append(W('labels',(0,False,False),turn3,read3,lab_s,lab_f,EVEN,fresh=lambda w:not(w[1] or w[2])))
# --- reading ZZ by asking both single Z: XX is lost
def rs(w,q):
    t,a,b=w; L=[]
    for z in coins(3):
        cs=[('Z',z[0]) if a else DIR[t],('Z',z[1]) if a or b else X0,('Z',z[2]) if b else X0]
        L.append(prod_law(q,cs,z[0]*z[1] if a else 1,z[1]*z[2] if b else 1))
    return mix(L)
ws.append(W('comparison by two single readings',(0,False,False),turn3,read3,rs,full_from_singles(rs,EVEN),EVEN))
# --- notes are fair coins, bodies untouched
ws.append(W('worthless notes',(0,False,False),turn3,read3,lab_s,sep,EVEN))
# --- meddling question: body 3 answers Z the other way round if body 2 is asked X or Y; signs -,+,-
def med(w,q):
    f=-1 if q[2]=='Z' and q[1]!='Z' else 1
    return {(o[0],o[1],f*o[2],o[3],o[4]):v for o,v in q_single(w,q).items()}
MS={(0,1):-1,(0,2):1,(1,2):-1}
ws.append(W('meddling question',(0,False,False),turn3,read3,med,full_from_singles(med,MS),MS))
# --- fresh links: even world with real links.  A content is: bodies with an arrow, or two bodies joined by a rotation M (average of a·b is a·Mb).
# A reading is a full comparison (chance (1 + r·Dr')/4, D = diag(x,y,z), xyz = +1) that leaves the fresh link D; XX and YY are then forgotten.
E3=((1,0,0),(0,1,0),(0,0,1))
mv=lambda M,v:tuple(sum(M[i][j]*v[j] for j in range(3)) for i in range(3))
tr=lambda M:tuple(zip(*M))
DS=[((x,0,0),(0,y,0),(0,0,x*y)) for x,y in coins(2)]
def turn_vec(v): return (v[1],-v[0],v[2])       # new x = old y, new y = - old x
def arrows(c): return dict(c[0]),(c[1] if c[1] else None)
def f_turn(w,b):
    r={}
    for (ar,lk,n,m),v in w:
        ar=tuple((i,turn_vec(a) if i==b else a) for i,a in ar)
        if lk and b in lk[:2]:
            i,j,M=lk
            M=tuple(M[h] for h in (1,0,2)) if b==i else tr(tuple(tr(M)[h] for h in (1,0,2)))
            M=tuple(tuple(-x for x in R) if h==1 else R for h,R in enumerate(M)) if b==i else tr(tuple(tuple(-x for x in R) if h==1 else R for h,R in enumerate(tr(M))))
            lk=(i,j,M)
        add(r,(ar,lk,n,m),v)
    return frozenset(r.items())
def f_cmp(w,p,slot):
    r={}; i,j=p; k=other(p)
    for (ar,lk,n,m),v in w:
        a=dict(ar)
        for D in DS:
            if lk is None: ch=F(1+sum(x*y for x,y in zip(a[i],mv(D,a[j]))),4); far=a[k]
            elif set(lk[:2])=={i,j}:
                ch=F(1+sum(D[h][h]*lk[2][h][h] for h in range(3)),4); far=a[k]
            else:
                x,y,M=lk; ch=F(1,4); c,lone=(x,y) if k==y else (y,x)     # c linked with k, other one of the pair has an arrow
                o=j if c==i else i; u=mv(D,a[o]); far=mv(tr(M),u) if k==y else mv(M,u)
            z=D[2][2]; add(r,(((k,far),),(i,j,D))+((z,m) if slot==0 else (n,z)),v*ch)
    return frozenset(r.items())
def f_single(w,q):
    r={}
    for (ar,lk,n,m),v in w:
        a=dict(ar); ix=['XYZ'.index(x) for x in q]
        for o in coins(3):
            u=F(1)
            for i,x in a.items(): u*=F(1+o[i]*x[ix[i]],2)
            if lk: i,j,M=lk; u*=F(1+o[i]*o[j]*M[ix[i]][ix[j]],4)
            add(r,o+(n,m),v*u)
    return r
f0=frozenset({(tuple((i,(1,0,0)) for i in range(3)),None,1,1):F(1)}.items())
fresh_world=lambda bodies:W('fresh links',f0,f_turn,lambda k,w:f_cmp(w,((0,1),(1,2))[k],k),f_single,full_from_singles(f_single,EVEN),EVEN,bodies=bodies)
ws.append(fresh_world((0,)))
if __name__=='__main__':
    for w in ws:
        n,R=w.check(); T=w.sg[PAIRS[0]]*w.sg[PAIRS[1]]*w.sg[PAIRS[2]]
        print(f"{w.name:34s} preparations {n:3d}  triangle {T:+d}  fails: {', '.join(k for k in R if not R[k]) or 'nothing'}")
