from fractions import Fraction as F
import itertools
def simplex(A,b,c):   # max c x, Ax=b, x>=0, b>=0; exact
    m=len(A); n=len(A[0]); T=[A[i][:]+[F(int(i==j)) for j in range(m)]+[b[i]] for i in range(m)]; B=[n+i for i in range(m)]
    def run(cost,ncol):
        z=[cost[j]-sum(cost[B[i]]*T[i][j] for i in range(m)) for j in range(n+m)]+[-sum(cost[B[i]]*T[i][-1] for i in range(m))]
        it=0
        while True:
            it+=1
            cand=[j for j in range(ncol) if z[j]>0]
            if not cand: return -z[-1]
            j=max(cand,key=lambda q:z[q]) if it<60 else cand[0]
            rows=[i for i in range(m) if T[i][j]>0]
            i=min(rows,key=lambda i:(T[i][-1]/T[i][j],B[i]))
            pv=T[i][j]; T[i]=[v/pv for v in T[i]]
            for k in range(m):
                if k!=i and T[k][j]!=0:
                    f=T[k][j]; T[k]=[u-f*v if v else u for u,v in zip(T[k],T[i])]
            f=z[j]; z[:]=[u-f*v if v else u for u,v in zip(z,T[i])]; B[i]=j
    v=run([F(0)]*n+[F(-1)]*m,n); assert v==0
    # drive artificials out
    for i in range(m):
        if B[i]>=n:
            j=next((j for j in range(n) if T[i][j]!=0),None)
            if j is None: continue
            pv=T[i][j]; T[i]=[u/pv for u in T[i]]
            for k in range(m):
                if k!=i and T[k][j]!=0:
                    f=T[k][j]; T[k]=[u-f*w for u,w in zip(T[k],T[i])]
            B[i]=j
    val=run(c+[F(0)]*m,n); x=[F(0)]*(n+m)
    for i in range(m): x[B[i]]=T[i][-1]
    return val,x[:n]
M=4
P=[(a,b) for a in range(0,M+1) for b in range(-M,M+1) if a>0 or b>0]
def vec(a,b):
    N=a*a+b*b; return dict(p=F(2*a*b,N),z=F(a*a-b*b,N),pi=F((a+b)%2,N),al=F(a%2,N),be=F(b%2,N),A=F(a*a,N),B=F(b*b,N))
V=[vec(*q) for q in P]
R={'p+pi':lambda v:v['p']+v['pi'],'p-pi':lambda v:v['p']-v['pi'],'z':lambda v:v['z'],'al-be':lambda v:v['al']-v['be'],'al+be':lambda v:v['al']+v['be'],
 'al+B':lambda v:v['al']+v['B'],'al-B':lambda v:v['al']-v['B'],'be+A':lambda v:v['be']+v['A'],'be-A':lambda v:v['be']-v['A']}
def lp(k0,k1,ns):
    f0=[R[k0](v) for v in V]; f1=[R[k1](v) for v in V]; n=len(P); o=[F(1)]*n; ze=[F(0)]*n
    A=[o+ze,ze+o]+[[v[k] for v in V]+[-v[k] for v in V] for k in ns]; b=[F(1),F(1)]+[F(0)]*len(ns)
    return simplex(A,b,[abs(s+t) for s,t in zip(f0,f1)]+[abs(s-t) for s,t in zip(f0,f1)])
for name,ns,keys in (('no blocking, silent for p,z,pi',['p','z','pi'],['p+pi','p-pi','z']),('blocking allowed, silent for p,z,pi,al,be',['p','z','pi','al','be'],list(R))):
    out=[]
    for k0,k1 in itertools.combinations(keys,2):
        v,x=lp(k0,k1,ns); out.append((v,k0,k1,[('x0' if i<len(P) else 'x1',P[i%len(P)],str(x[i])) for i in range(len(x)) if x[i]]))
    out.sort(key=lambda t:-t[0]); print(name)
    for t in out[:5]: print('  ',str(t[0]),round(float(t[0]),4),t[1:])
