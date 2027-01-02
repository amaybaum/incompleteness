import numpy as np
rng=np.random.default_rng(5)
def nb(x): return sum(np.roll(np.exp(1j*x),s,a) for a in range(x.ndim) for s in(1,-1))
def EP(x,y):
    w=(nb(x)*np.exp(-1j*y)).sum(); return 2*x.ndim*x.size-w.real,w.imag
for sh in((9,9,9),(12,10)):
    y=rng.uniform(-3,3,sh);x=rng.uniform(-3,3,sh);y0,x0=y.copy(),x.copy();a=EP(x,y)
    for t in range(300): x,y=2*np.angle(nb(x))-y,x
    b=EP(x,y); print(sh,a,b)
    # control: wrong factor
    y,x=y0.copy(),x0.copy()
    for t in range(3): x,y=1.9*np.angle(nb(x))-y,x
    print('control',EP(x,y))
