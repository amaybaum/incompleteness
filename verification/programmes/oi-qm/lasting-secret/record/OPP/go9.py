# greatest strength of n alike cells when they may depend on each other in any way (symmetric), quantum rule and ordinary rule
import sys, itertools, numpy as np
def lp(c,A):      # maximise c.x with -A x <= 1, x free; dense simplex on the dual side is not needed, x = 0 is allowed
    m,n=A.shape; T=np.zeros((m+1,2*n+m+1)); T[:m,:n]=-A; T[:m,n:2*n]=A; T[:m,2*n:2*n+m]=np.eye(m); T[:m,-1]=1; T[m,:n]=-c; T[m,n:2*n]=c
    T[:m,-1]+=1e-7*np.random.default_rng(0).random(m); B=list(range(2*n,2*n+m))
    for it in range(5000):
        j=int(T[m,:-1].argmin())
        if T[m,j]>-1e-9: return T[m,-1]
        q=np.where(T[:m,j]>1e-9,T[:m,-1]/np.where(T[:m,j]>1e-9,T[:m,j],1),np.inf); i=int(q.argmin())
        if q[i]==np.inf: return np.inf
        T[i]/=T[i,j]; z=T[:,j].copy(); z[i]=0; T-=np.outer(z,T[i]); B[i]=j
    return None
sys.path.insert(0,'../LIMIT')
src=open('../LIMIT/e.py').read().split('for n in (1,2,3,4)')[0]; exec(src)
def rowsym(n,law):
    R=set(); idx={}
    for k in itertools.product(range(n+1),repeat=3):
        if 0<sum(k)<=n: idx[k]=len(idx)
    for s in lagr(n):
        base=[];span={(0,)*(2*n):(0,0)}
        for v in sorted(s):
            if v in span: continue
            b=len(base);base.append(v)
            for u,(m,q) in list(span.items()): span[tuple(a^c for a,c in zip(u,v))]=(m|1<<b,(q+sgn(u,v,n))%2)
        for c in range(2**n):
            co=[0]*len(idx)
            for v,(m,q) in span.items():
                k=(sum(v[j]&~v[j+n]&1 for j in range(n)),sum(v[j+n]&~v[j]&1 for j in range(n)),sum(v[j]&v[j+n] for j in range(n)))
                if sum(k): co[idx[k]]+=(-1)**(bin(m&c).count('1')+(q if law=='quantum' else 0))
            R.add(tuple(co))
    return idx,np.array(sorted(R))
for n in(1,2,3,4):
    for law in('quantum','ordinary'):
        idx,A=rowsym(n,law); c=np.zeros(len(idx)); c[idx[1,0,0]]=c[idx[0,1,0]]=.5
        r=lp(c,A)
        print('alike, dependent in any way:',n,'cells',law,'rows',len(A),'greatest mean of x and p',r and round(r,4),'S =',r and round(4*r,4),flush=True)
