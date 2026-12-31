# The room law.  Tests p in F2^{2n} (low n bits = X part, high n bits = Z part).
# Room value (L,a): L = context (maximal set of tests that do not disturb each other), a in F2^{2n} = values.
# Answer to p:  v(p) = [a,p] + f_L(p).   b(p,q) = sign rule for commuting p,q.
import itertools, functools
def make(n, rule='quantum'):
    N=4**n; m=(1<<n)-1
    pc=[bin(i).count('1') for i in range(N)]
    om=[[ (pc[(p&m)&(q>>n)]+pc[(p>>n)&(q&m)])&1 for q in range(N)] for p in range(N)]
    # hermitian Pauli T_p = i^{x.z} X^x Z^z ; T_p T_q = i^{e} T_{p+q}
    def phase(p,q):
        r=p^q
        e=pc[(p&m)&(p>>n)]+pc[(q&m)&(q>>n)]+2*pc[(p>>n)&(q&m)]-pc[(r&m)&(r>>n)]
        return e%4
    def bq(p,q):
        e=phase(p,q); assert e%2==0; return e//2
    b = bq if rule=='quantum' else (lambda p,q:0) if rule=='toy' else rule
    # contexts
    ctx=set()
    def ext(S,gens):
        if len(gens)==n: ctx.add(tuple(sorted(S))); return
        for r in range(1,N):
            if r not in S and all(om[r][x]==0 for x in gens): ext(S|{s^r for s in S},gens+[r])
    ext(frozenset({0}),[])
    ctx=sorted(ctx); ci={frozenset(L):i for i,L in enumerate(ctx)}
    def gens(L):
        g=[];S={0}
        for r in L:
            if r not in S: g.append(r); S|={s^r for s in S}
        return g
    # f_L: zero on generators, extended by the sign rule on L, and to all p by f(l+c)=f(l)+b if [c]=.. (0 on fixed coset leaders where they do not commute)
    f=[]
    for L in ctx:
        F=[0]*N; done={0}
        for g in gens(L):
            for s in list(done): F[s^g]=F[s]^F[g]^b(s,g); done.add(s^g)
        # outside L: p lies in (common commuting part M=L∩p^⊥) ; leader of p+M has F=0
        for p in range(N):
            if p in done: continue
            M=[l for l in L if om[l][p]==0]
            lead=min(p^l for l in M)
            for l in M: F[lead^l]=F[l]^b(lead,l); done.add(lead^l)
        f.append(F)
    def solve(cond):   # smallest g with [g,q]=c for (q,c) in cond
        for g in range(N):
            if all(om[g][q]==c for q,c in cond): return g
        raise ValueError
    to=[[None]*N for _ in ctx]; sh=[[0]*N for _ in ctx]
    for i,L in enumerate(ctx):
        for p in range(1,N):
            if p in L: to[i][p]=i; continue
            M=[l for l in L if om[l][p]==0]
            S={s^t for s in M for t in (0,p)}
            j=ci[frozenset(S)]; to[i][p]=j
            sh[i][p]=solve([(q,f[i][q]^f[j][q]) for q in gens(L)+[p]])
    class W: pass
    w=W(); w.__dict__.update(n=n,N=N,om=om,b=b,phase=phase,ctx=ctx,ci=ci,f=f,to=to,sh=sh,gens=gens)
    w.val=lambda i,a,p: om[a][p]^f[i][p]
    w.test=lambda i,a,p,h: (to[i][p], a^sh[i][p]^(p if h else 0))
    return w
if __name__=='__main__':
    import time
    for n in (1,2,3):
        t=time.time(); w=make(n); print(n,len(w.ctx),len(w.ctx)*w.N, round(time.time()-t,1))
        # exact one-step theorem: from state s=(L,signs on L): uniform a over coset; h fair
        bad=0
        for i,L in enumerate(w.ctx):
            G=w.gens(L)
            for sg in range(2**n):
                A=[a for a in range(w.N) if all(w.val(i,a,g)==(sg>>k&1) for k,g in enumerate(G))]
                assert len(A)==2**n
                S={l:w.val(i,A[0],l) for l in L}
                assert all(w.val(i,a,l)==S[l] for a in A for l in L)
                assert all((S[x]^S[y]^S[x^y])==w.b(x,y) for x in L for y in L)
                for p in range(1,w.N):
                    out={0:[],1:[]}
                    for a in A:
                        for h in (0,1): out[w.val(i,a,p)].append(w.test(i,a,p,h))
                    if p in S: ok=len(out[1^S[p]])==0
                    else: ok=len(out[0])==len(out[1])==2**n
                    for r in (0,1):
                        if not out[r]: continue
                        j=w.to[i][p]
                        want={**{l:s for l,s in S.items() if w.om[l][p]==0}}
                        want[p]=r
                        B=[a for a in range(w.N) if all(w.val(j,a,q)==c for q,c in want.items())] if n<3 else None
                        c={}
                        for x in out[r]: c[x]=c.get(x,0)+1
                        ok&=len(c)==2**n and len(set(c.values()))==1 and all(x[0]==j and all(w.val(j,x[1],q)==s for q,s in want.items()) for x in c)
                    bad+=not ok
        print('  one-step failures',bad, round(time.time()-t,1))
