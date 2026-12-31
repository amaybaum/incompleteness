# Second round, attack on DA1c. Exact; standard library only.
import itertools, math, time
from collections import Counter
t0=time.time(); ok=True; B=(0,1); sg=lambda u:1-2*u
def say(t,c):
    global ok; ok&=bool(c); print(("ok   " if c else "FAIL ")+t)
# World Q: half ("L",m,x) or ("D",d); one far cell with a digit e that nobody knows, where nobody makes an exchange.
def contact(i,h,e):
    if h[0]=="L":
        m,x=h[1:]
        return (h,None,e) if i=="look" else (("D",e),m^(x&i),e^(m if i else x))
    return (h,h[1] if i=="look" else None,e)
kinds=["look",0,1]; HH=[("L",m,x) for m in B for x in B]+[("D",d) for d in B]
say("Q: every contact is one-to-one, far cell included",all(len({contact(i,h,e) for h in HH for e in B})==12 for i in kinds))
apart=lambda h,g,e:any(contact(i,h,e)[1]!=contact(i,g,e)[1] for i in kinds)
say("Q: any two contents of the half are told apart by one contact",all(apart(h,g,e) for h in HH for g in HH if h!=g for e in B))
def notes(P,h,e):
    out=[]
    for i in P: h,n,e=contact(i,h,e); out.append(n)
    return tuple(out),e
def near(x,P,es): return Counter(notes(P,("L",m,x),e)[0] for m in B for e in es)
plans=[P for k in range(6) for P in itertools.product(kinds,repeat=k)]
say(f"Q: B's notes don't show x, e unknown ({len(plans)} chains; with decisions the same, since each prefix is silent)",all(near(0,P,B)==near(1,P,B) for P in plans))
far=lambda x,m,P,es:Counter(notes(P,("L",m,x),e)[1] for e in es)
say("Q: A, who knows m and x, sees nothing of B's contacts in the far cell",all(far(x,m,P,B)==Counter({0:1,1:1}) for x in B for m in B for P in plans))
S=sum((-1)**(x*y)*sum(sg(m)*sg(contact(y,("L",m,x),0)[1]) for m in B)/2 for x in B for y in B)
say("Q: S = 4; the answer reads no cell outside the half (k = 0), so no exchange is asked for",S==4)
say("Q: once the far cell is exchanged for a known one, A sees the ask with chance 1/2",sum(notes((y,),("L",m,x),0)[1] for m in B for x in B for y in B)==4)
# World L: no link at all; b's note and its copies are turned when A's ordinary news arrives
S=sum((-1)**(x*y)*sum(sg(m)*sg(m^(x&y)) for m in B)/2 for x in B for y in B)
say("L: if B's old note may be turned when news of x arrives, S = 4 without any far link: B's record must last as well",S==4)
# cost
d=8**.5-2; ln=math.log(100); runs=lambda m:8*ln/(d/(8*m))**2
def m_all(h,k,kinds): return 2*h*k+kinds*h*k
print("     |H|, k, contact kinds: exchanges with contact cells counted, runs for one known holder; and to find him (4m comparisons, 1 % in all)")
for h,k,c in ((4,1,3),(5,2,3),(16,10,3)):
    m=m_all(h,k,c); find=4*m*8*math.log(100*4*m)/(d/(8*m))**2
    print(f"       {h:3d} {k:3d} {c}: {2*h*k:4d} -> {m:4d}; {runs(m):.1e}; {find:.1e}")
say("cost with three kinds of contact is 6.25 times the table's",abs(runs(m_all(5,2,3))/runs(20)-6.25)<1e-9)
say("an answer that takes T ticks with d inputs per tick reads up to (d+1)^T cells: 6 inputs, 5 ticks: 16807",7**5==16807)
print(f"time {time.time()-t0:.0f} s"); print("all as expected" if ok else "NOT AS EXPECTED")
