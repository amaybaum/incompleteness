# small exact numbers of the report
from fractions import Fraction as F
from itertools import product
# 1. budget: mixture 1/16 of D2's law `loud` + 15/16 "both always 0".  Share of ACTUAL runs (fair settings) in which the far act altered the partner's answer
p=F(1,16); S=p*4+(1-p)*2; altered=p*F(sum(a&b for a,b in product((0,1),repeat=2)),4)
print("S =",S,"; altered answers, share of runs with fair settings =",altered,"; sum over the four pairs of settings =",4*altered)
# 2. crowd, content read at the time of the question: device holds a_i (one digit), answers (-1)^(a_i b), body always +1
E=lambda a,b:(-1)**(a*b); print("one digit, written after parting: S =",E(0,0)+E(1,0)+E(0,1)-E(1,1))
# 3. lossy contact: every contact dephases its body by v=1-2q.  S and the N-fold contact of one pair; exact
import note
from note import R
def run(plan,ends,q):                      # same program, the loss at EVERY contact
    br={0:None}; br=[(F(1),{0:note.ONE})]
    for _,i,j,k in plan:
        new=[]
        for w,v in br:
            v=note.turn(v,i,-k); v={b^((b>>i&1)<<j):x for b,x in v.items()}
            for a,u in ((w*(1-q),v),(w*q,{b:(note.Z0-x if b>>i&1 else x) for b,x in v.items()})): new.append((a,note.turn(u,i,k)))
        br=new
    t=note.Z0
    for w,v in br:
        for i,(k,_) in ends.items(): v=note.turn(v,i,-k)
        for b,x in v.items():
            if all((b>>i&1)==an for i,(_,an) in ends.items()): t=t+x*x*R(w)
    return t.a
def E(pl,A,B,q): return sum((-1)**(x+y)*run(pl,{A[0]:(A[1],x),B[0]:(B[1],y)},q) for x in(0,1) for y in(0,1))
U=[("C",0,1,1)];H=U+[("C",2,1,1)]
for v in (F(1),F(9,10)):
    q=(1-v)/2; S=E(U,(0,0),(1,0),q)+E(U,(0,2),(1,0),q)+E(H,(0,0),(2,0),q)-E(H,(0,2),(2,0),q)
    print(f"loss v={v}: S={S}, 1+9v^2/8={1+F(9,8)*v*v}; same pair N=2,4,6 contacts, yes along 0:",[str(run(U*N,{0:(0,0)},q)) for N in (2,4,6)],"5/8+3/8 v^N:",[str(F(5,8)+F(3,8)*v**N) for N in (2,4,6)])
v=(1-8*.01/9)**.5; print("S short of 17/8 by 0.01: v=%.4f; after 100 contacts of one pair yes %.3f (quantum 1), after 1000 %.3f"%(v,5/8+3/8*v**100,5/8+3/8*v**1000))
