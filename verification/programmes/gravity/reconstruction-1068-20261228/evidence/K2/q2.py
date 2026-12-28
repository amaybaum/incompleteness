"""K2 on D21, part 2. q=2, rank test (all characters of a W-box, target W-box at EVERY displacement). A character of box 0 lies inside box b after t ticks <=> dependence.
Control repaired: d=1 with W=2 must return at every tick (glider y_n-p_{n-1}); in q1 one-cell windows could not see it, so q1's d=1 lines are no control.
Prediction d=2: last return < 3W for W=1..4 (and same-place return, SM's theorem in Lean: independent from W+1)."""
def step(u,v,L,d,full):
    w=(v<<1)^(v>>1)
    if d==2:w^=(v<<L)^(v>>L)
    return v,u^(w&full)
def run(W,d,T):
    L=3*W+3*T+4;o=T+W+1;full=(1<<L**d)-1;N=L**d
    cells=[(i,j) for i in range(W) for j in (range(W) if d==2 else (0,))]
    pos=lambda c:(c[0]+o)+((c[1]+o)*L if d==2 else 0)
    S=[(1<<pos(c),0) for c in cells]+[(0,1<<pos(c)) for c in cells];hits=[];same=[]
    box=sum(1<<pos(c) for c in cells)
    for t in range(1,T+1):
        S=[step(u,v,L,d,full) for u,v in S];ok=False
        for a in range(t+W):
            for b in (range(a+1) if d==2 else (0,)):
                m=full&~(box<<(a+b*L));piv={};dep=False
                for u,v in S:
                    x=(u&m)|((v&m)<<N)
                    while x:
                        h=x.bit_length()
                        if h in piv:x^=piv[h]
                        else:piv[h]=x;break
                    if not x:dep=True;break
                if dep:
                    ok=True
                    if a==b==0:same.append(t)
        if ok:hits.append(t)
    return hits,same
print("control d=1 W=2 T=10 returns at",run(2,1,10)[0])
for W,T in((1,5),(2,7),(3,9),(4,12)):
    h,s=run(W,2,T);print("d=2 W",W,"ticks 1 ..",T,"returns at",h,"same place",s,"bound",3*W-1)
