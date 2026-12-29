import itertools, numpy as np
from collections import Counter, defaultdict
from fractions import Fraction as Fr
q=3
# reading of c: c_j+=c, p-=p_j. reading of p: c_j+=p, c+=p_j.  Both preserve the pairing.
def cl(sup):
    ch=[range(q)]*2+[s for x in sup for s in x]; rows=[]
    for p,c,p1,c1,p2,c2,p3,c3 in itertools.product(*ch):
        P0,C0=p,c
        c1=(c1+c)%q; p=(p-p1)%q; mid=(p,c)
        c2=(c2+p)%q; c=(c+p2)%q
        c3=(c3+c)%q; p=(p-p3)%q
        rows.append(dict(P0=P0,C0=C0,mid=mid,m1=c1,m2=c2,m3=c3,x2=p2,x1=p1,fin=(p,c)))
    return rows
h=(range(q),(0,)); f=((0,),(0,)); u=(range(q),range(q))
for nm,s in (('half',h),('full',f),('unknown',u)):
    r=cl([s]*3); N=len(r)
    print(nm,'states',N,'P(m3=m1)',Fr(sum(a['m3']==a['m1'] for a in r),N),
      'P(m3-x2=m1)',Fr(sum((a['m3']-a['x2'])%q==a['m1'] for a in r),N),
      'record table values',sorted(set(Counter((a['m1'],a['m2'],a['m3']) for a in r).values())),
      'P(m1=C0)',Fr(sum(a['m1']==a['C0'] for a in r),N),'P(m2=P0)',Fr(sum(a['m2']==a['P0'] for a in r),N))
    G=defaultdict(Counter); G0=defaultdict(Counter)
    for a in r: G[a['m1'],a['m2']][a['mid']]+=1; G0[a['m1'],a['m2']][a['P0'],a['C0']]+=1
    print('   selected on (m1,m2): pairs possible between readings',max(map(len,G.values())),'; initial pairs possible',max(map(len,G0.values())))
# joint table (m1, m3, x2 read instead of m2)
def table_cl(which):
    r=cl([h]*3); return {k:v/len(r) for k,v in Counter((a['m1'],a[which],a['m3']) for a in r).items()}
# quantum: systems T,1,2,3. pointer start |c=0>. c basis computational.
w=np.exp(2j*np.pi/q); Fm=np.array([[w**(a*b) for b in range(q)] for a in range(q)])/q**.5  # columns |p=b> in c-basis
def cnot(psi,ctl,tgt,s=1): 
    out=np.zeros_like(psi)
    for ix in np.ndindex(psi.shape):
        j=list(ix); j[tgt]=(j[tgt]+s*ix[ctl])%q; out[tuple(j)]+=psi[ix]
    return out
def ap(psi,U,k): return np.moveaxis(np.tensordot(U,psi,(1,k)),0,k)
def quantum(which):
    tab=defaultdict(float)
    for t0 in range(q):
        psi=np.zeros((q,)*4,complex); psi[t0,0,0,0]=1
        psi=cnot(psi,0,1)
        psi=ap(psi,Fm.conj().T,0); psi=cnot(psi,0,2); psi=ap(psi,Fm,0)
        psi=cnot(psi,0,3)
        if which=='x2': psi=ap(psi,Fm.conj().T,2)
        P=abs(psi)**2
        assert abs(P.sum()-1)<1e-12
        for ix in np.ndindex(P.shape): tab[ix[1],ix[2],ix[3]]+=P[ix]/q
    return tab
Qm=quantum('m2'); Cm=table_cl('m2')
print('quantum versus half-known, records m1,m2,m3: max difference',max(abs(Qm[k]-Cm.get(k,0)) for k in Qm))
Qx=quantum('x2'); Cx=table_cl('x2')
d={s:max(abs(Qx[a,(s*b)%q,c]-Cx.get((a,b,c),0)) for a,b,c in Qx) for s in (1,-1)}
print('same with other slot x2 read in place of m2 (sign convention +-):',d)
print('quantum P(m3=m1)',sum(v for k,v in Qm.items() if k[0]==k[2]),' best offset rule with x2',max(sum(v for k,v in Qx.items() if (k[2]+s*k[1]-k[0])%q==0) for s in (1,-1)))
# GHZ q=2
best=max(sum([(x[0]+x[1]+x[2])%2==0]+[(sum(x)-x[i]+0*1+ (sum(y)-sum(y))+0)%2==9 for i in range(0)]+[(x[i]+y[(i+1)%3]+y[(i+2)%3])%2==1 for i in range(3)]) for x in itertools.product((0,1),repeat=3) for y in itertools.product((0,1),repeat=3))
X=np.array([[0,1],[1,0]]);Y=np.array([[0,-1j],[1j,0]]); g=np.zeros(8);g[0]=g[7]=2**-.5
k3=lambda a,b,c:np.kron(a,np.kron(b,c))
print('GHZ rules met: classical best',best,'of 4; quantum values',[round((g @ M @ g).real,12) for M in (k3(X,X,X),k3(X,Y,Y),k3(Y,X,Y),k3(Y,Y,X))])
