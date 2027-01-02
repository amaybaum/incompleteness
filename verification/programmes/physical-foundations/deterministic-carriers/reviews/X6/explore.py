"""Search: one carrier (x,p) and two probes (u,v), v fair and unknown, u known; one contact gate of the same kind between any two of them
(spent probes may be used again), plus the turn u<->v of each if wanted. Records = u of both probes at the end. Is there a gate for which
every plan leaves the parity x+p hidden and the two-question score is above 3/4 but not above 0.854?"""
import itertools, random, sys, collections, numpy as np
rng=random.Random(int(sys.argv[1]) if len(sys.argv)>1 else 0); N=int(sys.argv[2]) if len(sys.argv)>2 else 400
S=np.arange(64)               # bits 0,1 = x,p ; 2,3=u1,v1 ; 4,5=u2,v2
def bit(s,i): return s>>i&1
gates=[('c',a,b) for a in range(4) for b in range(4) if a!=b]+[('t',a,b,c) for c in range(4) for a,b in itertools.combinations([i for i in range(4) if i!=c],2)]
def perm(word,i,j):
    m=[2*i,2*i+1,2*j,2*j+1]; s=S.copy()
    for g in word:
        if g[0]=='c': s=s^(bit(s,m[g[1]])<<m[g[2]])
        else: s=s^((bit(s,m[g[1]])&bit(s,m[g[2]]))<<m[g[3]])
    return s
def turn(i):
    a,b=bit(S,2*i),bit(S,2*i+1); return S&~(3<<2*i)|(b<<2*i)|(a<<2*i+1)
q=S&3; kn=bit(S,2)|bit(S,4)<<1   # known u's at the start
def score(g):
    rec=bit(g,2)|bit(g,4)<<1; T=np.zeros((4,4,4),int); np.add.at(T,(kn,q,rec),1)   # /4
    leak=(T[:,0]+T[:,3]!=T[:,1]+T[:,2]).any()
    Px=np.maximum(T[:,0]+T[:,2],T[:,1]+T[:,3]).sum(1).max()/16; Pp=np.maximum(T[:,0]+T[:,1],T[:,2]+T[:,3]).sum(1).max()/16
    return leak,Px,Pp
def test(gens,steps=1500):
    g=S.copy(); bx=bp=.5
    for _ in range(steps):
        g=gens[rng.randrange(len(gens))][g]; l,a,b=score(g); bx=max(bx,a); bp=max(bp,b)
        if l: return 'leak',bx,bp
        if bx+bp>1.7072: return 'above',bx,bp
    return 'ok',bx,bp
if __name__=="__main__":
    H=collections.Counter(); keep=[]
    for n in range(N):
        L=rng.choice((1,2,3,4,5)); w=[rng.choice(gates) for _ in range(L)]
        if not any(g[0]=='t' for g in w): w[rng.randrange(L)]=rng.choice(gates[12:])
        for t in (0,1):
            gens=[perm(w,i,j) for i in range(3) for j in range(3) if i!=j]+([turn(i) for i in range(3)] if t else [])
            r=test(gens); H[t,r[0],r[1]+r[2]]+=1
            if r[0]=='ok' and r[1]+r[2]>1.0: keep.append((t,w,r))
    for k in sorted(H,key=str): print(k,H[k])
    for k in keep[:15]: print(k)
    print("in the window:",sum(1.5<k[2][1]+k[2][2]<=1.7072 for k in keep))
