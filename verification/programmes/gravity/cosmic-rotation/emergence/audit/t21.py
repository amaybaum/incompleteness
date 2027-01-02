from core import *
# Which UNIFORM time-periodic media are quiet, i.e. keep an arbitrary random 5x5x5 blob from spreading?  Uniform media: b_{t+1}=2b_t-b_{t-1}, slope k.
rng=np.random.default_rng(0);N=69;c=N//2;T=90
def test(q,b,k,tr=2):
    out=[]
    for _ in range(tr):
        A=np.full((N,)*3,(b-k)%q);B=np.full((N,)*3,b)
        sl=(slice(c-2,c+3),)*3
        for z in(A,B): z[sl]=rng.integers(0,q,(5,5,5))
        s=Sim(q,A,B,0).to(T); m=np.argwhere(s.b!=(b+k*T)%q)-c; out.append((int(abs(m).max()) if len(m) else 0,len(m)))
    return max(out)
for q in range(2,13):
    row={}
    for k in range(q):
        row[k]=[test(q,b,k)[0] for b in (range(q) if k==0 else (0,1))]
    print(q,'static b=0..q-1:',row[0],' moving slopes 1..:',[min(row[k]) for k in range(1,q)],flush=True)
