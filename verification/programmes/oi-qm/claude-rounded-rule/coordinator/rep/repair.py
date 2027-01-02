import sys,pickle
from count import *
from collections import deque
idx={x:i for i,x in enumerate(TR)}
def edges(k,b):
    """P -> list of (level, from, to, x, v); level = K+max(B,B')  ; to=-1 if other end is not a linked triple"""
    D=defaultdict(list)
    for x in TR:
        n=bonds(x)
        for P,K,m,v,y in moves(x,1):
            D[P].append((K*k-b*min(n,m),idx[x],idx[canon(y)] if linked(y) else -1,x,v))
    return D
REP=[(1,0),(1,1),(2,0),(2,1),(3,0)]
def neg(P): return (-P[0],-P[1])
def imbalance(D,P,E):
    d=[0]*len(TR)
    for l,i,j,x,v in D[P]:
        if l<=E: d[i]-=1
    for l,i,j,x,v in D[neg(P)]:   # arrivals at x with P = reversed departures with -P
        if l<=E: d[i]+=1
    return d
def mcf(d,ed):
    """unit-capacity min number of removed edges with (removed in)-(removed out)=d ; returns set of edge numbers or None"""
    N=len(d); ex=[-q for q in d] # excess to push out
    flow=[0]*len(ed); out=defaultdict(list)
    for t,(l,i,j,x,v) in enumerate(ed): out[i].append(t); out[j].append(~t)
    while any(q>0 for q in ex):
        INF=10**9; dist=[0 if q>0 else INF for q in ex]; pre=[None]*N
        Q=deque(i for i in range(N) if ex[i]>0); inq=[q>0 for q in ex]
        while Q:
            i=Q.popleft(); inq[i]=False
            for t in out[i]:
                if t>=0:
                    if flow[t]: continue
                    j=ed[t][2]; c=1
                else:
                    if not flow[~t]: continue
                    j=ed[~t][1]; c=-1
                if dist[i]+c<dist[j]:
                    dist[j]=dist[i]+c; pre[j]=(i,t)
                    if not inq[j]: inq[j]=True; Q.append(j)
        T=[i for i in range(N) if ex[i]<0 and dist[i]<INF]
        if not T: return None
        j=min(T,key=lambda i:dist[i]); ex[j]+=1
        while pre[j] is not None:
            i,t=pre[j]
            if t>=0: flow[t]=1
            else: flow[~t]=0
            j=i
        ex[j]-=1
    return {t for t in range(len(ed)) if flow[t]}
if __name__=="__main__":
    ALL={}
    for k,b in((1,1),(1,2),(2,1),(1,3)):
        D=edges(k,b); tot=0;feas=True; rem={}
        for P in REP:
            lv=sorted({q[0] for q in D[P]}); row=[]
            for E in lv:
                d=imbalance(D,P,E); ed=[q for q in D[P] if q[0]<=E and q[2]>=0]
                nall=sum(q[0]<=E for q in D[P])
                f=mcf(d,ed)
                if f is None: feas=False
                else: rem[P,E]=[(ed[t][3],ed[t][4]) for t in f]
                row.append("E=%d:%s/%d(imb %d)"%(E,None if f is None else len(f),nall,sum(q for q in d if q>0)))
            print("k,b",k,b,"P",P,"removed/allowed:"," ".join(row))
        ALL[k,b]=rem
        print("k,b",k,b,"feasible",feas)
    pickle.dump(ALL,open("removed.pkl","wb"))
