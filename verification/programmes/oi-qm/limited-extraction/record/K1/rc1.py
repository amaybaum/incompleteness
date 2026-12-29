from itertools import product
import random,sys
# ---- A. contact rule on all local states; matter=('m',full,x,p) token=('t',d,t)
def con(a,b,T=None,xor=False,gate=False):
    if a[0]=='t' and b[0]=='t': return a,b
    if a[0]=='t': b,a=con(b,a,T,xor,gate); return a,b
    if b[0]=='t':
        _,f,x,p=a;_,d,t=b
        if t==0: f,p,d=1-f,d,p
        t+=1
        return ('m',f,x,p),('t',d,t%T if T else t)
    fa,fb=a[1],b[1]
    if fa and fb:
        return (('m',1,a[2],a[3]^b[3]),('m',1,b[2]^a[2],b[3])) if gate else (a,b)
    if fa!=fb:
        if fa: return (('m',1,a[3],a[2]),b) if b[2] else (a,b)
        return (a,('m',1,b[3],b[2])) if a[2] else (a,b)
    return (a,('m',0,b[2]^a[2],b[3])) if xor else (a,b)
B=(0,1);M=[('m',f,x,p) for f in B for x in B for p in B]
for T in(None,3):
    K=[('t',d,t) for d in B for t in(range(-8,9) if T is None else range(T))]
    im=[con(a,b,T) for a in M for b in K]; full=len(set(im))==len(im)
    onto=all((a,('t',d,t)) in set(im) for a in M for d in B for t in(range(-7,9) if T is None else range(T)))
    print("matter-token, count",T or "whole numbers -8..8",": one-to-one",full,"onto",onto)
print("matter-matter one-to-one:",all(len({con(a,b,None,x,g) for a in M for b in M})==64 for x in(0,1) for g in(0,1)))
# ---- B. complete search over all parallel plans: any set of disjoint meetings each step, history-dependent
def match(L):
    if not L: yield [];return
    h,r=L[0],L[1:]
    yield from match(r)
    for i in range(len(r)):
        for m in match(r[:i]+r[i+1:]): yield [(h,r[i])]+m
def vis(w): return tuple((e[1],e[2],e[3]) if e[0]=='m' and not e[1] else (1,) if e[0]=='m' else e[2] for e in w)
def search(T,rest,L,gate=False,cap=400000):
    start=tuple(sorted(((x,p),(('m',1,x,p),)+rest) for x in B for p in B)); lvl={start};ms=[m for m in match(list(range(1+len(rest)))) if m];n=0
    for s in range(1,L+1):
        nx=set()
        for node in lvl:
            for m in ms:
                cl={}
                for u,w in node:
                    w=list(w)
                    for i,j in m: w[i],w[j]=con(w[i],w[j],T,True,gate)
                    cl.setdefault(vis(w),[]).append((u,tuple(w)))
                for c in cl.values():
                    if len(c)==1: return "both digits known at step %d"%s
                    nx.add(tuple(c))
        lvl=nx;n+=len(nx)
        if n>cap: return "stopped after step %d (nothing yet), %d situations"%(s,n)
    return "never in %d steps, %d situations"%(L,n)
F,B1,B0=('m',1,0,0),('m',0,1,0),('m',0,0,0)
for T in(1,2,3,4,5):
    print("T",T,"tokens t=0,0:",search(T,(F,B1,('t',0,0),('t',0,0)),T+2),"| t=0,-1:",search(T,(F,B1,('t',0,0),('t',0,(-1)%T)),T+2))
print("whole numbers, tokens 0,-1:",search(None,(F,B1,('t',0,0),('t',0,-1)),7))
print("whole numbers + pairing-keeping gate between full pairs:",search(None,(F,B1,('t',0,0),('t',0,0),('t',0,0)),4,True), "| spare pair made from a bare (0,0):",search(None,(B0,B1,('t',0,0),('t',0,0),('t',0,0)),5,True,900000))
