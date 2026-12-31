"""a) region of 2x2x2 cells, neighbours fair and independent at every tick: exact law, knowledge J(t) (bits).  One parity half only (4+4 slots) and all 16 slots agree.
b) known block of stripes in a completely random outside, raw rule: when is the centre lost?"""
import numpy as np, raw
def exact(T=60):
    cells=[(x,y,z) for x in(0,1) for y in(0,1) for z in(0,1)]; pos={c:i for i,c in enumerate(cells)}
    nb=[[pos[(c[0]^1,c[1],c[2])],pos[(c[0],c[1]^1,c[2])],pos[(c[0],c[1],c[2]^1)]] for c in cells]
    w=[1/8,3/8,3/8,1/8]; P=[sum(w[s] for s in range(4) if 2<=i+s<=4) for i in range(4)]    # chance to fire with i inner ones
    f=np.zeros((256,256)); f[0b01101001,0b11001010]=1.; J=[]
    fp=np.array([[P[sum(v>>j&1 for j in nb[i])] for i in range(8)] for v in range(256)])
    for t in range(T):
        h=f[f>0]; J.append(16+(h*np.log2(h)).sum())
        g=f.copy()                                   # g[u,v]: flip bit i of u with probability fp[v,i]
        for i in range(8):
            idx=np.arange(256)^(1<<i); g=g*(1-fp[:,i])[None,:]+g[idx]*fp[:,i][None,:]
        f=g.T                                         # new (older,newer)=(v,w)
    return J
def block(h,T,seed,B=24):
    rng=np.random.default_rng(seed); n=2*T+2*h+4 if 2*T+2*h+4<72 else 72; sh=(n,n,n); c=n//2; bad=np.zeros(T+1)
    for b in range(B):
        o=rng.integers(0,2,sh); nn=rng.integers(0,2,sh); s=(slice(c-h,c+h+1),)*3; o[s]=raw.bg(0,sh)[s]; nn[s]=raw.bg(1,sh)[s]
        for t in range(1,T+1):
            if t>1:o,nn=nn,raw.step(o,nn)
            q=slice(c-1,c+2); bad[t]+=(nn[q,q,q]!=raw.bg(t,sh)[q,q,q]).mean()
    return bad/B
if __name__=="__main__":
    J=exact(400); print("a) J in bits at t=0,2,4,..:",[round(J[t],4) for t in(0,1,2,3,4,6,8,12,16,24,32,48)],"factor per tick late",round((J[60]/J[40])**(1/20),4), "J(400)",J[399])
    for h in(3,6,9,12):
        b=block(h,26,h,6); print("b) half-size",h,"first tick with centre > 5 % wrong",int(np.argmax(b>0.05)), "at 25 %", int(np.argmax(b>.25)),flush=True)
