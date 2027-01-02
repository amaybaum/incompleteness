"""One return device, axial reduction. Rounds start at 0, t1, t2."""
from dev import decode
from core import *
T0OFF=1612; t1=T0OFF+4*T; t2=t1+320+3*T; Z=(t1-66)//6
def crossR(c,L):
    """right-goer of lag c meets left-goers L in order; returns new c, new L"""
    out=[]
    for l in L:
        d=(c-l)%6
        if d==0: c+=26;l+=26
        elif d==2: c-=4
        else: l-=4
        out.append(l)
    return c,out
def solveR(target,Ls,tol=0):
    for s in range(-60,130,2):
        x=target-s
        if all((crossR(x,L)[0]-target)%12==0 and abs(crossR(x,L)[0]-target)<=tol for L in Ls): return x
def sim(rl,ll,osc,H,Z0,probes=(),snap=(),site=(),core=True,t0=-1):
    z=np.arange(-Z0,Z0+1)
    def st(t):
        u=np.zeros(len(z),np.int16)
        if core: u+=clock(t)*(abs(z)==72)+pulse(z,t,0)
        for c in rl:u+=pulse(z,t,c)
        for c in ll:u+=pulse(-z,t,c)
        for w,s in osc:u[z==w]+=clock(t-s)
        return u
    a,b=st(-1),st(0);ser={p:np.zeros((H+1,2),int) for p in probes};sn={};hist={}
    for t in range(1,H+1):
        a,b=step(a,b)
        if t%64==0 and abs(b).max()>3: raise ArithmeticError('range')
        for p in probes: ser[p][t]=b[p+Z0],b[p+1+Z0]
        if t in snap: sn[t]=(a.copy(),b.copy())
        for w in site: hist[t,w]=int(b[w+Z0])
    return ser,sn,z,hist
def leftouts(D,A,B,C=()):
    ser,_,_,_=sim([A]+list(D),[B]+list(C),[],6800,2300,probes=(-701,))
    return [x[1] for x in decode(ser[-701],-701) if x[0]=='L']
D0=[936];C0=[1026];D1=[1524,2752,3456]
def supplies():
    """initial lags of all left supplies; the same for every bit value up to the bit code itself"""
    L0={A:leftouts(D0,A,310,C0) for A in(310,514)}
    res={}
    assert L0[310]==L0[514],L0
    lst=L0[310]; X=[]
    for tg in [t1+310]+[t1+d for d in D1]:
        x=solveR(tg,[lst],0); assert x is not None; _,lst=crossR(x,lst); X.append(x)
    outs=[[t1+l for l in leftouts(D1,A,B)] for A,B in((310,310),(514,310),(310,514),(514,514))]
    Ls=[lst+o for o in outs]
    a2=solveR(t2+310,Ls,72)
    return X,a2,[crossR(a2,L)[0]-t2 for L in Ls],L0
if __name__=="__main__":
    print(t1,t2,Z); print(supplies())
