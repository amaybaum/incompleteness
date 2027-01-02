"""Two carriers, quantum sign. Preparations = lists of certain answers that the sign rule allows, also on questions that exclude each other.
Is there a world with conditions R, C, O, N and a half-step that holds a preparation with Bell value 4?"""
import itertools,sys
Q=[(a,b) for a in range(4) for b in range(4) if (a,b)!=(0,0)]      # letters 0, 1=X, 2=Z, 3=Y
cl=lambda a,b:a and b and a!=b
ex=lambda p,q:bool(cl(p[0],q[0]))^bool(cl(p[1],q[1]))               # exclude each other
TH={(1,2):3,(2,1):3,(1,3):2,(3,1):2,(2,3):1,(3,2):1}
def mul(a,b): return b if a==0 else a if b==0 else 0 if a==b else TH[a,b]
add=lambda p,q:(mul(p[0],q[0]),mul(p[1],q[1]))
F={(1,2):3,(2,3):3,(3,1):3,(2,1):1,(3,2):1,(1,3):1}                 # quarter turns  (X,Z,Y odd)
F={k:v for k,v in F.items()}
def sg(p,q,odd=1):
    t=sum(F.get((a,b),0) for a,b in zip(p,q)); assert t%2==0
    return (t//2)%2 if odd else 0
def close(D,odd=1):
    """all consequences; None if they clash"""
    D=dict(D); ch=True
    while ch:
        ch=False
        for p,q in itertools.combinations(list(D),2):
            if ex(p,q): continue
            r=add(p,q); v=D[p]^D[q]^sg(p,q,odd)
            if r in D:
                if D[r]!=v: return None
            else: D[r]=v; ch=True
    return D
fz=lambda D:frozenset(D.items())
def poss(s,q):
    d=dict(s); return [d[q]] if q in d else [0,1]
def nxt(s,q,a,odd=1):
    d={p:v for p,v in s if not ex(p,q)}; d[q]=a
    c=close(d,odd); assert c is not None,(s,q,a); return fz(c)
def half(s,sX,sZ,odd=1):
    """X1 -> Z1 turned by sX, Z1 -> X1 turned by sZ, Y1 kept; joint questions by the line constants"""
    im={0:(0,0),1:(2,sX),2:(1,sZ),3:(3,0)}; out={}
    for (a,b),v in s:
        l,t=im[a]; out[(l,b)]=v^t
    return frozenset(out.items())
def world(starts,hs,odd=1):
    S=list(starts); ix={s:i for i,s in enumerate(S)}; i=0
    while i<len(S):
        s=S[i]; i+=1
        new=[nxt(s,q,a,odd) for q in Q for a in poss(s,q)]+[half(s,*hs,odd)]
        for t in new:
            if t not in ix: ix[t]=len(S); S.append(t)
        assert len(S)<5000
    return S,ix
def check(S,ix,hs,odd=1):
    bad=dict(R=0,O=0,C=0,Hx=0,Hpart=0,rule=0)
    for s in S:
        d=dict(s)
        if close(d,odd)!=d: bad['rule']+=1
        for p in Q:
            for a in poss(s,p):
                t=nxt(s,p,a,odd)
                if poss(t,p)!=[a]: bad['R']+=1
                for q in Q:
                    if ex(p,q):
                        if poss(t,q)!=[0,1]: bad['O']+=1
                    else:
                        for b in poss(t,q):
                            if b not in poss(s,q): bad['C']+=1; continue
                            u=nxt(s,q,b,odd)
                            if a not in poss(u,p) or nxt(u,p,a,odd)!=nxt(t,q,b,odd): bad['C']+=1
        h=half(s,*hs,odd); e=dict(h)
        if close(e,odd)!=e: bad['Hx']+=1
        for b in (1,2,3):
            q=(0,b)
            if set(poss(h,q))-set(poss(s,q)): bad['Hpart']+=1; continue
            for a in poss(h,q):
                if nxt(h,q,a,odd)!=half(nxt(s,q,a,odd),*hs,odd): bad['Hpart']+=1
    return bad
def capacity(S,qs,odd=1):
    """largest number of preparations with pairwise disjoint record sets is at most the number of records a smallest-record choice can take:
    every preparation has a record in which open answers are 0; here the exact cheap bound: number of distinct such records"""
    out=set()
    for s in S:
        r=[];t=s
        for q in qs:
            a=poss(t,q)[0]; r.append(a); t=nxt(t,q,a,odd)
        out.add(tuple(r))
    return len(out)
if __name__=="__main__":
    for odd,hs in ((1,(0,1)),(0,(0,0))):
        # Bell start: XX, XZ, ZX certain.  The rule settles ZZ.
        st=[fz(close({(1,1):0,(1,2):0,(2,1):0},odd))]
        S,ix=world(st,hs,odd); d=dict(st[0])
        corr=[(d.get((a,b)),sg((a,0),(0,b),odd)) for a in(1,2) for b in(1,2)]
        print("odd" if odd else "even","exchange",hs,"preparations",len(S),"start",sorted(d.items()),"faults",check(S,ix,hs,odd))
        import collections
        print("   sizes",sorted(collections.Counter(len(s) for s in S).items()))
        mx=max(capacity(S,qs,odd) for k in (1,2) for qs in itertools.product(Q,repeat=k))
        print("   largest number told apart by tests of up to 2 questions <=",mx)
