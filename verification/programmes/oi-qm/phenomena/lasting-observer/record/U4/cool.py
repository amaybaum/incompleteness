"""One-to-one repair steps, n cells, all cells struck with the same probability p at every tick, no outside.
mode 'cold': a struck cell becomes 0.  mode 'fair': a struck cell becomes a fair random value.  Same device otherwise.
m copies of a bit; K blocks of m-1 helper cells, one block used per tick in turn (timetable = clock)."""
import numpy as np, sys
def run(m,K,p,T,runs,mode,bit,seed,marks):
    g=np.random.default_rng(seed)
    d=np.full((runs,m),bit,np.uint8); h=np.zeros((K,runs,m-1),np.uint8)
    # correction as function of helper pattern: cells of the smaller side of the pattern
    pw=1<<np.arange(m-1); fix=np.zeros((1<<(m-1),m),np.uint8)
    for s in range(1<<(m-1)):
        x=[0]
        for i in range(m-1):x.append(x[-1]^(s>>i&1))
        if 2*sum(x)>m:x=[1-v for v in x]
        fix[s]=x
    def strike(a,q):
        k=g.random(a.shape)<q
        v=g.integers(0,2,a.shape,dtype=np.uint8) if mode=='fair' else 0
        return np.where(k,v,a).astype(np.uint8)
    out=[]
    for t in range(1,T+1):
        d=strike(d,p)
        b=t%K; hb=strike(h[b],1-(1-p)**min(t,K))  # exact law of all strikes since last use
        hb^=d[:,:-1]^d[:,1:]                     # reversible: helpers take up the pattern of differences
        d^=fix[hb@pw]                            # reversible: controlled flips
        h[b]=hb
        if t in marks: out.append(float(((2*d.sum(1)>m)==bool(bit)).mean()))
    return out
if __name__=='__main__':
    m,K,p=7,1000,0.01; n=m+K*(m-1); d1=-np.log(1-p)
    print('cells',n,'p',p,'bound (unbiased, any device, 2/3 right): ticks',round(float(np.log(12.25*n)/d1)))
    marks=[300,1000,3000,10000,30000,60000]
    for mode in('cold','fair'):
        for bit in(0,1):print(mode,'bit',bit,'right at',marks,run(m,K,p,marks[-1],400,mode,bit,5+bit,marks),flush=True)
