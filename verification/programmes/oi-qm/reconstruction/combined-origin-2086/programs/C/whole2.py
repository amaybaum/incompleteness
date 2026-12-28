"""Repaired whole: state (amplitudes psi, facts, one number w in [0,1)). Exact rational arithmetic.
make: w -> (value v, rest w')  with v by the quantum chance given all present facts;  drop: the exact inverse map.
psi = (re,im) lists of Fractions, not normalised.  A question of cell c is a unit vector (x,y,z) of rationals."""
from fractions import Fraction as F
from math import isqrt
import random, itertools, sys
Zq=(F(0),F(0),F(1))
def start(n): v=[F(0)]*2**n; v[0]=F(1); return (v,[F(0)]*2**n)
def rot(psi,c,k):                    # turn of cell c, half-angle (cos,sin)=k
    out=[]
    for v in psi:
        o=list(v)
        for i in range(len(v)):
            if not i>>c&1: j=i|1<<c; o[i]=k[0]*v[i]-k[1]*v[j]; o[j]=k[1]*v[i]+k[0]*v[j]
        out.append(o)
    return tuple(out)
def cn(psi,c,t): return tuple([v[i^(1<<t)] if i>>c&1 else v[i] for i in range(len(v))] for v in psi)
def sig(psi,c,a):                    # (a.sigma) on cell c
    re,im=psi; n=len(re); R=[F(0)]*n; I=[F(0)]*n; x,y,z=a
    for i in range(n):
        s=1 if not i>>c&1 else -1; j=i^(1<<c)
        R[i]=s*z*re[i]+x*re[j]+s*y*im[j]        # Y: <0|Y|1>=-i
        I[i]=s*z*im[i]+x*im[j]-s*y*re[j]
    return R,I
def proj(psi,c,a,v):
    s=sig(psi,c,a); e=-1 if v else 1
    return tuple([(p+e*q)/2 for p,q in zip(A,B)] for A,B in zip(psi,s))
def nn(psi): return sum(x*x for v in psi for x in v)
def dot(p,q): return sum(x*y for a,b in zip(p,q) for x,y in zip(a,b))
def weight(psi,facts):               # facts: {name:(cell,question,value)}
    for c,a,v in facts.values(): psi=proj(psi,c,a,v)
    return nn(psi)
# ---- pieces of the starting number w0: (length, facts, position, scale): w = pos + scale*(w0-lo)
class Whole:
    def __init__(s,psi,law='fold'): s.psi=psi; s.P=[(F(0),F(1),{},F(0),F(1))]; s.law=law; s.lost=[]
    def make(s,name,cell,q):
        out=[]
        for lo,ln,f,pos,sc in s.P:
            tot=weight(s.psi,f); p=weight(s.psi,{**f,name:(cell,q,0)})/tot
            a,b=pos,pos+sc*ln
            for v,(l,r,pr) in enumerate(((F(0),p,p),(p,F(1),1-p))):
                x,y=max(a,l),min(b,r)
                if x<y: out.append((lo+(x-a)/sc,(y-x)/sc,{**f,name:(cell,q,v)},(x-l)/pr,sc/pr))
        s.P=out
    def drop(s,name):
        out=[]
        for lo,ln,f,pos,sc in s.P:
            g=dict(f); c,q,v=g.pop(name); p=weight(s.psi,{**g,name:(c,q,0)})/weight(s.psi,g)
            l,pr=(F(0),p) if v==0 else (p,1-p)
            out.append((lo,ln,g,l+pr*pos,sc*pr))
        s.P=out
    def even(s):
        """E: for every set of present values: share = quantum chance, and w even and independent of them"""
        N=nn(s.psi); by={}
        for lo,ln,f,pos,sc in s.P: by.setdefault(tuple(sorted((k,x[2]) for k,x in f.items())),[]).append((pos,pos+sc*ln,1/sc,f))
        tot=F(0)
        for k,l in by.items():
            q=weight(s.psi,l[0][3])/N; tot+=q; cuts=sorted({x for a,b,_,_ in l for x in(a,b)}|{F(0),F(1)})
            if cuts[0]<0 or cuts[-1]>1: return False
            for x,y in zip(cuts,cuts[1:]):
                if sum(d for a,b,d,_ in l if a<=x and y<=b)!=q: return False
        return tot==1
    def onetoone(s):
        by={}
        for lo,ln,f,pos,sc in s.P: by.setdefault(tuple(sorted((k,x[2]) for k,x in f.items())),[]).append((pos,pos+sc*ln))
        return all(a[1]<=b[0] for l in by.values() for a,b in zip(sorted(l),sorted(l)[1:]))
    def values(s,w0,name):
        for lo,ln,f,_,_ in s.P:
            if lo<=w0<lo+ln: return f[name][2]
# ---- which values are facts: held by at least three cells, read off psi alone
def nullspace(M):
    M=[list(r) for r in M]; piv=[]; r=0
    for c in range(3):
        k=next((i for i in range(r,3) if M[i][c]!=0),None)
        if k is None: continue
        M[r],M[k]=M[k],M[r]; d=M[r][c]; M[r]=[x/d for x in M[r]]
        for i in range(3):
            if i!=r: d=M[i][c]; M[i]=[x-d*y for x,y in zip(M[i],M[r])]
        piv.append(c); r+=1
    free=[c for c in range(3) if c not in piv]; out=[]
    for c in free:
        v=[F(0)]*3; v[c]=F(1)
        for i,p in enumerate(piv): v[p]=-M[i][c]
        out.append(v)
    return out
def unit(v):
    n=sum(x*x for x in v); a,b=isqrt(n.numerator),isqrt(n.denominator)
    assert a*a==n.numerator and b*b==n.denominator,'irrational axis'
    v=[x*b/F(a) for x in v]; k=next(x for x in reversed(v) if x!=0); return tuple(x if k>0 else -x for x in v)
AX=[(F(1),F(0),F(0)),(F(0),F(1),F(0)),Zq]
def held(psi,least=3):
    """classes of cells holding one uncertain value: {cell: question} per class"""
    n=len(psi[0]).bit_length()-1; N=nn(psi); S=[[sig(psi,c,a) for a in AX] for c in range(n)]
    one=[[dot(psi,S[c][k])/N for k in range(3)] for c in range(n)]; link={}
    for i,j in itertools.combinations(range(n),2):
        T=[[dot(S[i][a],S[j][b])/N for b in range(3)] for a in range(3)]
        for x,y,M in((i,j,T),(j,i,[list(r) for r in zip(*T)])):
            G=[[sum(M[a][k]*M[b][k] for k in range(3))-(a==b) for b in range(3)] for a in range(3)]
            ns=nullspace(G)
            if len(ns)==1:
                a=unit(ns[0])
                if abs(sum(p*q for p,q in zip(a,one[x])))<1: link[x,y]=a
            elif len(ns)==3: link[x,y]='any'
    out=[]; seen=set()
    for i in range(n):
        g=[i]+[j for j in range(n) if link.get((i,j)) not in(None,'any')]
        if i not in seen and len(g)>=least:
            qs={}
            for x in g:
                q={link[x,y] for y in g if y!=x}; assert len(q)==1; qs[x]=q.pop()
            out.append(qs); seen|=set(g)
    return out
def auto(w,step,cells):
    """one tick of the uniform law: contact 'step' on 'cells'; facts are the values held by three cells before and after"""
    old=held(w.psi); new_psi=step(w.psi); new=held(new_psi); keep={}
    names={tuple(sorted(o)):o for o in old}; kept_new=set(); rename=[]
    for key,o in names.items():
        hit=[(c,k) for c in o if c not in cells for k,nq in enumerate(new) if nq.get(c)==o[c]]
        if hit: rename.append((key,hit[0][0],hit[0][1])); kept_new.add(hit[0][1])
    kept={k for k,_,_ in rename}
    for key in sorted(names,reverse=True):
        if key not in kept: w.drop(key)
    # a kept value is from now on read at an untouched holder
    for key,c,k in rename:
        q=names[key][c]; P=[]
        for lo,ln,f,pos,sc in w.P:
            c0,q0,v0=f[key]; g=dict(f)
            if c0!=c:   # same value at another holder: find it by the sign of the perfect correlation
                s=dot(sig(w.psi,c0,q0),sig(w.psi,c,q))/nn(w.psi); assert abs(s)==1; v0=v0 if s==1 else 1-v0
            del g[key]; g[('tmp',tuple(sorted(new[k])))]=(c,q,v0); P.append((lo,ln,g,pos,sc))
        w.P=P
    before=[(lo,ln,{k:x for k,x in f.items()}) for lo,ln,f,_,_ in w.P]
    w.psi=new_psi
    w.P=[(lo,ln,{(k[1] if k[0]=='tmp' else k):x for k,x in f.items()},pos,sc) for lo,ln,f,pos,sc in w.P]
    for k,nq in sorted(enumerate(new),key=lambda t:sorted(t[1])):
        if k not in kept_new: c=min(nq); w.make(tuple(sorted(nq)),c,nq[c])
    return len(kept),len(old)-len(kept),len(new)-len(kept)
K=[(F(3,5),F(4,5)),(F(4,5),F(3,5)),(F(5,13),F(12,13)),(F(3,5),F(-4,5))]
def main():
    random.seed(7)
    # 1. records chosen by hand: cells 0,1 objects, 2,3 recorders; making and undoing in any order
    ok=ch=steps=undo=inj=0
    for tr in range(60):
        w=Whole(start(4)); 
        for c in(0,1): w.psi=rot(w.psi,c,random.choice(K))
        w.psi=cn(w.psi,0,1); on={}; hist=[]
        for _ in range(12):
            r=random.choice((2,3)); pts=[F(random.randrange(1,9973),9973) for _ in range(12)]
            other=[x for x in on if x!=r]; b4=[[w.values(p,x) for p in pts] for x in other]
            if r in on: w.drop(r); w.psi=cn(w.psi,on.pop(r),r); hist.append(('u',r)); undo+=1
            else:
                o=random.choice((0,1)); 
                if random.random()<.6 and o not in on.values(): w.psi=rot(w.psi,o,random.choice(K))
                w.psi=cn(w.psi,o,r); on[r]=o; w.make(r,r,Zq)
            ch+=b4!=[[w.values(p,x) for p in pts] for x in other]; ok+=w.even(); inj+=w.onetoone(); steps+=1
    print("1. by hand: steps",steps,"undone",undo,"| E exact after",ok,"| one-to-one after",inj,"| other record changed in",ch)
    # make then undo at once returns everything
    w=Whole(rot(start(2),0,K[0])); w.psi=cn(w.psi,0,1); w.make(1,1,Zq); w.drop(1); print("   make, undo: w back:",all(p==l and s==1 for l,_,_,p,s in w.P))
    # 2. controls
    class Bad(Whole):
        def drop(s,name): s.P=[(lo,ln,{k:x for k,x in f.items() if k!=name},pos,sc) for lo,ln,f,pos,sc in s.P]
    class Fixed(Whole):      # draws that ignore the other facts
        def make(s,name,cell,q):
            f0=[x[2] for x in s.P]; s.P=[(a,b,{},c,d) for a,b,_,c,d in s.P]
            p=weight(s.psi,{name:(cell,q,0)})/nn(s.psi); out=[]
            for (lo,ln,_,pos,sc),f in zip(s.P,f0):
                for v,(l,r,pr) in enumerate(((F(0),p,p),(p,F(1),1-p))):
                    x,y=max(pos,l),min(pos+sc*ln,r)
                    if x<y: out.append((lo+(x-pos)/sc,(y-x)/sc,{**f,name:(cell,q,v)},(x-l)/pr,sc/pr))
            s.P=out
    res=[]
    for C in(Whole,Bad,Fixed):
        w=C(cn(rot(start(4),0,K[0]),0,1)); w.psi=cn(w.psi,0,2); w.make(2,2,Zq); w.psi=rot(w.psi,1,K[1]); w.psi=cn(w.psi,1,3); w.make(3,3,Zq); a=w.even(); w.drop(2); res.append((C.__name__,a,w.even(),w.onetoone()))
    print("2. E after two records; after dropping the first; still one-to-one:",res)
    # 3. uniform rule: a fact is a value held by three cells
    tot=[0]*3; good=n=inj=stop=0
    for tr in range(90):
        w=Whole(start(4)); w.psi=rot(w.psi,0,random.choice(K)); makes=0
        for _ in range(14):
            if random.random()<.3: c=random.randrange(4); k=random.choice(K); st=(lambda p,c=c,k=k:rot(p,c,k)); cells={c}
            else: c,t=random.sample(range(4),2); st=(lambda p,c=c,t=t:cn(p,c,t)); cells={c,t}
            try: r=auto(w,st,cells)
            except AssertionError as e: assert str(e)=='irrational axis',e; stop+=1; break
            tot=[a+b for a,b in zip(tot,r)]; good+=w.even(); inj+=w.onetoone(); n+=1
            if len(w.P)>200: break
    print("3. three holders, 4 cells: steps",n,"E exact",good,"one-to-one",inj,"sequences stopped by an irrational axis",stop,"| facts kept, dropped, made:",tot)
    # two independent threefold facts, the first undone
    w=Whole(start(6)); 
    for s,c in[(lambda p:rot(p,0,K[0]),{0}),(lambda p:cn(p,0,1),{0,1}),(lambda p:cn(p,0,2),{0,2}),(lambda p:rot(p,3,K[1]),{3}),(lambda p:cn(p,3,4),{3,4}),(lambda p:cn(p,3,5),{3,5})]: auto(w,s,c)
    pts=[F(i,997) for i in range(1,997)]; b=[w.values(p,(3,4,5)) for p in pts]; both=len({tuple(sorted((k,x[2]) for k,x in f.items())) for _,_,f,_,_ in w.P})
    auto(w,lambda p:cn(p,0,2),{0,2}); a=[w.values(p,(3,4,5)) for p in pts]; print("   two facts (",both,"value pairs ), first undone: second changed for",sum(x!=y for x,y in zip(a,b)),"of 996; E",w.even())
    pair=cn(rot(start(2),0,K[0]),0,1); full=([F(1),F(0),F(0),F(1)],[F(0)]*4)
    print("   holders, least 2: linked pair",held(pair,2),"; fully linked pair",held(full,2))
    # 4. the undone value comes back to somebody
    out=[]
    for ang in((F(3,5),F(4,5)),(F(3,5),F(-4,5))):       # far question at +/- the same angle; near question x
        q=(ang[1],F(0),ang[0]); w=Whole((full[0],full[1])); w.make('c',0,Zq); w.make('b',1,q); mem=[(lo,ln,f['c'][2]) for lo,ln,f,_,_ in w.P]
        fold=[]; pieces=w.P; w.drop('c'); 
        # fresh supply: a is drawn from a new number, given b only
        num=den=F(0); plain=F(0)
        for (lo,ln,f,_,_),(_,_,c) in zip(w.P,mem):
            pa=weight(w.psi,{**f,'a':(0,AX[0],0)})/weight(w.psi,f); plain+=ln*pa
            if c==0: num+=ln*pa; den+=ln
        w.make('a',0,AX[0]); fo=[(ln,f['a'][2]) for lo,ln,f,_,_ in w.P for l2,n2,c in mem if l2<=lo<l2+n2 and c==0]
        out.append((str(num/den),str(sum(l for l,v in fo if v==0)/sum(l for l,_ in fo)),'without c: '+str(plain),w.even()))
    print("4. chance of a=0 for one who still knows c=0 (fresh number, same number), far choice 1 and 2:",out)
    # 5. trace: far answer with and without a near record that was made and undone
    q=(F(4,5),F(0),F(3,5)); u=Whole((full[0],full[1])); u.make('b',1,q); w=Whole((full[0],full[1])); w.make('c',0,Zq); w.make('b',1,q); w.drop('c')
    pts=[F(2*i+1,2000) for i in range(1000)]; print("5. far answer changed by a near record since undone: share",sum(u.values(p,'b')!=w.values(p,'b') for p in pts)/1000)
if __name__=='__main__': main()
