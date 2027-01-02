import numpy as np
rng=np.random.default_rng(77)
def step(a,b): # a prev, b cur
    return (np.roll(b,1,1)^np.roll(b,-1,1)^np.roll(b,1,2)^np.roll(b,-1,2)^a)
def run(L,N,Ts,shift=False):
    a=rng.integers(0,2,(N,L,L),dtype=np.uint8); b=rng.integers(0,2,(N,L,L),dtype=np.uint8)
    ph=np.exp(-2j*np.pi*np.outer(np.arange(1,5),np.arange(L))/L)
    def modes(x):
        s=1.0-2.0*x; return np.concatenate([s.sum(2) @ ph.T,s.sum(1) @ ph.T],1).ravel()/L
    A0=modes(b); out=[]
    for t in range(1,max(Ts)+1):
        if shift: b=np.roll(b,1,1)
        else: a,b=b,step(a,b)
        if t in Ts:
            A=modes(b); cc=lambda x,y:np.corrcoef(x,y)[0,1]
            out.append((t,)+tuple(round(float(v)*np.sqrt(len(A)),1) for v in(cc(A0.real,A.real),cc(A0.real,A.imag),cc(abs(A0)**2,abs(A)**2),cc(np.sign(A0.real),np.sign(A.real)))))
    print("L",L,"n",len(A0),"sigma=1 units" ,"SHIFT" if shift else "", out,flush=True)


run(128,900,[64]); run(128,900,[64])
