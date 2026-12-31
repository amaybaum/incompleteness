# Row apparatus, raw rounded rule in full 3-D, tick 1.  Row on the x-axis, S at the centre.
# Row cells: older slot known, newer slot unknown, uniform over ALL q values. Every other cell: newer slot known (=mid), older slot uniform.
# Part 1 = odd row cells -> c (newer slot of S).  Part 2 = even row cells including S -> p (older slot of S).
import numpy as np, sys
rho=np.sqrt(2/27)
def step(new,old,q):
    m=sum(np.roll(new,d,a) for a in range(3) for d in(1,-1)); return ((m+1)//3-old)%q
def rule_add(new,old,q):
    return (sum(np.roll(new,d,a) for a in range(3) for d in(1,-1))-old)%q
def make(q,m,s,rng,rule=step,w=None):
    """returns D[x]=X(1,x)+known older (S: p counted unknown), deviations; x=-m..m"""
    w=w or q; mid=q//2; n=2*m+7; o=m+3
    new=np.full((n,5,5),mid); old=rng.integers(0,q,(n,5,5))
    row=slice(o-m,o+m+1)
    new[row,2,2]=(mid-(w-1)//2+rng.integers(0,w,2*m+1))%q
    c,p=(int(v) for v in rng.integers(-s,s+1,2)); new[o,2,2]=(mid+c)%q; old[o,2,2]=(mid+p)%q
    kn=old[row,2,2].copy(); kn[m]=mid
    X=rule(new,old,q)
    D=(X[row,2,2]+kn-2*mid)
    return D,c,p,(new[row,2,2]-mid)
def centre(a,q): return (a+q//2)%q-q//2
# deviation law (exact): R(sum)=2mid+round-type((du1+du2+e)/3), e=6mid mod effects; X-mid+kn-mid = floor((du1+du2+1)/3) mod q for 6mid=3*(2mid)
def bayes_cut(D,m,q,lo,hi,sbox): return bayes(D,m,q,lo,hi,sbox,False)
def bayes(D,m,q,lo,hi,sbox,end=True,prior=None):
    """exact posterior mean/sd. D[x] centred = floor((a+b+1)/3) with a,b the newer deviations of x-1,x+1"""
    size=hi-lo+1; u=np.arange(lo,hi+1)
    def msg(side,start):   # belief over newer deviation of the cell start+... seen from outside inwards, using data at cells of the same parity class
        # cells carrying unknowns: start, start+2,... (distance from S); data between them at start+1,...
        xs=[d for d in range(start,m+1,2)]
        last=xs[-1]; pr=np.ones(size) if prior is None else prior; b=pr.copy()
        if last+1<=m and end:                       # data at row end cell last+1 sees only 'last' (outside newer known, dev 0)
            g=D[m+side*(last+1)]; b*=((u+1)//3==g)
        for d in reversed(xs[:-1]):
            g=D[m+side*(d+1)]               # floor((ud+u_{d+2}+1)/3)=g -> ud = 3g+e-u_{d+2}, e in -1,0,1
            nb=np.zeros(size)
            for e in(-1,0,1):
                t=3*g+e-u                   # t = u_d for each u_{d+2}
                ok=(t>=lo)&(t<=hi); nb[t[ok]-lo]+=b[ok]
            nb*=pr; b=nb/nb.sum()
        return b
    # c : y=+-1 data see c + u_{+-2}
    cs=np.arange(-sbox,sbox+1); pc=np.ones(len(cs))
    for side in(1,-1):
        b=msg(side,2); g=D[m+side]; like=np.zeros(len(cs))
        for e in(-1,0,1):
            t=3*g+e-cs; ok=(t>=lo)&(t<=hi); like[ok]+=b[t[ok]-lo]
        pc*=like
    pc/=pc.sum()
    # p : D[S] = floor((v1+v-1+1)/3) - p
    b1,b2=msg(1,1),msg(-1,1); N=1
    while N<2*size: N*=2
    conv=np.maximum(np.fft.irfft(np.fft.rfft(b1,N)*np.fft.rfft(b2,N),N)[:2*size-1],0); conv/=conv.sum()
    vs=np.arange(2*lo,2*hi+1); r=(vs+1)//3; ps=centre(r-D[m],q)
    ok=abs(ps)<=sbox; wt=conv*ok; wt/=wt.sum()
    ch=(pc*cs).sum(); phat=(wt*ps).sum()
    return ch,np.sqrt((pc*cs**2).sum()-ch**2),phat,np.sqrt((wt*ps**2).sum()-phat**2)
def linear(m,sg,r=rho):
    """GLS weights for c from odd cells, p from even cells (flat prior on c, p)"""
    n=2*m+1; x=np.arange(-m,m+1); M=np.zeros((n,n))
    for i in range(n):
        for j in(i-1,i+1):
            if 0<=j<n: M[i,j]=1/3
    od=np.where(x%2)[0]; ev=np.where(x%2==0)[0]; S=m
    A=M[np.ix_(od,[e for e in ev if e!=S])]; C=sg*sg*A@A.T+r*r*np.eye(len(od)); h=M[od,S]
    w=np.linalg.solve(C,h); Ec=1/np.sqrt(h@w); wc=w*Ec**2
    B=M[np.ix_(ev,od)]; C=sg*sg*B@B.T+r*r*np.eye(len(ev)); iS=np.where(ev==S)[0][0]; e=np.zeros(len(ev)); e[iS]=-1
    w=np.linalg.solve(C,e); Ep=1/np.sqrt(e@w); wp=w*Ep**2
    return od,wc,Ec,ev,wp,Ep
if __name__=="__main__":
    rng=np.random.default_rng(3)
    for q,runs in((101,400),(301,400),(1001,300),(3001,150),(10001,60),(30001,24)):
        sg=np.sqrt((q*q-1)/12); m=int(min(1200,3*sg/rho))|1; sbox=min(q//8,int(12*np.sqrt(q)))
        od,wc,Ec,ev,wp,Ep=linear(m,sg); R=[]; mb=min(m,int(12*q**(2/3)))|1
        for k in range(runs):
            D,c,p,u=make(q,m,sbox,rng); D=centre(D,q)
            lc=wc@D[od]; lp=wp@D[ev]
            DD=D[m-mb:m+mb+1] if mb<m else D
            # cutting the row: end data that see outside unknown cells are dropped by treating them as absent
            hi=(q-1)//2; mm=mb if mb<m else m
            
            b=bayes_cut(DD,mm,q,-hi,hi,sbox) if mb<m else bayes(DD,mm,q,-hi,hi,sbox)
            R.append((lc-c,lp-p,b[0]-c,b[2]-p,b[1],b[3],c,p))
        R=np.array(R); f=lambda i:np.sqrt((R[:,i]**2).mean())
        print("q=%d half-row %d s=%d | linear c %.2f(%.2f) p %.2f(%.2f) prod/(rho sg) %.2f | Bayes c %.2f(%.2f) p %.2f(%.2f) prod/(rho sg) %.3f  Ec/q^(1/3) %.3f"%(q,m,sbox,f(0),Ec,f(1),Ep,f(0)*f(1)/rho/sg,f(2),f(4),f(3),f(5),f(2)*f(3)/rho/sg,f(2)/q**(1/3)),flush=True)
