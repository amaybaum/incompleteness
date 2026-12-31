"""X568 checks. numpy only (< 30 s); Lean if LEAN is set (Bounded alone; Inert needs W6/Return, Trivial needs W2/lean, see lean.sh). Ends "all as expected"."""
import numpy as np, os, subprocess, time
from line import start, put, step
t0=time.time(); bad=[]
def ok(name,c,*m): print('ok  ' if c else 'BAD ',name,*m,flush=True); c or bad.append(name)
r=np.random.default_rng(1);NB,Q,W=20,4,300; x=r.integers(0,2,(W,NB),dtype=np.uint8)
# W5 A: who remembers
def dev(up):
    T=3*Q*(NB-1)+12; L=T+2*Q*NB+40; o,n=start(L,W); put(o,n,L,[(2*Q+7+2*Q*m,up[:,m]) for m in range(NB)],[(4+2*Q*m,x[:,m]) for m in range(NB)]); e=[]
    for t in range(2,T):
        o,n=step(o,n)
        if t>=10+3*Q and (t-10)%(3*Q)==0: j=(t-10)//(3*Q); e.append(float((n[:,L+3]!=(x[:,j]&x[:,j-1])).mean()))
    return np.array(e)                                     # e[j-1] = share wrong at answer j
ok('W5 device right with both copies',dev(x).max()==0)
c=x.copy(); c[:,8]^=1; e=dev(c)
ok('copy of bit 8 reversed: answers 1..9 right (so the PLACE keeps bit 8), 10.. wrong in %.2f of the words for ever'%e[9:].mean(),e[:9].max()==0 and e[9:].min()>.3)
e=dev(r.integers(0,2,x.shape,dtype=np.uint8)); ok('second word independent of the first: wrong in %.2f'%e[5:].mean(),e[5:].mean()>.3)
# W5 B: one supply only, no copy: flashes of a fixed cell keep the count mod 3 for ever; the source runs away
D=8;T=600;L=T+D*NB+400;o,n=start(L,W); put(o,n,L,[(7+D*m,x[:,m]) for m in range(NB)]); z=3; H=[o[:,L+z],n[:,L+z]]; tail=[]
for t in range(2,T):
    o,n=step(o,n); H.append(n[:,L+z]); t>=T-3 and tail.append(n.copy())
H=np.array(H); good=True
for k in range(W):
    slots=[]; 
    for m in range(NB):
        if x[k,m]: slots.append((7+D*m+1-2*(len(slots)+1))//2)
    F=lambda n: sum(s<=n for s in slots)
    good&=[t for t in range(T) if H[t,k] and t>=z+3]==[t for t in (z+3*(n+1)+F(n) for n in range(T)) if t<T]
ok('one supply: flash number n of cell 3 comes at tick 3 + 3(n+1) + F(n) for %d random words'%W,good)
ok('one supply: the source stands at minus the number of ones',all(all(q[k,L-int(x[k].sum())] for q in tail) for k in range(W)))
# W6: inert bit; loss needs a fair hidden cell
R={0:("100","0.0","001"),1:("111","0.0","111"),2:("001","0.0","100"),3:("101","1.1","101")};Z=24;s=np.arange(0,Z,4)
def st(o,X):
    m=np.zeros(X.shape,np.uint8)
    for a in(-1,-2,-3): m+=np.roll(X,1,a)+np.roll(X,-1,a)
    return o^((m>=2)&(m<=4))
def ring(p,W):
    P=[]
    for _ in(0,1):
        A=(r.random((W,7,7,Z))<p).astype(np.uint8)
        for h in range(Z):
            for y in range(3):
                for q in range(3):
                    if R[h%4][y][q]!='.': A[:,2+q,2+y,h]=int(R[h%4][y][q])
            if h%4==3: A[:,3,3,h]=1
        P.append(A)
    return P
A,B=ring(.5,30); A[:,3,3,s]=r.integers(0,2,(30,6)); A2=A.copy(); A2[:,3,3,8]^=1; o,n,o2,n2=A,B,A2,B; cells=set()
for t in range(2,200): o,n=n,st(o,n); o2,n2=n2,st(o2,n2); cells|=set(map(tuple,np.argwhere(n!=n2)[:,1:].tolist()))
ok('W6: the stored bit reversed: no other cell of space differs in 200 ticks',cells=={(3,3,8)})
for p in(.5,.05,.004):
    A,B=ring(p,1500); b=r.integers(0,2,(1500,6)); A[:,3,3,s]=b; q=float((st(A,B)[:,3,3,s]==b).mean()); ok('W6: hidden cells one with chance %.3f: b still shown at tick 2 in %.3f'%(p,q),abs(q-(1-p))<.02)
# W8: second message
g=np.random.default_rng(7);N=80;d1=[];m1=[];m2=[]
for w in range(3):
    o,n=[(g.random((N,)*3)<.004).astype(np.uint8) for _ in(0,1)]
    for q in(o,n): q[:14]=g.integers(0,2,(14,N,N))
    for t in range(330): o,n=n,st(o,n)
    o2,n2=o.copy(),n.copy(); c=slice(10,30); o2[c,c,c]=n2[c,c,c]=0; rd=(slice(54,64),slice(15,25),slice(15,25))
    for t in range(130):
        o,n=n,st(o,n); o2,n2=n2,st(o2,n2)
        if t>=90: d1.append((n!=n2)[rd].mean()); m1.append(n[rd].mean()); m2.append(n2[rd].mean())
ok('W8: burnt region: the twins differ at the reader in %.2f of the cells, but the ones are %.3f and %.3f'%(np.mean(d1),np.mean(m1),np.mean(m2)),np.mean(d1)>.4 and abs(np.mean(m1)-np.mean(m2))<.01)
lean=os.environ.get('LEAN')
if lean:
    q=subprocess.run([lean,os.path.join(os.path.dirname(os.path.abspath(__file__)),'Bounded.lean')],capture_output=True,text=True); q=q.stdout+q.stderr; ok('Lean Bounded.leaves','error' not in q and 'sorry' not in q and 'depends on axioms' in q)
print('%.0f s'%(time.time()-t0)); print('all as expected' if not bad else 'FAILED '+str(bad))
