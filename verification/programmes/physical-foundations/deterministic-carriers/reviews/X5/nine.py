"""Nine two-valued cells v[r,c] (questions of the square). A line is 'charged' if its three cells disagree with the
product rule of ORDINARY digits plus the one reversed line; the number of charged lines is always odd. Sector: one charge.
Law for 'ask q':  record v[q].  cur = line next after the charged one (0>1>2>0, 3>4>5>3).
 if q lies on cur: nothing.  Else m = line through q crossing cur; flip the one cell where the charged line meets the line before m
 (the charge hops there), and add one unknown digit a to the four cells that share no line with q."""
import itertools
import numpy as np
Q=[(r,c) for r in range(3) for c in range(3)]; need=[0,0,0,0,0,1]
cells=lambda L:[3*L+c for c in range(3)] if L<3 else [3*r+L-3 for r in range(3)]
nxt=lambda L:3*(L//3)+(L+1)%3; prv=lambda L:3*(L//3)+(L-1)%3
charge=lambda v:[L for L in range(6) if (sum(v[i] for i in cells(L))+need[L])%2]
S96=[v for v in itertools.product((0,1),repeat=9) if len(charge(v))==1]
def ask(v,qi,a,hop=1):
    r,c=Q[qi]; o=v[qi]; ch,=charge(v); cur=nxt(ch)
    if qi in cells(cur): return o,v
    m=c+3 if cur<3 else r; w=list(v); t=prv(m); i,=set(cells(ch))&set(cells(t)); w[i]^=hop
    for j,(x,y) in enumerate(Q):
        if x!=r and y!=c: w[j]^=a
    return o,tuple(w)
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);I=np.eye(2,dtype=int); k=np.kron
M=[k(X,I),k(I,X),k(X,X),k(I,Z),k(Z,I),k(Z,Z),k(X,Z),k(Z,X),k(X@Z,X@Z)*-1]  # last: YY=-(XZ)(XZ), real
def check(say):
    ok=all(np.array_equal(M[a]@M[b]@M[c],(-1)**need[L]*np.eye(4,dtype=int)) for L in range(6) for a,b,c in [cells(L)])
    say("matrices obey the six lines, one reversed",ok)
    ok=len(S96)==96
    for v in S96:
        for q in range(9):
            for a in (0,1):
                o,w=ask(v,q,a); ok&=len(charge(w))==1 and w[q]==o==ask(w,q,1-a)[0] and q in cells(nxt(charge(w)[0]))
    say("96 values of nine cells close; the charge is never destroyed; repeats agree",ok)
    # exact equality: law of hidden state with uniform rest <-> quantum state (cur line, its values)
    psi=lambda v:(nxt(charge(v)[0]),)+tuple(v[i] for i in cells(nxt(charge(v)[0])))
    cl={}
    for v in S96: cl.setdefault(psi(v),[]).append(v)
    P={s:np.linalg.multi_dot([np.eye(4)+(-1)**s[1+j]*M[i] for j,i in enumerate(cells(s[0]))])/8 for s in cl}
    ok=len(cl)==24 and all(len(x)==4 for x in cl.values())
    for s,vs in cl.items():
        for q in range(9):
            for o in (0,1):
                E=(np.eye(4)+(-1)**o*M[q])/2; rho=E@P[s]@E; cnt={}
                for v in vs:
                    for a in (0,1):
                        oo,w=ask(v,q,a)
                        if oo==o: cnt[w]=cnt.get(w,0)+1
                p=sum(cnt.values())/8; ok&=abs(p-np.trace(rho))<1e-12
                if cnt:
                    ss={psi(w) for w in cnt}; ok&=len(ss)==1 and np.allclose(rho/p,P[min(ss)]) and len(cnt)==4 and len(set(cnt.values()))==1
    say("each step: chances equal the matrices exactly, and the rest is uniform again -> all sequences",ok)
    # control: without the hop some line that was asked in one stretch gets the wrong product
    wrong=0
    for v in S96:
        for L in range(6):
            for h in (0,1):
                w=v; tot=need[L]
                for i in cells(L): o,w=ask(w,i,0,h); tot+=o
                wrong+=(tot%2)*(1-h)+1000*(tot%2)*h
    say("control: without the hop the product rule fails, with it never",0<wrong<1000,f"{wrong} of 576")
    # even sector (zero charges): same cells, plain product rule on all six lines
    say("a square without the reversed line has charge-free starts = fixed answers",
        any(all(sum(v[i] for i in cells(L))%2==0 for L in range(6)) for v in itertools.product((0,1),repeat=9)))
    merge={}
    for u in S96:
        for a in (0,1): w=ask(u,0,a)[1]; merge[w]=merge.get(w,0)+1
    say("one question merges states: loss must be carried away",len(merge)<96,f"96 x 2 -> {len(merge)}, multiplicities {sorted(set(merge.values()))}")
if __name__=="__main__":
    def say(n,ok,t=""): print("ok " if ok else "BAD",n,t)
    check(say)
