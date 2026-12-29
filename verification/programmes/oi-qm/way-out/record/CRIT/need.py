import numpy as np, math
rng=np.random.default_rng(5)
def run(q,N,law,T,fed_unknown=False):
    Q=q**N; H=q**(N-1); S0=np.arange(Q); S=S0.copy()       # state = w + q*u, all starts
    if law=='key': tab=rng.integers(0,q,(T+3,H))
    if law=='perm': tab=[rng.permutation(Q) for _ in range(T+3)]
    if law=='func': tab=[np.r_[rng.permutation(Q)[:Q-Q//50],rng.integers(0,Q,Q//50)][rng.permutation(Q)] for _ in range(T+3)]
    def stir(t,s):
        w,u=s%q,s//q
        if law=='key': return (w+tab[t][u])%q+q*u
        if law in('perm','func'): return tab[t][s]
        if law=='shift': return u%q+q*(u//q+w*q**(N-2))   # first in, first out
    def show(t,s,x,p):                                  # contact, then stir
        w=s%q; return stir(t,s-w+p), x.copy(), w         # state, fact, new p of the cell
    hid=np.zeros(Q,int); err=np.zeros(Q,int); mh=0; bad=0; wr=[]; ctl=[]
    # reader cell after start: x known (shifted to 0), p = last window digit
    z=np.zeros(Q,int); S,_,p=show(T,S,z,z)               # x0=0, p shifted/read once: starts with p=w
    p_prev=None
    # forecast of p BEFORE it is ever shown, from history hid
    for t in range(T):
        cnt=np.zeros((hid.max()+1,q),int); np.add.at(cnt,(hid,p),1); fc=cnt.argmax(1)[hid]
        ok=fc==p; err+=~ok; wr.append(1-ok.mean())
        # attack branch at this tick: reader cell c=(0,p); record (xr,pr) random
        xr,pr=rng.integers(0,q,(2,Q)); a,b=xr.copy(),(pr-p)%q       # gate: x_c+=x_r, p_r-=p_c
        s1,f1,_=show(t,S,xr,p)                                       # show c
        s2,f2,_=show(t+1,s1,b,(-a)%q)                                # turn record, show it
        right=(f1==xr)&((f2+fc)%q==pr); bad+=(right!=ok).sum()
        # old 3-tick control attack at this tick
        s,f1,_=show(t,S,xr,pr); s,_,ph=show(t+1,s,z,z); ctl.append((ph==pr).mean())
        # go on reading: turn c -> x=p, p=0 (its x was shifted to 0)
        feed=rng.integers(0,q,Q) if fed_unknown else z
        S,f,pn=show(t,S,p,feed)
        hid=np.unique(hid*q+f,return_inverse=True)[1]; mh=max(mh,hid.max()+1); p=pn
    k=T//4
    print(f"{law:6}{' FED UNKNOWN' if fed_unknown else ''} q={q} N={N}: histories max {mh} (q^N={Q}); errors per start: mean {err.mean():.2f} max {err.max()} (N ln q={N*math.log(q):.2f}, N log2 q={N*math.log2(q):.2f}); wrong share last quarter {np.mean(wr[-k:]):.3f}; attack!=forecast {bad}; old attack right, last quarter {np.mean(ctl[-k:]):.3f}")
for q,N in((2,10),(3,6)):
    for law in('key','perm','func','shift'): run(q,N,law,80)
    run(q,N,'shift',80,True)
