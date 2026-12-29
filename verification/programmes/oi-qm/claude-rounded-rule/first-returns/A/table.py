import pickle,sys
from count import *
k,b=1,2
REM=pickle.load(open("removed.pkl","rb"))[k,b]
G=[(a,s,t) for a in(0,1) for s in(1,-1) for t in(1,-1)]
def g(e,c): 
    p=(c[1],c[0]) if e[0] else c
    return (e[1]*p[0],e[2]*p[1])
n2=lambda c:(-c[0],-c[1])
def norm(x,v):
    z=sorted(zip(x,v)); o=z[0][0]
    return tuple((a[0]-o[0],a[1]-o[1]) for a,_ in z),tuple(w for _,w in z)
def rev(x,v): return norm([(a[0]+w[0],a[1]+w[1]) for a,w in zip(x,v)],[n2(w) for w in v])
half=lambda P:P[0]>0 or(P[0]==0 and P[1]>0)
def level(P,E):
    r=tuple(sorted(map(abs,P),reverse=True)); L=[e for (p,e) in REM if p==r and e<=E]
    return r,(max(L) if L else None)
cache={}
def removed(P,E):
    """set of (x,v) departures with total P forbidden at E"""
    if P==(0,0): return set()
    r,l=level(P,E)
    if l is None: return set()
    if (P,l) not in cache:
        if half(P):
            e=next(e for e in G if g(e,r)==P)
            cache[P,l]={norm([g(e,c) for c in x],[g(e,c) for c in v]) for x,v in REM[r,l]}
        else: cache[P,l]={rev(x,v) for x,v in removed(n2(P),E)}
    return cache[P,l]
def build(x,E,EXTRA=True):
    n=bonds(x); I=defaultdict(list);O=defaultdict(list);BI={};BO={}
    for s,D,BB in((-1,I,BI),(1,O,BO)):
        for P,K,m,v,y in moves(x,s):
            if K*k-b*min(n,m)>E: continue
            if EXTRA and len(x)==3:
                if s==1 and norm(x,v) in removed(P,E): continue
                if s==-1 and norm(y,v) in removed(P,E): continue
            D[P].append(v); BB[v]=m
    key=lambda v:(sum(w!=(0,0) for w in v),v)
    T={}
    for P in set(I)|set(O):
        if not(half(P) or P==(0,0)): continue
        i,o=I[P],O[P]
        if len(i)!=len(o) and EXTRA: raise SystemExit("unbalanced %s %s %d"%(x,P,E))
        F={v for v in i if v in BO and v in o and n==0 and BI[v]==0 and BO[v]==0}
        i=sorted((v for v in i if v not in F),key=key)
        if P==(0,0): o=[tuple(n2(w) for w in v) for v in reversed(i)]
        else: o=sorted((v for v in o if v not in F),key=key,reverse=True)
        M=dict(zip(i,o)); M.update({v:v for v in F})
        if len(i)!=len(o): 
            for v in i[len(o):]: M[v]=v
        T.update(M)
        if P!=(0,0):
            T.update({tuple(n2(w) for w in c):tuple(n2(w) for w in a) for a,c in M.items()})
    return T
num={v:str(i) for i,v in enumerate(V)}
def dump(fn,EXTRA=True):
    c=0
    with open(fn,"w") as f:
        for S,lo,hi in((PAIRS,-2,2),(TR,-4,3)):
            for x in S:
                for E in range(lo,hi+1):
                    T=build(x,E,EXTRA)
                    for a,d in sorted(T.items()):
                        f.write("%d %s %d %s %s\n"%(len(x)," ".join("%d %d"%q for q in x),E,"".join(num[w] for w in a),"".join(num[w] for w in d))); c+=1
    print(fn,"rows",c)
if __name__=="__main__":
    dump("table.txt"); dump("table_noextra.txt",False)
    L=open("table.txt").read().split("\n")
    # corrupted: one outgoing entry copied from a neighbouring row of same x,E,P would break one-to-one; choose first such pair
    for j in range(len(L)//2,len(L)):
        a,c=L[j].split(),L[j+1].split()
        if a[:-2]==c[:-2] and a[-1]!=c[-1]:
            a[-1]=c[-1]; L[j]=" ".join(a); break
    open("table_corrupt.txt","w").write("\n".join(L))
    # how symmetric is the forbidden set?
    s=t=0
    for (r,l),lst in REM.items():
        st=set(lst)
        for e in G:
            if e!=G[0] and g(e,r)==r:
                s+=sum(norm([g(e,c) for c in x],[g(e,c) for c in v]) in st for x,v in lst); t+=len(lst)
    print("forbidden moves whose mirror image is also forbidden: %d of %d"%(s,t))
