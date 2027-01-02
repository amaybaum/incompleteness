# COUNTER-WORLD "ACQUAINTED" (DX).  Real quantum theory plus one unseen note: every body has its own name and a list of the names it has met.
# One law: contact = real quantum contact (CNOT along the asked axis); if the two have met before, the body (control) is also dephased along that axis:
# with chance q a sign change Z.  q=1/2: full loss, q=1: a definite sign, one-to-one.  Exact arithmetic in Q(sqrt3).
from fractions import Fraction as F
from itertools import product, permutations
class R:                                  # a+b*sqrt3
    __slots__=("a","b")
    def __init__(s,a,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): return R(s.a+o.a,s.b+o.b)
    def __sub__(s,o): return R(s.a-o.a,s.b-o.b)
    def __mul__(s,o): return R(s.a*o.a+3*s.b*o.b,s.a*o.b+s.b*o.a)
    def zero(s): return s.a==0 and s.b==0
    def __eq__(s,o): return s.a==o.a and s.b==o.b
    def __hash__(s): return hash((s.a,s.b))
    def __repr__(s): return f"{s.a}" if s.b==0 else f"{s.a}+{s.b}r3"
Z0=R(0);ONE=R(1);C30=R(0,F(1,2));S30=R(F(1,2))
CS=[(ONE,Z0)]
for _ in range(11): c,s=CS[-1]; CS.append((c*C30-s*S30,s*C30+c*S30))   # cos,sin of k*30 deg = half-angle of k*60 deg
def turn(v,i,k):                          # turn body i by k*60 deg
    c,s=CS[k%12]; out={}
    for b,x in v.items():
        b0=b&~(1<<i); b1=b|(1<<i)
        for t,y in (((b0,c),(b1,s)) if b==b0 else ((b0,Z0-s),(b1,c))):
            out[t]=out.get(t,Z0)+x*y
    return {b:x for b,x in out.items() if not x.zero()}
def run(plan,ends,q,n):                   # plan: ("T",i,k) | ("C",body,device,axis k).  ends: {i:(axis k, answer)}.  all bodies start yes along 0.  returns the chance
    br=[(F(1),{0:ONE})]; met=set()
    for p in plan:
        if p[0]=="T": br=[(w,turn(v,p[1],p[2])) for w,v in br]; continue
        _,i,j,k=p; new=[]
        for w,v in br:
            v=turn(v,i,-k); v={b^((b>>i&1)<<j):x for b,x in v.items()}
            outs=[(w,v)]
            if frozenset((i,j)) in met:
                outs=[(w*(1-q),v),(w*q,{b:(Z0-x if b>>i&1 else x) for b,x in v.items()})]
            new+=[(a,turn(u,i,k)) for a,u in outs if a]
        met.add(frozenset((i,j))); br=new
    t=Z0
    for w,v in br:
        for i,(k,_) in ends.items(): v=turn(v,i,-k)
        for b,x in v.items():
            if all((b>>i&1)==ans for i,(_,ans) in ends.items()): t=t+x*x*R(w)
    return t
def E(plan,qa,qb,q,n): return sum((-1)**(x+y)*run(plan,{qa[0]:(qa[1],x),qb[0]:(qb[1],y)},q,n).a for x in(0,1) for y in(0,1))
if __name__=="__main__":
    for q in (F(0),F(1,2),F(1)):
        # body 0 yes along 0, device 1 (blank), contact along 60; device read Z, or used on fresh body 2 along 60 that is then asked along 0
        U=[("C",0,1,1)]; H=U+[("C",2,1,1)]
        # device used AS DEVICE for a fresh body: body 2 is control, device 1 pointer; answer = body 2 along 0
        S=E(U,(0,0),(1,0),q,3)+E(U,(0,2),(1,0),q,3)+E(H,(0,0),(2,0),q,3)-E(H,(0,2),(2,0),q,3)
        rec=run(U+[("C",0,1,1)],{0:(0,0)},q,2)
        print(f"q={q}: S in the uncopied test = {S};  contact, same contact again, body asked along 0: chance of yes = {rec};  found again after a stranger: {run(U+[('C',0,2,1)],{0:(0,0)},q,3)}")
    # P3: asking the body (contact with helper 2, device read at the end) before or after the contact along the same axis: all counts equal, later meetings of body and device included
    bad=tot=0
    for q in (F(1,2),F(1)):
        for pre in ([],[("C",0,1,1)],[("C",1,0,2),("T",0,1)]):
            for k in (0,1):
                for post in ([],[("T",0,1),("C",0,1,0)],[("T",0,1),("C",1,0,2)],[("C",0,2,2)],[("C",1,2,1),("C",0,1,2)]):
                    A=pre+[("T",0,1),("C",0,2,k),("C",0,1,k)]+post; B=pre+[("T",0,1),("C",0,1,k),("C",0,2,k)]+post
                    for e in product((0,1),(0,1),(0,1)):
                        en={0:(1,e[0]),1:(2,e[1]),2:(0,e[2])}; tot+=1; bad+=run(A,en,q,3)!=run(B,en,q,3)
    print("P3, before or after: comparisons, differences:",tot,bad)
    # plans in which no pair meets twice: the note never shows
    bad=tot=low=0; pairs=[(0,1),(0,2),(1,2)]
    for ps in permutations(pairs):
        for d in product((0,1),repeat=3):
            for ks in product((0,1,2),repeat=2):
                pl=[("T",0,1)]
                for (i,j),f,k in zip(ps,d,(0,)+ks): pl.append(("C",i,j,k) if f else ("C",j,i,k))
                en={0:(0,0),1:(1,0),2:(2,0)}; tot+=1; bad+=run(pl,en,F(1),3)!=run(pl,en,F(0),3)
    print("three bodies, three contacts, no pair twice: plans, differences from quantum:",tot,bad)
