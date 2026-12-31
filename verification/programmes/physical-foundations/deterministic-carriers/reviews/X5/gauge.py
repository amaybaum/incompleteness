"""Square as Z2 gauge field on K33: 9 questions = edges (r,c), 6 lines = vertices 0-2 rows, 3-5 cols.
hidden state = 9 values v; charge set C = violated lines (odd size). Rule v -> v+E(C,q). Is there a rule with no extra memory?"""
import itertools, sys
from pysat.solvers import Cadical153
V=range(6); Q=[(r,c) for r in range(3) for c in range(3)]
Cs=[C for C in range(64) if bin(C).count("1")%2==1]
def on(q,L): return q[0]==L or q[1]+3==L
def bd(E):
    b=0
    for q in E: b^=(1<<q[0])|(1<<(q[1]+3))
    return b
def run(maxE,Cset):
    n=itertools.count(1); F={(C,L):next(n) for C in Cset for L in V}
    S=Cadical153()
    for C in Cset:
        for L in V:
            if C>>L&1: S.add_clause([-F[C,L]])
    S.add_clause([F[C,L] for C in Cset for L in V])
    T={}
    for C in Cset:
        for q in Q:
            opts=[]
            others=[p for p in Q if p!=q]
            for k in range(maxE+1):
                for E in itertools.combinations(others,k):
                    C2=C^bd(E)
                    if C2 not in Cset: continue
                    t=next(n); opts.append(t); T[t]=(C,q,E,C2)
                    for L in V:
                        if on(q,L):
                            if any(on(e,L) for e in E): S.add_clause([-t,-F[C,L]])
                            else: S.add_clause([-t,-F[C,L],F[C2,L]])
                        else:
                            m=q[1]+3 if L<3 else q[0]
                            q2=(L,q[1]) if L<3 else (q[0],L-3)
                            if q2 in E: S.add_clause([-t,-F[C,L]])
                            else: S.add_clause([-t,-F[C,L],F[C2,m]])
            S.add_clause(opts)
    ok=S.solve()
    if not ok: return None
    mo={x for x in S.get_model() if x>0}
    return {k for k,v in F.items() if v in mo},[T[t] for t in T if t in mo]
if __name__=="__main__":
  for name,Cset in (("one charge",[C for C in Cs if bin(C).count("1")==1]),("one or five",[C for C in Cs if bin(C).count("1")!=3]),("all odd",Cs)):
    for mE in (1,2,3,5,8):
        r=run(mE,Cset); print(name,mE,None if r is None else sorted(r[0]))
        if r: break
