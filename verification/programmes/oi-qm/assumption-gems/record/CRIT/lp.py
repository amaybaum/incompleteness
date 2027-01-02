import sys,numpy as np
from itertools import product,combinations
from scipy.sparse import coo_matrix
from scipy.optimize import linprog
N=int(sys.argv[1]); mode=sys.argv[2]   # bare: only all-x / all-p runs. ns: all lists of B's questions, full no-signalling. fix: S with A's other questions = 0
sg=(1,-1); A=list(product(sg,repeat=N)); O=[(a,b) for a in A for b in A]; no=len(O)
Sg=list(product((0,1),repeat=N))
Y=list(product((0,1),repeat=N)) if mode in('ns',) else [(0,)*N,(1,)*N]
P=list(combinations(range(N),2)); T=list(product(sg,repeat=3))
bs={(s,y):k*no for k,(s,y) in enumerate(product(Sg,Y))}; off=len(bs)*no
bw={(s,p):off+8*k for k,(s,p) in enumerate(product(Sg,P))}; nv=off+8*len(bw)
R=[];C=[];V=[];rhs=[];r=0
def row(d,b):
    global r
    for k,v in d.items(): R.append(r);C.append(k);V.append(v)
    rhs.append(b); r+=1
for b in bs.values(): row({b+k:1 for k in range(no)},1)
for b in bw.values(): row({b+k:1 for k in range(8)},1)
for s in Sg:
    for (i,j) in P:
        w=bw[s,(i,j)]
        for q in (0,1):
            d={w+k:t[q]*t[2] for k,t in enumerate(T)}
            for k,(a,b) in enumerate(O): d[bs[s,(q,)*N]+k]=-a[i]*b[i]*a[j]*b[j]
            row(d,0)
        if s!=Sg[0]:
            for n in product(sg,repeat=2):
                d={}
                for k,t in enumerate(T):
                    if t[:2]==n: d[w+k]=1; d[bw[Sg[0],(i,j)]+k]=-1
                row(d,0)
if mode=='ns':
    # changing ONE party's question never changes the table of the other 2N-1; and A's product in comparison runs is that of ordinary runs
    for s in Sg:
        for y in Y:
            for i in range(N):
                for who in (0,1):
                    q=(s,y)[who]
                    if q[i]: continue
                    q2=q[:i]+(1,)+q[i+1:]; b1=bs[s,y]; b2=bs[(q2,y) if who==0 else (s,q2)]
                    g={}
                    for k,o in enumerate(O):
                        o=list(map(list,o)); o[who][i]=0; g.setdefault(str(o),[]).append(k)
                    for ks in g.values(): row({**{b1+k:1 for k in ks},**{b2+k:-1 for k in ks}},0)
        for (i,j) in P:
            d={bw[s,(i,j)]+k:t[2] for k,t in enumerate(T)}
            for k,(a,b) in enumerate(O): d[bs[s,Y[0]]+k]=-a[i]*a[j]
            row(d,0)
c=np.zeros(nv)
def addS(i,wt=1.):
    for s in Sg:
        if mode=='fix' and any(s[j] for j in range(N) if j!=i): continue
        m=2 if mode=='fix' else len(Sg)
        for k,(a,b) in enumerate(O):
            c[bs[s,(0,)*N]+k]-=wt*2/m*a[i]*b[i]; c[bs[s,(1,)*N]+k]-=wt*2/m*(-1)**s[i]*a[i]*b[i]
if mode=='pairjoint': pass
for i in range(N): addS(i)
M=coo_matrix((V,(R,C)),shape=(r,nv)).tocsr()
z=linprog(c,A_eq=M,b_eq=rhs,bounds=(0,None),method='highs-ipm' if N>2 else 'highs')
print(N,mode,"vars",nv,"rows",r,z.status,"sum S",-z.fun,"mean",-z.fun/N)
