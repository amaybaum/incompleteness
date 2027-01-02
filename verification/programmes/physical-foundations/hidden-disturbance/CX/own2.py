"""CX part 2. Own matrices against C1's quantum table; better even world for the error bound; where 'fresh links' really fails."""
import sys, itertools as I, numpy as np
from fractions import Fraction as F
sys.dont_write_bytecode=True; sys.path.insert(0,'../C1'); import worlds as M
AX='XYZ'; PR=[(0,1),(0,2),(1,2)]; RD=[(0,1),(1,2)]; PM=(1,-1)
P={'X':np.array([[0,1],[1,0]],complex),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1]).astype(complex)}; E=np.eye(2)
def op(d): r=np.eye(1); 
def op(d):
    r=np.eye(1)
    for k in range(3): r=np.kron(r,d.get(k,E))
    return r
ZZ=[op({0:P['Z'],1:P['Z']}),op({1:P['Z'],2:P['Z']})]
T=op({0:np.diag([1,-1j])})         # new X = old Y, new Y = -old X; checked below through the rule itself
PROJ={(k,A,a):(np.eye(8)+a*op({k:P[A]}))/2 for k in range(3) for A in AX for a in PM}
ix=lambda a:0 if a==1 else 1
class Q:
    """own density matrices; a preparation = for each pair of notes an unnormalised matrix. flips: bodies whose Y is renamed"""
    def __init__(s,start='XXX',flips=(),rude=(),coin=(),badletter=None,sign=None,note=None):
        rho=np.eye(8)
        for k,A in enumerate(start): rho=rho @ PROJ[k,A,1]
        s.start=((False,False),{(1,1):rho}); s.f=flips; s.rude=rude; s.coin=coin; s.bad=badletter; s.sign=sign; s.note=note
    def read(s,k,w):
        h=list(w[0]); new={}
        if h[k]: return w if k not in s.rude else w       # second reading of the same pair: nothing new
        h[k]=True
        for nm,r in w[1].items():
            if k in s.coin: br=[(a,r/2) for a in PM]
            elif k in s.rude: br=[(a*b,PROJ[i,'Z',a] @ PROJ[j,'Z',b] @ r @ PROJ[j,'Z',b] @ PROJ[i,'Z',a]) for (i,j) in [RD[k]] for a in PM for b in PM]
            else: br=[(a,(np.eye(8)+a*ZZ[k])/2 @ r @ (np.eye(8)+a*ZZ[k])/2) for a in PM]
            for a,x in br:
                if k==s.note: a=-a
                key=(a,nm[1]) if k==0 else (nm[0],a); new[key]=new.get(key,0)+x
        return (tuple(h),new)
    def turn(s,w): return (w[0],{k:T @ r @ T.conj().T for k,r in w[1].items()})
    def single(s,w,q):
        L=np.zeros((2,)*5)
        for (n,m),r in w[1].items():
            for o in I.product(PM,repeat=3):
                pr=np.trace(PROJ[0,q[0],o[0]] @ PROJ[1,q[1],o[1]] @ PROJ[2,q[2],o[2]] @ r).real
                a=[o[k]*(-1 if k in s.f and q[k]=='Y' else 1) for k in range(3)]
                L[ix(a[0]),ix(a[1]),ix(a[2]),ix(n),ix(m)]+=pr
        return L
    def full(s,w,p,q):
        sg=s.sign(p) if s.sign else 1; L=from_singles(lambda qq:s.single(w,qq),p,q,sg)
        if s.bad and s.bad[0]==p: L=np.flip(L,AX.index(s.bad[1]))
        return L
def four(L):   # averages of all products of the outcomes
    for k in range(L.ndim): L=np.apply_along_axis(lambda v:np.array([v[0]+v[1],v[0]-v[1]]),k,L) if False else np.stack([L.take(0,k)+L.take(1,k),L.take(0,k)-L.take(1,k)],k)
    return L
def from_singles(single,p,q,sg):
    k=3-sum(p); L=np.zeros((2,)*6); C={}
    for A in AX:
        r=[0]*3; r[p[0]]=r[p[1]]=A; r[k]=q; d=np.moveaxis(single(tuple(r)),[p[0],p[1]],[0,1])
        C[A]=d[0,0]+d[1,1]-d[0,1]-d[1,0]; V=d.sum((0,1))
    for x,y in I.product(PM,repeat=2):
        z=x*y*sg; L[ix(x),ix(y),ix(z)]+=(V+x*C['X']+y*C['Y']+z*C['Z'])/4
    return L
class C:   # one of C1's worlds, Y of some bodies renamed
    def __init__(s,w,flips=()): s.w=w; s.start=w.start; s.f=flips
    def read(s,k,w): return s.w.read(k,w)
    def turn(s,w): return s.w.turn(w,0)
    def single(s,w,q):
        L=np.zeros((2,)*5)
        for o,v in s.w.single(w,q).items():
            o=[o[k]*(-1 if k<3 and k in s.f and q[k]=='Y' else 1) for k in range(5)]; L[tuple(map(ix,o))]+=float(v)
        return L
    def full(s,w,p,q):
        L=np.zeros((2,)*6); f=-1 if len([k for k in p if k in s.f])==1 else 1
        g=-1 if q=='Y' and 3-sum(p) in s.f else 1
        for o,v in s.w.full(w,p,q).items(): o=(o[0],f*o[1],o[2],g*o[3])+o[4:]; L[tuple(map(ix,o))]+=float(v)
        return L
BACK={'X':('Y',1),'Y':('X',-1),'Z':('Z',1)}
def errors(W):
    """largest error of every single statement of Three.lean, over reached preparations; also least chance"""
    S={};Fu={}; tab={}; todo=[W.start]; ws=[]; nx={}
    def key(w):
        k=np.concatenate([W.single(w,q).ravel() for q in I.product(AX,repeat=3)]).round(9)+0.0; return k.tobytes()
    def reg(w):
        k=key(w)
        if k not in tab: tab[k]=len(ws); ws.append(w); todo.append(w) if len(ws)>1 else None
        return tab[k]
    reg(W.start); j=0
    while j<len(ws):
        w=ws[j]; nx[j]=(reg(W.turn(w)),reg(W.read(0,w)),reg(W.read(1,w))); j+=1
    lo=1
    for j,w in enumerate(ws):
        for q in I.product(AX,repeat=3): L=W.single(w,q); lo=min(lo,L.min()); S[j,q]=four(L)
        for p in PR:
            for q in AX: L=W.full(w,p,q); lo=min(lo,L.min()); Fu[j,p,q]=four(L)
    e={}
    def up(k,v): e[k]=max(e.get(k,0),float(v))
    b=(0,1)
    for a in range(3): i=[0]*5; i[a]=1; up(('start',a),1-S[0,('X',)*3][tuple(i)])
    for j in range(len(ws)):
        t,r0,r1=nx[j]
        for p in PR:
            k=3-sum(p)
            for q in AX:
                up(('product',p,q),1-Fu[j,p,q][1,1,1,0,0,0])
                for a,A in enumerate(AX):
                    r=[0]*3; r[p[0]]=r[p[1]]=A; r[k]=q
                    for tt,n,m in I.product(b,repeat=3):
                        c=[0]*3; c[a]=1; s=[0]*3; s[p[0]]=s[p[1]]=1; s[k]=tt
                        up(('sum',p,A,q,tt,n,m),abs(Fu[j,p,q][(*c,tt,n,m)]-S[j,tuple(r)][(*s,n,m)]))
                for q2 in AX:
                    for c in [(0,0,0),(1,0,0),(0,1,0),(0,0,1)]:
                        for n,m in I.product(b,repeat=2): up(('silent',p,c,q,q2,n,m),abs(Fu[j,p,q][(*c,0,n,m)]-Fu[j,p,q2][(*c,0,n,m)]))
        for k,v in ((0,r0),(1,r1)):
            p=RD[k]
            for q in AX:
                nt=(1,0) if k==0 else (0,1); up(('repeat',k,q),1-Fu[v,p,q][(0,0,1,0,*nt)])
                for o in b:
                    nn=(0,o) if k==0 else (o,0)
                    for c in [(0,0,0),(1,0,0),(0,1,0),(0,0,1)]:
                        for tt in b: up(('pair',k,c,q,tt,o),abs(Fu[v,p,q][(*c,tt,*nn)]-Fu[j,p,q][(*c,tt,*nn)]))
                    r=[0]*3; r[p[0]]=r[p[1]]='Z'; r[3-sum(p)]=q; r=tuple(r)
                    for t3 in I.product(b,repeat=3): up(('overlap',k,q,t3,o),abs(S[v,r][(*t3,*nn)]-S[j,r][(*t3,*nn)]))
        for q in I.product(AX,repeat=3):
            a,g=BACK[q[0]]; A=S[t,q]; B=S[j,(a,)+q[1:]].copy(); B[1]*=g
            for c in I.product(b,repeat=5): up(('turn',q,c),abs(A[c]-B[c]))
    return len(ws),lo,e
if __name__=='__main__':
    odd=lambda p:-1
    w=Q(sign=odd); n,lo,e=errors(w); print("own matrices: preparations",n,"least chance %.3g"%lo,"largest error of any of the eight rules, odd signs: %.1e"%max(v if k[0]!='product' else abs(v-2) for k,v in e.items()))
    a=Q(sign=odd); b=C(M.ws[0]); d=0
    for acts in I.product('t01-',repeat=4):
        u,v=a.start,b.start
        for c in acts:
            if c=='t': u,v=a.turn(u),b.turn(v)
            elif c!='-': u,v=a.read(int(c),u),b.read(int(c),v)
        for q in I.product(AX,repeat=3): d=max(d,abs(a.single(u,q)-b.single(v,q)).max())
        if acts[0]!='-':
            for p in PR: d=max(d,abs(a.full(u,p,'Y')-b.full(v,p,'Y')).max())
    print("difference to C1's quantum table, 256 act sequences: %.1e"%d)
    # fifteen even worlds (all with signs +,+,+), each breaking one rule at few places
    wrong={(0,1):(2,),(0,2):(1,),(1,2):(1,2)}            # renaming Y leaves exactly this pair odd
    L=[]
    for p,f in wrong.items():
        L.append(('product',2,Q(flips=f,sign=lambda q,p=p:-1 if q==p else 1)))
        for A in AX: L.append(('sum',2,Q(flips=f,sign=lambda q,p=p:-1 if q==p else 1,badletter=(p,A),note=RD.index(p) if A=='Z' and p in RD else None)))
    for k in range(3): L.append(('start',1,Q(start=''.join('Z' if i==k else 'X' for i in range(3)),flips=(1,) if k==2 else (2,))))
    for k in (0,1): L.append(('pair',1,Q(rude=(k,),flips=(2-k,)))); L.append(('repeat',1,Q(coin=(k,),flips=(2-k,))))
    by={w.name:w for w in M.ws}
    L+= [('overlap',1,C(by['fresh links'])),('turn',2,C(by['settled bits, Y = XZ'])),('silent',2,C(by['meddling question'],(1,)))]
    tot=sum(1/F(s) for _,s,_ in L); mix={}; 
    for name,s,w in L:
        n,lo,e=errors(w); br=sorted({k[0] for k,v in e.items() if v>1e-9}); mx=max(e.values())
        print(f"  breaks {name:8s} size {mx:.0f} preparations {n:3d} least chance {lo:+.3f} broken: {br}")
        assert br==[name] and abs(mx-s)<1e-9 and lo>-1e-9
        for k,v in e.items(): mix[k]=mix.get(k,0)+v/s/float(tot)
    print("mixture of",len(L),"even worlds: largest error of any statement %.5f"%max(mix.values()),"; 1 /",tot,"; C1: 2/13 = %.4f, needed 2/41 = %.4f"%(2/13,2/41))
    # fresh links: the 'overlapping' rule already fails for two unlinked bodies and one letter
    st=frozenset({(((0,(1,0,0)),(1,(0,0,1)),(2,(0,0,1))),None,1,1):F(1)}.items()); g=M.f_cmp(st,(1,2),1)
    z2=lambda w:sum(o[1]*v for o,v in M.f_single(w,('X','Z','Z')).items())
    print("fresh links, body 2 sure in Z: average of Z2 before",z2(st),"after reading ZZ of 23:",z2(g))

    # careful even world: like fresh links, but Z answers that are sure stay (arrows along Z stay arrows). Gentle to both single Z answers of the read pair, alone and together
    def care(k,w):
        p=RD[k]; i,j=p; r={}
        for (ar,lk,n,m),v in w:
            a=dict(ar); zs=[x for x in p if x in a and a[x][2]!=0]
            def put(a2,l2,z,pr): kk=(tuple(sorted(a2.items())),l2)+((z,m) if k==0 else (n,z)); r[kk]=r.get(kk,0)+v*pr
            if lk and set(lk[:2])==set(p): put(a,lk,lk[2][2][2],F(1))
            elif not zs:
                for kk,x in M.f_cmp(frozenset({((ar,lk,n,m),F(1))}),p,k): r[kk]=r.get(kk,0)+v*x
            elif len(zs)==2: put(a,lk,a[i][2]*a[j][2],F(1))
            else:
                o=j if zs[0]==i else i
                for z in PM:
                    a2=dict(a); a2[o]=(0,0,z)
                    if lk: c=lk[1] if lk[0]==o else lk[0]; a2[c]=(0,0,z*lk[2][2][2])
                    put(a2,None,z*a[zs[0]][2],F(1,2))
        return frozenset(r.items())
    for nm,rd in (("fresh links",lambda k,w:M.f_cmp(w,RD[k],k)),("careful links",care)):
        al={}; alone={}; low=1
        for sd in ("XXX","ZXX","XZX","XXZ","XZZ"):
            f0=frozenset({(tuple((i,(1,0,0) if c=='X' else (0,0,1)) for i,c in enumerate(sd)),None,1,1):F(1)}.items())
            w=C(M.W(nm,f0,M.f_turn,rd,M.f_single,M.full_from_singles(M.f_single,M.EVEN),M.EVEN)); n,lo,e=errors(w); low=min(low,lo)
            for k,v in e.items():
                if k[0]=='start': continue
                al[k[0]]=max(al.get(k[0],0),v)
                if k[0]=='overlap':
                    third=k[3][3-sum(RD[k[1]])]; al2='read pair alone' if not third and not k[4] else 'beside third answer or note'; alone[al2]=max(alone.get(al2,0),v)
        print(nm,", 5 starts: least chance",low,"errors",{k:round(v,3) for k,v in al.items()},"; Z answers:",alone)
