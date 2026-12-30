# Own check of the sealed argument: pictures = all states reachable by simple contacts on n two-valued cells (n=3: from blank cells),
# hidden states = (picture, m), m in 0..2^n-1. Every act is one-to-one and keeps the shown digits of untouched cells.
import numpy as np, itertools, random, sys
n=int(sys.argv[1]); N=2**n; T=int(sys.argv[2])
Z=[tuple((i>>k)&1 for k in range(n)) for i in range(N)]
h=np.array([[1,1],[1,-1]])/np.sqrt(2)
def turn(k):
    M=np.zeros((N,N))
    for i in range(N):
        for b in (0,1):
            j=(i&~(1<<k))|(b<<k); M[j,i]=h[b,(i>>k)&1]
    return M
def add(a,b): # x_b += x_a
    M=np.zeros((N,N))
    for i in range(N): M[i^(((i>>a)&1)<<b),i]=1
    return M
acts=[(('t',k),turn(k)) for k in range(n)]+[(('a',a,b),add(a,b)) for a in range(n) for b in range(n) if a!=b]
def key(v):
    i=np.argmax(np.abs(v)>1e-6); v=v*np.sign(v[i]); return tuple(np.rint(v*2**(n/2)*1000).astype(int))
v0=np.zeros(N); v0[0]=1; S={key(v0):0}; V=[v0]; move=[]
i=0
while i<len(V):
    row=[]
    for _,M in acts:
        w=M @ V[i]; k=key(w)
        if k not in S: S[k]=len(V); V.append(w)
        row.append(S[k])
    move.append(row); i+=1
cnt=[np.rint(v*v*N).astype(int) for v in V]
assert all((c.sum()==N) and np.allclose(c,v*v*N,atol=1e-6) for c,v in zip(cnt,V))
read=[[z for z in range(N) for _ in range(c[z])] for c in cnt]     # shown digits of (picture, m)
def kept(act,z): # what untouched cells show; an addition also fixes the new digits
    return z&~(1<<act[1]) if act[0]=='t' else None
perm=[]; far=0; tot=0
for s in range(len(V)):
    row=[]
    for (a,M),t in zip(acts,move[s]):
        pi=[None]*N; free=list(range(N))
        for m in range(N):
            z=read[s][m]
            for q in free:
                y=read[t][q]
                ok = (z&~(1<<a[1]))==(y&~(1<<a[1])) if a[0]=='t' else y==z^(((z>>a[1])&1)<<a[2])
                if ok: pi[m]=q; free.remove(q); break
            assert pi[m] is not None
        assert sorted(pi)==list(range(N)); row.append(pi)
    perm.append(row)
print('pictures',len(V),'hidden digits besides picture',n,'every act one-to-one on',len(V)*N,'states and keeps untouched digits')
# long random run: distribution over m stays even, so shown digits have exactly the quantum chances
rng=random.Random(1); s=0; ms=list(range(N)); v=v0.copy(); worst=0
for t in range(T):
    g=rng.randrange(len(acts)); ms=[perm[s][g][m] for m in ms]; s=move[s][g]; v=acts[g][1] @ v
    c=np.bincount([read[s][m] for m in ms],minlength=N); worst=max(worst,np.abs(c/N-v*v).max())
print('acts',T,'largest error of a chance',worst)
# control: one fresh digit per turn out of a stock of 24, reused in a ring, last round's kind of rule without return: turn on a blank cell, twice
