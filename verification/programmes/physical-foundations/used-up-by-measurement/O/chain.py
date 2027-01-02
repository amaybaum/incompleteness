"""Two AND devices on one question lane, lane programme (exact reduction of the raw rule, checked in raw.py).
Lanes: a (questions, up), b (facts, down), m (plan, down). Device 1 at height 0 joins a and b. Device 2 at height H joins a and m.
One cycle: slots 0..7, twice the same four: question c -> signals in slots 2c, 2c+1; fact i with value v -> signal in slot 2i+v.
Plan F (any truth table of question and answer) in the first half, the opposite plan in the second half."""
import numpy as np, itertools, sys
def timetable(P,Q,H,base,N):
    A=lambda j,s: base+(P-2)*j+Q*s            # start ticks (arrival at height 0 if nothing delayed it)
    B=lambda j,s: base+P*j+Q*s
    M=lambda j,s: base+H+(P+2)*j+Q*s           # arrival at height H if nothing delayed it
    return A,B,M
def starts(cyc,P=240,Q=12,H=60,base=20):
    """cyc: list of (c,y0,y1,F) with F a dict/tuple F[2*c+ans]. returns tick lists for a,b,m"""
    A,B,M=timetable(P,Q,H,base,len(cyc)); a=[];b=[];m=[]
    for j,(c,y0,y1,F) in enumerate(cyc):
        for h in (0,1):
            a+=[A(j,4*h+2*c),A(j,4*h+2*c+1)]
            b+=[B(j,4*h+y0),B(j,4*h+2+y1)]
            G=[F[i]^h for i in range(4)]
            for c_ in (0,1):
                g0,g1=G[2*c_],G[2*c_+1]; t=2*h   # delay already present from the answer of the first half
                if g0 and g1: m.append(M(j,4*h+2*c_)+t)
                elif g1: m.append(M(j,4*h+2*c_+1)+t)
                elif g0: m.append(M(j,4*h+2*c_+1)+2+t)
    return a,b,m
def simulate(cycs,T,P=240,Q=12,H=60,base=20):
    """cycs: batch. returns ticks at which the two contact cells are wrong (per batch member)"""
    K=len(cycs); L=2*T+H+20; z0=T+5                 # index of height 0
    a=np.zeros((2,K,L),bool);b=a.copy();m=a.copy()
    for k,cyc in enumerate(cycs):
        ta,tb,tm=starts(cyc,P,Q,H,base)
        for t in ta:
            if t<z0-2: a[0,k,z0-t]=a[1,k,z0-t+1]=1
        for t in tb:
            if t<L-z0-2: b[0,k,z0+t]=b[1,k,z0+t-1]=1
        for t in tm:
            if t<L-z0-H-2: m[0,k,z0+H+t]=m[1,k,z0+H+t-1]=1
    f=np.zeros((2,K),bool);g=f.copy(); rf=[];rg=[]
    def adv(l,pts):
        p,u=l; n=np.zeros(u.shape,np.int8); n[:,1:]+=u[:,:-1]; n[:,:-1]+=u[:,1:]
        k=np.zeros(u.shape,np.int8)
        for zz,w in pts: k[:,zz]+=w[1]
        return np.stack([u,p^(n>k)])
    for n in range(T-1):                            # slices n,n+1 -> n+1,n+2 ; held cell of device 1,2 wrong at even slices
        e=(n+1)%2==0
        nf=f[0]^(e&a[1][:,z0]&b[1][:,z0]); ng=g[0]^(e&a[1][:,z0+H]&m[1][:,z0+H])
        # shield conditions of the reduction
        for w,x,l,h in ((f,a,b,0),(g,a,m,H)):
            for d in (1,-1): assert not (w[1]&~(x[1][:,z0+h+d]|l[1][:,z0+h+d])).any()
        a2=adv(a,((z0,f),(z0+H,g))); b2=adv(b,((z0,f),)); m2=adv(m,((z0+H,g),))
        a,b,m=a2,b2,m2; f=np.stack([f[1],nf]); g=np.stack([g[1],ng])
        rf.append(nf); rg.append(ng)
    rf=np.array(rf);rg=np.array(rg)
    return [[np.nonzero(r[:,k])[0]+2 for k in range(K)] for r in (rf,rg)],(a,b,m,z0)
def expected(cyc,P=240,Q=12,H=60,base=20):
    f=[];g=[]
    for j,(c,y0,y1,F) in enumerate(cyc):
        v=(y0,y1)[c]; x=F[2*c+v]; t0=base+(P+4)*j
        f+=[t0+Q*(2*c+v)+1, t0+Q*(4+2*c+v)+2+1]
        h=0 if x else 1
        f0=(F[2*c]^h)&(F[2*c+1]^h)                  # plan doesn't ask for the answer: act at the first signal of the pair
        g.append((t0+H+2*h+(Q*(4*h+2*c) if f0 else Q*(4*h+2*c+1)+(0 if v else 2))+1))
    return f,g
if __name__=='__main__':
    rng=np.random.default_rng(1)
    N=int(sys.argv[1]);K=int(sys.argv[2]); bad=0
    cycs=[[(int(r[0]),int(r[1]),int(r[2]),tuple(int(x) for x in r[3:])) for r in rng.integers(0,2,(N,7))] for _ in range(K)]
    (F,G),_=simulate(cycs,20+244*N+60)
    for k in range(K):
        ef,eg=expected(cycs[k])
        ok=list(F[k])==ef and list(G[k])==eg
        bad+=not ok
        if not ok and bad<3: print(cycs[k]);print(list(F[k]),ef);print(list(G[k]),eg)
    print('random histories',K,'cycles',N,'bad',bad)
