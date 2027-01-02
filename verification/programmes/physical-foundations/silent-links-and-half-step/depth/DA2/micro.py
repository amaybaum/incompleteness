"""The full law with fine digits. Every carrier: link (partner, relation), last record, endless string of digits 0..3.
One contact (i left, j right): D = sum of the two upper digits; result v = D if the two are not linked with each other,
else v = table(relation, D); both records become v; links are rewired, far partners at once; strings move up.
Digits are read lazily, so every start is counted exactly. rule = which carrier's string moves up:
both (the law), left (left keeps its digit), keep (nobody's moves), blank (both; the old record is laid on top)."""
from law import *
from collections import defaultdict
EV=(F(1,4),)*4
def meet(st,i,j,x,rule,bias):
    c,u,rec,w=st; out=defaultdict(F)
    A=[(u[i][0],F(1))] if u.get(i) else [(d,bias[d]) for d in range(4)]
    B=[(u[j][0],F(1))] if u.get(j) else [(d,bias[d]) for d in range(4)]
    own=c.p[i]==j
    for a,pa in A:
        for b,pb in B:
            if pa*pb==0: continue
            D=(a+b)%4; v=table(x,c.g[i],D) if own else D
            ui=u.get(i,())[1:] if rule in('both','blank') else (a,)+u.get(i,())[1:]
            uj=(b,)+u.get(j,())[1:] if rule=='keep' else u.get(j,())[1:]
            if rule=='blank': ui=(rec.get(i,0),)+ui; uj=(rec.get(j,0),)+uj
            out[v,ui,uj]+=pa*pb
    r=[]
    for (v,ui,uj),p in out.items():
        d=c.copy(); d.put(i,j,v); r.append((v,(d,{**u,i:ui,j:uj},{**rec,i:v,j:v},w*p)))
    return r
def play(links,plan,x=3,rule='both',bias=EV,up={}):
    """plan(notes) -> (i,j) or None. notes = ((contact, result), ...). Returns chances of the notes."""
    st=[((),(Coarse(links),dict(up),{},F(1)))];done=defaultdict(F)
    while st:
        n,w=st.pop();e=plan(n)
        if e is None: done[n]+=w[3];continue
        for v,t in meet(w,*e,x,rule,bias): st.append((n+((e,v),),t))
    return done
def fixed(*seq): return lambda n: seq[len(n)] if len(n)<len(seq) else None
def seen(done,sel):
    D=defaultdict(F)
    for n,w in done.items(): D[tuple(e for e in n if e[0] in sel)]+=w
    return D
def tv(P,Q_): return sum(abs(P.get(k,0)-Q_.get(k,0)) for k in set(P)|set(Q_))/2
