# Five cells (x,p) mod 3; checks are the cyclic shifts of  x1 + p2 - p3 - x4 style combinations (known five-cell code). Pure arithmetic, all cases.
import itertools
q=3;n=5
def row(k):  # generator X Z Z^-1 X^-1 I shifted: coefficients (shift in x, shift in p)
    a=[0]*n;b=[0]*n
    a[k%n]=1;b[(k+1)%n]=1;b[(k+2)%n]=-1;a[(k+3)%n]=-1
    return a,b
w=lambda u,v:sum(u[0][i]*v[1][i]-u[1][i]*v[0][i] for i in range(n))%q
S=[row(k) for k in range(4)]
print('checks compatible',all(w(a,b)==0 for a in S for b in S))
errs=[([0]*n,[0]*n)]
for i in range(n):
    for x,p in itertools.product(range(q),repeat=2):
        if (x,p)!=(0,0):
            a=[0]*n;b=[0]*n;a[i]=x;b[i]=p;errs.append((a,b))
syn={}
for e in errs: syn.setdefault(tuple(w(e,s) for s in S),[]).append(e)
print('single faults incl. none',len(errs),'distinct check results',len(syn),'of',q**4)
# digits of the protected pair: combinations compatible with all checks, not themselves checks
vecs=[(v[:n],v[n:]) for v in itertools.product(range(q),repeat=2*n)]
N=[v for v in vecs if all(w(v,s)==0 for s in S)]
span={tuple(sum(c[k]*S[k][z][i] for k in range(4))%q for z in(0,1) for i in range(n)) for c in itertools.product(range(q),repeat=4)}
L=[v for v in N if tuple(v[0]+v[1]) not in span]
print('compatible combinations',len(N),'of which checks',len(span))
A=L[0];B=next(v for v in L if w(A,v)==1)
wt=lambda v:sum(1 for i in range(n) if v[0][i] or v[1][i])
print('fewest cells carrying anything about the protected pair',min(wt(v) for v in L))
bad=0;tot=0
import random
r=random.Random(1)
for t in range(3000):            # state = any 10 digits with checks 0; protected digits = w(state,A), w(state,B)
    st=r.choice(N);
    for e in errs:
        d=([ (st[0][i]+e[0][i])%q for i in range(n)],[(st[1][i]+e[1][i])%q for i in range(n)])
        f=syn[tuple(w(d,s) for s in S)][0]
        c=([(d[0][i]-f[0][i])%q for i in range(n)],[(d[1][i]-f[1][i])%q for i in range(n)])
        tot+=1;bad+=(w(c,A),w(c,B))!=(w(st,A),w(st,B))
print('repairs tried',tot,'wrong',bad)
naive=sum((w(([(st[0][i]+e[0][i])%q for i in range(n)],[(st[1][i]+e[1][i])%q for i in range(n)]),A),)!=(w(st,A),) for st in N[:50] for e in errs)
print('control without repair, wrong',naive,'of',50*len(errs))
