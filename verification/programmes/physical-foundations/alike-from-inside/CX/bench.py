"""Witnesses for the premises of `Chain.bench_odd` (and `Weak`).  Every act is a matrix on preparations, N a row of numbers; all entries are dyadic, so equalities are exact.
Every premise but `face1` and `pos` is linear, so testing it on a basis proves it for all preparations. `pos`, `face1`: nonnegative mixtures (contents) or positive matrices (quantum);
there 'helper never shows !c' means: helper settled, v = |c><c| x rest, and it is enough to test these."""
import os; os.environ['OPENBLAS_NUM_THREADS']='1'
import numpy as np, itertools as I
AX=(0,1,2); SG=(1,-1); eq=lambda a,b:abs(a-b).max()==0
fl=lambda A:A==1; back={0:1,1:0,2:2}
def test(W,name):
    N,S,H,HX,K,T,Q,fr,settled,n=W; B=range(1,n+1); r={}; nq=lambda M:N @ M
    def ok(k,c): r[k]=r.get(k,True) and bool(c)
    for b in B:
        for A in AX:
            ok('tot',eq(nq(S[b,A,0]+S[b,A,1]),N))
            for c in (0,1):
                ok('P1',eq(S[b,A,c] @ fr,fr @ S[b,A,c])); ok('xt',eq(HX[c] @ T[b,A],T[b,A] @ HX[c])); ok('xk',eq(HX[c] @ K[b,A],K[b,A] @ HX[c]))
                ok('nothing/half',eq(K[b,A] @ HX[c],(T[b,A] @ HX[c] if c else HX[c])))
                for d in (0,1):
                    ok('P1',eq(S[b,A,c] @ H[d],H[d] @ S[b,A,c])); ok('P1',eq(S[b,A,c] @ HX[d],HX[d] @ S[b,A,c]))
                    ok('face1',eq(nq(S[b,A,c] @ H[d] @ K[b,A]) @ settled[0],(nq(S[b,A,c]) if d==c else 0*N) @ settled[0])); ok('face1',eq(nq(S[b,A,c] @ H[d] @ K[b,A]) @ settled[1],(nq(S[b,A,c]) if d==1-c else 0*N) @ settled[1]))
                for C in AX:
                    if C!=A:
                        ok('turned',eq(nq(S[b,C,c] @ T[b,A]),nq(S[b,C,1-c])))
                        for e in (0,1): ok('face2',eq(nq(S[b,C,c] @ K[b,A] @ HX[e]),nq(S[b,C,c^e] @ HX[e])))
            for b2 in B:
                if b2!=b:
                    for A2,c,d in I.product(AX,(0,1),(0,1)): ok('P1',eq(S[b,A,c] @ S[b2,A2,d],S[b2,A2,d] @ S[b,A,c]))
                    for A2,c in I.product(AX,(0,1)): ok('P1',eq(S[b,A,c] @ K[b2,A2],K[b2,A2] @ S[b,A,c]) and eq(S[b,A,c] @ T[b2,A2],T[b2,A2] @ S[b,A,c]))
            for c in (0,1):
                ok('quarter',eq(nq(S[1,A,c] @ Q),nq(S[1,back[A],c^fl(A)])))
                for b2 in B:
                    if b2!=1: ok('P1',eq(S[b2,A,c] @ Q,Q @ S[b2,A,c]))
    ok('tot',eq(nq(H[0]+H[1]),N) and eq(nq(HX[0]+HX[1]),N)); ok('fresh',eq(nq(fr),N) and eq(nq(H[1] @ fr),0*N))
    print(f'{name}:',r)
def G(W,p,A,c): N,S,H,HX,K,T,Q,fr,_,n=W; return H[c] @ K[p[1],A] @ K[p[0],A] @ fr
def products(W,cols=None):
    out={}
    for p in I.combinations(range(1,W[-1]+1),2):
        g={(A,c):G(W,p,A,c) for A in AX for c in (0,1)}; s=set()
        for x,y,z in I.product((0,1),repeat=3):
            v=W[0] @ g[2,z] @ g[1,y] @ g[0,x]; v=v if cols is None else v[:,cols]
            if abs(v).max()>0: s.add((-1)**(x+y+z))
        out[p]=s
    return out
# quantum theory: helper = system 0, three bodies; a preparation is a 16x16 matrix written as 256 numbers, act v -> M v M^*
P=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]).astype(complex)]; E=np.eye(2)
def at(o): 
    r=np.eye(1)
    for i in range(4): r=np.kron(r,o.get(i,E))
    return r
up=lambda M:np.kron(M,M.conj()).astype(np.complex64); pr=lambda A,c:(E+SG[c]*P[A])/2
S={(b,A,c):up(at({b:pr(A,c)})) for b in (1,2,3) for A in AX for c in (0,1)}; H={c:up(at({0:pr(2,c)})) for c in (0,1)}; HX={c:up(at({0:pr(0,c)})) for c in (0,1)}
K={(b,A):up(at({0:pr(0,0)})+at({0:pr(0,1),b:P[A]})) for b in (1,2,3) for A in AX}; T={(b,A):up(at({b:P[A]})) for b in (1,2,3) for A in AX}
k0,k1=np.array([[1,0],[0,0]]),np.array([[0,1],[0,0]]); fr=sum(up(at({0:k})) for k in (k0,k1)); N=np.eye(16,dtype=np.complex64).reshape(1,-1)
sets={c:H[c] for c in (0,1)}
Q=up(at({1:np.diag([1,-1j])}))
W=(N,S,H,HX,K,T,Q,fr,sets,3); test(W,'quantum theory, 3 bodies and helper'); print('   products per pair, all preparations:',products(W))
v=np.zeros(16,complex); v[:8]=1/8**.5; s=np.outer(v,v).reshape(-1,1); print('   start: size',(N @ s).real.round(12).item(),', X = - on any body:',[abs(N @ S[b,0,1] @ s).max().round(12) for b in (1,2,3)])
# two heaps: contents three signs for helper and two bodies (laws speak of at most two bodies at a time)
C=list(I.product(SG,repeat=3)); half=lambda c,a:tuple(x if i==a else -x for i,x in enumerate(c)); ALL=list(I.product(C,repeat=3)); ix={c:i for i,c in enumerate(ALL)}
def m(f):
    M=np.zeros((512,512),np.float32)
    for j,c in enumerate(ALL):
        for p,d in f(list(c)): M[ix[tuple(d)],j]+=p
    return M
def rep(c,b,x): d=list(c); d[b]=x; return d
ask=lambda b,A,a:m(lambda c:[] if c[b][A]!=SG[a] else [(.5,c),(.5,rep(c,b,half(c[b],A)))])
def con(b,A):
    def f(c): h,k=c[0],c[b]; return [(1,rep(rep(c,0,half(h,0) if k[A]<0 else h),b,half(k,A) if h[0]<0 else k))]
    return m(f)
S={(b,A,a):ask(b,A,a) for b in (1,2) for A in AX for a in (0,1)}; H={a:ask(0,2,a) for a in (0,1)}; HX={a:ask(0,0,a) for a in (0,1)}
K={(b,A):con(b,A) for b in (1,2) for A in AX}; T={(b,A):m(lambda c,b=b,A=A:[(1,rep(c,b,half(c[b],A)))]) for b in (1,2) for A in AX}
fr=m(lambda c:[(.25,rep(c,0,x)) for x in C if x[2]==1]); N=np.ones((1,512),np.float32)
sets={c:np.diag([1.*(x[0][2]==SG[c]) for x in ALL]).astype(np.float32) for c in (0,1)}
Q=m(lambda c:[(1,rep(c,1,(c[1][1],-c[1][0],c[1][2])))])
W=(N,S,H,HX,K,T,Q,fr,sets,2); test(W,'two heaps'); print('   products:',products(W))
good=[j for j,c in enumerate(ALL) if np.prod(c[1])==np.prod(c[2])==1]; bad=[j for j in range(512) if j not in good]
acts={**{('S',)+k:v for k,v in S.items()},**{('K',)+k:v for k,v in K.items()},**{('T',)+k:v for k,v in T.items()},**{('H',k):v for k,v in H.items()},**{('HX',k):v for k,v in HX.items()},'fresh':fr}
print('one heap (bodies of handedness + only): closed under every act but the quarter turn:',all(abs(M[np.ix_(bad,good)]).sum()==0 for M in acts.values()),'; under it:',abs(Q[np.ix_(bad,good)]).sum()==0,'; products:',products(W,good),'; X sure on both bodies possible:',any(ALL[j][1][0]==ALL[j][2][0]==1 for j in good))
