from dev import *
zr=np.arange(-300,301); m=abs(zr)<=100
ra,rb=[(clock(t)*(abs(zr)==72)+pulse(zr,t,0)).astype(np.int8) for t in(-1,0)]; ref={}
for t in range(1,T+1):
    ra,rb=step(ra,rb); ref[(ra[m].tobytes(),rb[m].tobytes())]=t
cases=[(310,310),(514,310),(310,514),(514,514)]
def run(Rl,H,Z0,snap):
    """Rl: list (len 4 cases x variants) of (right lags list, left lags list)"""
    z=np.arange(-Z0,Z0+1); mm=abs(z)<=100
    def st(t): return np.array([clock(t)*(abs(z)==72)+pulse(z,t,0)+sum(pulse(z,t,c) for c in r)+sum(pulse(-z,t,c) for c in l) for r,l in Rl]).astype(np.int8)
    a,b=st(-1),st(0); out={}
    for t in range(1,H+1):
        a,b=step(a,b)
        if t%400==0 and t>3*Z0-900: 
            f=abs(z)>Z0-150; f&= (3*(Z0-150)<t)  # incoming all in by then
            a[:,f]=0;b[:,f]=0
        if t in snap: out[t]=[(a[i,mm].tobytes(),b[i,mm].tobytes()) for i in range(len(Rl))]
    return out
if __name__=="__main__":
    import time;t0=time.time()
    D1=list(range(1900,2110,2))
    r=run([([A,d],[B]) for d in D1 for A,B in cases],4400,1400,(4400,))[4400]
    good=[]
    for i,d in enumerate(D1):
        k=r[4*i:4*i+4]; n=len(set(k)); 
        if n<=2 and k[0]==k[1]: good.append((d,n,[ref.get(x) for x in k]))
    print(good,time.time()-t0,flush=True)
    G=[g[0] for g in good]
    D2=list(range(4300,4324,2))
    for d in G:
        r=run([([A,d,e],[B]) for e in D2 for A,B in cases],8000,1700,(8000,))[8000]
        for i,e in enumerate(D2):
            k=[ref.get(x) for x in r[4*i:4*i+4]]
            if None not in k and len(set(k))==1: print('D1',d,'D2',e,'offset',(8000-k[0])%T,flush=True)
    print(time.time()-t0)
