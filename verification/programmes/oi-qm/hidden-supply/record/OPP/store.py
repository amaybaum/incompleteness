from itertools import product
from math import log
from collections import defaultdict
import random
q=3;R=random.Random(5)
def hs(nxt,out,n,T): # exact: all starts of the store equally likely; h_t in digits
    cl={(): list(range(n))};H=[]
    cl=[[(s,s) for s in range(n)]]
    for t in range(T):
        h=0;new=[]
        for c in cl:
            g=defaultdict(list)
            for s0,s in c: g[out[s]].append((s0,nxt[s]))
            for v in g.values(): h+=len(v)/n*log(len(c)/len(v),q);new.append(v)
        H.append(h);cl=new
    return H
def digs(s,N): return [s//q**i%q for i in range(N)]
print("store: N hidden digits, exact over all starts; T* = readings until some token is known to half a digit / fully; bound 2N / -")
for N in range(1,8):
    n=q**N;T=3*N+3;w=[0,0,0,0];mx=0;viol=0
    for trial in range(200 if N<6 else 25):
        kind=trial%3
        if kind==0: p=list(range(n));R.shuffle(p);nxt=p;out=[s%q for s in range(n)]            # any mixing
        elif kind==1:                                                                             # shift register, linear, last coefficient not 0
            a=[R.randrange(q) for _ in range(N)];a[0]=R.randrange(1,q)
            nxt=[s//q+q**(N-1)*(sum(x*y for x,y in zip(a,digs(s,N)))%q) for s in range(n)];out=[s%q for s in range(n)]
        else:                                                                                      # shift register with a nonlinear part (still one-to-one)
            f=[R.randrange(q) for _ in range(q**(N-1))]
            nxt=[s//q+q**(N-1)*((s%q+f[s//q])%q) for s in range(n)];out=[s%q for s in range(n)]
        H=hs(nxt,out,n,T);viol+=sum(H)>N+1e-9
        half=next((t for t,h in enumerate(H) if h<=.5+1e-12),99);full=next((t for t,h in enumerate(H) if h<1e-9),99)
        w[0]=max(w[0],half);w[1]=max(w[1],full if full<99 else 0);mx=max(mx,sum(H));w[2]+=full==99
        viol+=any(min(H[:t])>N/t+1e-9 for t in range(1,T+1))
    print(" N",N,"latest half-digit leak after",w[0],"readings (bound",2*N,") | latest full:",w[1],"| not fully known within",T,":",w[2],"| largest sum h %.3f"%mx,"| violations",viol)
