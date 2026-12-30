import numpy as np
def step(A,B,q):
    S=sum(np.roll(A,s,a) for a in range(3) for s in(1,-1)); return ((S+1)//3-B)%q
def wire(t,Z,p):   # q=2 wire: p maps line index n=z-t (mod len) to bits; n%4 in{2,3}: 1 ; n%4 in {0,1}: (t+p)%2
    z=np.arange(Z);n=(z-t)%Z; return np.where(n%4>=2,1,(t+p[n])%2)
if __name__=='__main__':
    rng=np.random.default_rng(1);Z=48
    # two independent wires, offset (3,1), arbitrary bits, full 3-D
    for off in((3,0),(3,1),(2,2),(2,0),(1,1),(2,1)):
        p=[rng.integers(0,2,Z) for _ in range(2)];pos=[(3,3),(3+off[0],3+off[1])]
        def slab(t):
            X=np.zeros((12,12,Z),int)
            for a,b in zip(pos,p):X[a]=wire(t,Z,b)
            return X
        B,A=slab(0),slab(1);ok=True
        for t in range(1,2*Z):
            A,B=step(A,B,2),A
            if not (A==slab(t+1)).all():ok=False;break
        print('two wires offset',off,'exact for',2*Z,'ticks' if ok else 'FAILS at',t)
