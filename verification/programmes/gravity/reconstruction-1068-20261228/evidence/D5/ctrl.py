import random,sys
G=lambda s:(s+1)//3
def trial(q,D,rng):
    j=(D-1)//2; pad=2*j+8; N=D+2*pad; n=D+pad; m=n-D
    x0=[rng.randrange(q) for _ in range(N)]; x1=[rng.randrange(q) for _ in range(N)]
    x0[n]=rng.randrange(q-1); v=rng.randrange(q-1)
    step=lambda p,y:[(G(y[i-1]+y[(i+1)%N])-p[i])%q for i in range(N)]
    def run(start):               # start: value of the control cell; returns outcome
        A=[x0[:],x1[:]]; A[1][m]=v
        mu=D-1
        if mu%2: A[1][n]=start    # lag 1 cell is free
        w=v+1; w0=v; tip=x0[n]
        for s in range(j+1):      # slices 1..j+1 ; tip input at site n+s+1 of slice s+1
            sig=A[1][n+s-1]
            if s==0 and mu%2==0:
                if (start+sig)%3!=1 or start>q-2: return None
                b=start
            else:
                ok=[b for b in range(3) if (b+sig)%3==1]; b=ok[0]+3*rng.randrange((q-2-ok[0])//3+1)
            A[1][n+s+1]=b
            new=step(*A)
            # tip check: b, b+1 pull back to tip, tip+1
            assert (G(b+sig)-new[n+s])%q==tip and (G(b+1+sig)-new[n+s])%q==tip+1
            site=m+s+1; r=A[1][site+1]
            y=(G(w+r)-A[0][site])%q; y0=new[site]; assert y0==(G(w0+r)-A[0][site])%q
            if y==y0: return 'dead'
            if y!=y0+1: return ('wrap',s)
            w0,w=y0,y; tip=b; A=[A[1],new]
        return 'alive'
    seen=None
    order=list(range(q)); rng.shuffle(order)
    for st in order:
        o=run(st)
        if o is None: continue
        if o=='dead': return 'dead'
        if isinstance(o,tuple) and o[1]<j: return 'wrap'
    return 'FAIL'
def go(q,D,T,seed=1):
    rng=random.Random(seed); c={}
    for _ in range(T): o=trial(q,D,rng); c[o]=c.get(o,0)+1
    j=(D-1)//2; print(f"q={q} D={D} j={j} bound={(j+1)*3**j+4 if j else 6}: {c}",flush=True)
for q,D,T in [(6,2,3000),(10,3,3000),(10,4,3000),(31,5,2000),(31,6,2000),(112,7,1000),(112,8,1000),(65536,17,150),(65536,18,150),(6,5,3000),(6,7,3000),(10,7,3000),(31,9,1000)]: go(q,D,T)
