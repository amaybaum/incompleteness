import numpy as np, sys
s2=2/27
def exact():
    v=np.arange(9); X=np.meshgrid(*[v]*6,indexing='ij'); X=[a.ravel() for a in X] # cells -2..3
    G=lambda s:(s+1)//3
    c=lambda i:X[i+2]
    eps=lambda s:(s+1)%3   # code of the residue class
    x1={i:G(c(i-1)+c(i+1)) for i in(-1,0,1,2)}
    r=[eps(c(-1)+c(1)),eps(c(0)+c(2)),eps(x1[-1]+x1[1]),eps(x1[0]+x1[2])]
    code=r[0]+3*r[1]+9*r[2]+27*r[3]
    print('exact counts of 81 outcomes:',set(np.bincount(code,minlength=81)))
    cov=[int(np.sum((ri-1)*(2*c(j)-8))) for ri in r for j in range(-2,4)]
    print('exact covariances with x_j:',set(cov))
def nb(x): return sum(np.roll(x,o,i) for i in range(3) for o in(1,-1))
def run(L,x,y,n,name,every):
    k=2*np.pi*np.fft.fftfreq(L); K=np.meshgrid(k,k,2*np.pi*np.arange(L//2+1)/L,indexing='ij')
    mult=np.full(L//2+1,2.);mult[0]=1;mult[-1]=1
    a=sum(np.cos(q) for q in K)/3; s=2*a
    def fej(m):
        w=1.
        for q in K: w=w*abs(sum(np.exp(1j*j*q) for j in range(m+1)))**2/(m+1)**2
        return w
    W=dict(one=np.ones_like(a),a=a,flat=1-6/7*(1-a)**2,F1=fej(1),F3=fej(3),F7=fej(7))
    for q in('F3','F7'):
        f=float((W[q]*mult).sum()/L**3); W['S'+q[1]]=(W[q]-f)/(1-f)
    V=L**3; me={q:float((w*mult).sum()/V) for q,w in W.items()}; me2={q:float((w*w*mult).sum()/V) for q,w in W.items()}
    H=[];P=[];C=[];olde=None
    for t in range(n+1):
        S=nb(x); xn=(S+1)//3-y; e=(3*(xn+y)-S)
        if t%every==0:
            fx=np.fft.rfftn(x);fy=np.fft.rfftn(y)
            E=(abs(fx)**2+abs(fy)**2-s*(fx*fy.conj()).real)*mult/V
            H.append([float((w*E).sum()) for w in W.values()])
            v2=abs(s*fx-2*fy)**2*mult/V
            P.append([s2*float((w*w*v2).sum()) for w in W.values()])
        act=float((e*e).mean())
        C.append([act/9/s2]+[float((e*np.roll(e,1,i)).mean())/(2/3) for i in(0,2)]+[float((e*np.roll(np.roll(e,1,0),1,1)).mean())/(2/3), 0 if olde is None else float((e*olde).mean())/(2/3)])
        olde=e; y,x=x,xn
    H=np.array(H);P=np.array(P);C=np.array(C)
    print('==',name,'L',L,'ticks',n)
    d=np.diff(H,axis=0)
    for i,q in enumerate(W):
        rate=(H[-1,i]-H[0,i])/V/n; err=np.sqrt(P[:,i].mean()*n)/V/n
        vr=d[:,i].var()/(P[:,i].mean()*every)
        print(f'{q:5s} start/cell {H[0,i]/V:9.4f} end {H[-1,i]/V:9.4f} rate {rate:8.5f} pred {s2*me[q]:8.5f} scatter {err:7.5f} var/pred {vr:5.2f} mean w2 {me2[q]:.4f} total {H[0,i]:.0f}->{H[-1,i]:.0f}')
    print('residues: activity, corr x,z,diag,time (mean over ticks)',C[1:].mean(0).round(4),'last',C[-1].round(4))
r=np.random.default_rng(14)
L=48;i=np.indices((L,)*3); k=2*np.pi/L; ph=k*(i[0]+i[1]); w=np.arccos((2*np.cos(k)+1)/3)
n1=lambda:r.integers(-1,2,(L,)*3)
run(L,np.rint(20*np.cos(ph)).astype(int)+n1(),np.rint(20*np.cos(ph+w)).astype(int)+n1(),2000,'A',10)
L=64;i=np.indices((L,)*3); g=lambda c,s,h:h*np.exp(-sum((i[j]-c[j])**2*s[j] for j in range(3)))
p=np.rint(g((30.3,28.7,33.1),(.03,.021,.04),100)+g((41.2,30.9,25.6),(.05,.033,.027),-70)).astype(int)
for n in(20,200): run(L,p,p.copy(),n,'B',5)
