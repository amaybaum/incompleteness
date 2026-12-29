import random,itertools
from math import log2
from collections import defaultdict
R=random.Random(4)
def ring(L):return [[1 if (i-j)%L in(1,L-1) else 0 for j in range(L)] for i in range(L)]
def torus(n):
    V=list(itertools.product(range(n),repeat=3));I={v:i for i,v in enumerate(V)};A=[[0]*len(V) for _ in V]
    for v in V:
        for d in range(3):
            for s in(1,-1):
                w=list(v);w[d]=(w[d]+s)%n;A[I[v]][I[tuple(w)]]+=1
    return A
def keeps(A,q):
    n=len(A)
    for _ in range(200):
        u,v,a,b=[[R.randrange(q) for _ in range(n)] for _ in range(4)]
        f=lambda u,v:(v,[(sum(x*y for x,y in zip(r,v))-w)%q for r,w in zip(A,u)])
        w=lambda u,v,a,b:sum(x*y-z*t for x,y,z,t in zip(u,b,v,a))%q
        if w(u,v,a,b)!=w(*f(u,v),*f(a,b)):return False
    return True
print('C1 pairing kept: ring8 q3,q5',keeps(ring(8),3),keeps(ring(8),5),'; torus 3^3 q3,q5',keeps(torus(3),3),keeps(torus(3),5))
A=ring(8);A[0][3]=1
print('C1 CONTROL one-way link:',keeps(A,3))
# SM 3.1: coupling matrix for all states of a ring L=6,q=2
L=6;ns=0
for x in itertools.product(range(2),repeat=L):
    M=[[0]*L for _ in range(L)]
    for i in range(L):
        M[i][(i-1)%L]+=1;M[i][(i+2)%L if x[(i+1)%L]==0 else (i+1)%L]+=1
    ns+=all(M[i][j]==M[j][i] for i in range(L) for j in range(L))
print('C1 SM 3.1 ring rule: states with symmetric coupling',ns,'of',2**L)
def rank_add(B,v,q):
    v=v[:]
    for p,b in B:
        if v[p]:
            c=v[p];v=[(x-c*y)%q for x,y in zip(v,b)]
    for p,x in enumerate(v):
        if x:
            i=pow(x,-1,q);B.append((p,[(y*i)%q for y in v]));return True
    return False
def inspan(B,v,q):
    for p,b in B:
        if v[p]:
            c=v[p];v=[(x-c*y)%q for x,y in zip(v,b)]
    return not any(v)
def see(A,vis,q,T,full=True):
    n=len(A);e=lambda k:[int(i==k) for i in range(2*n)]
    u=[e(i) for i in range(n)];v=[e(n+i) for i in range(n)];B=[];out=[]
    for t in range(T):
        for i in vis:rank_add(B,v[i],q)
        out.append((len(B),sum(inspan(B,u[i],q) and inspan(B,v[i],q) for i in range(n)) if full or t==T-1 else None))
        w=[[(sum(A[i][j]*v[j][k] for j in range(n) if A[i][j])-u[i][k])%q for k in range(2*n)] for i in range(n)]
        u,v=v,w
    return out
o=see(ring(12),[0,1],3,14);print('C2 ring 12, 2 cells seen: (digits known of 24, cells whose present pair is known) per tick',o)
A=ring(12)
for i,j in((1,2),(0,11)):A[i][j]=A[j][i]=0
print('C2 CONTROL link cut:',see(A,[0,1],3,14)[-1])
T3=torus(5);V=list(itertools.product(range(5),repeat=3));vis=[i for i,v in enumerate(V) if max(v)<2]
o=see(T3,vis,7,32,False);print('C2 torus 5^3, 8 of 125 cells seen, q=7, digits known of 250:',[a for a,b in o][::4],'end',o[-1])
o=see(T3,vis+[V.index((0,1,3)),V.index((2,4,1))],7,32,False);print('   two more seen cells off the symmetry axes:',[a for a,b in o][::4],'end',o[-1])
def info(k,m,tr,fresh=False):
    s=0
    for _ in range(tr):
        tab=[[R.getrandbits(1) for _ in range(1<<k)] for _ in range(m+1)]
        H=defaultdict(lambda:[0,0])
        for u in range(1<<k):
            h=tuple(tab[t][u] for t in range(m))
            if fresh:H[h][0]+=1;H[h][1]+=1
            else:H[h][tab[m][u]]+=1
        n=sum(map(sum,H.values()))
        ent=lambda a:-sum(x/sum(a)*log2(x/sum(a)) for x in a if x)
        tot=[sum(h[i] for h in H.values()) for i in(0,1)]
        s+=ent(tot)-sum(sum(h)/n*ent(h) for h in H.values())
    return s/tr
for k in(6,10):print('C3 key',k,'bits: information of full history of m readings about the next:',' '.join('%d:%.3f'%(m,info(k,m,10)) for m in(0,2,4,6,8,10,12,14,18)))
print('C3 CONTROL fresh digit:',info(6,8,3,True))
# record cell with store: write a fact f into x, wait, show. history f=0/1, current facts equal
k=8;tab=[[R.getrandbits(1) for _ in range(1<<k)] for _ in range(4)];c={0:defaultdict(int),1:defaultdict(int)}
for f in(0,1):
    for u in range(1<<k):
        for v0 in(0,1):
            for p in(0,1):
                x=f;v=v0^tab[0][u]^tab[1][u];sh=x;p,v=v,p;v^=tab[2][u];st=v^0
                c[f][(sh)]+=1;c[f]['s%d'%(p)]+=1
print('C3 record written with f, shown later: P(1|f=0),P(1|f=1)=',c[0][1]/1024,c[1][1]/1024,'; digit handed out by the store:',c[0]['s1']/1024,c[1]['s1']/1024)
