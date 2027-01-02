import random
R=random.Random(5);N=12;V=N+2   # forms over GF(2): P_1..P_N, p_r, x_r ; bit masks
P_=[1<<j for j in range(N)];PR=1<<N;XR=1<<(N+1)
def use(mask=True,peek=False):
    a=[R.randrange(2) for _ in range(N)];a2=[R.randrange(2) for _ in range(N)]
    X=[0]*N;xh=0;ph=0;xr=XR;pr=PR
    def pas(c):
        nonlocal ph
        for j in range(N):
            if c[j]:ph^=P_[j];X[j]^=xh
    pas(a);xh^=xr;pr^=ph
    seen=[ph] if peek else []
    if mask:pas(a2)
    return xh,ph,xr,pr,a,a2,X,seen
def span_has(B,v):
    for b in B:
        if v^b<v:v^=b  # basis kept reduced by leading bit
    return v==0
def insert(B,v):
    for b in B:
        if v^b<v:v^=b
    if v:B.append(v);B.sort(reverse=True)
    return v!=0
def run(k,T=4*N,mask=True,peek=False,trials=300):
    op=0;late=0
    for _ in range(trials):
        B=[]
        for t in range(T):
            xh,ph,xr,pr,a,a2,X,seen=use(mask,peek)
            A=sum(1<<j for j in range(N) if a[j])
            H=B+[ph]+seen+[pr,xr]  # observers hold: kept samples, this helper, the record as it is now
            BB=[];[insert(BB,h) for h in H]
            o=span_has(BB,PR) and span_has(BB,XR);op+=o;late+=o and t>=2*N
            if len(B)<k:insert(B,ph&((1<<N)-1)) if ph<(1<<N) else None
    return op/trials/T,late/trials/(T-2*N)
# S1, S6
bad=0
for _ in range(2000):
    xh,ph,xr,pr,a,a2,X,_s=use()
    c=sum(1<<j for j in range(N) if a[j]^a2[j]);A=sum(1<<j for j in range(N) if a[j])
    bad+=(xh!=XR or ph!=c or pr!=PR^A)
    # back: pass 2 again, kick back, pass 1 again
    for j in range(N):
        if a2[j]:ph^=P_[j];X[j]^=xh
    pr^=ph;xh^=xr
    for j in range(N):
        if a[j]:ph^=P_[j];X[j]^=xh
    bad+=(xh,ph,pr,any(X))!=(0,0,PR,False)
print('S1/S6 helper is (x_r,(a+a\').P), record p_r+a.P, and undone exactly: faults',bad,'of 2000')
print('S3 CONTROL unmasked, nothing kept: share opened %.3f'%run(0,mask=False)[0])
print('S5 masked, helper read between kick and mask: %.3f'%run(0,peek=True)[0])
for k in(0,4,8,10,11,12):
    r,l=run(k);print('S4 masked, keep k=%2d: share opened over %d uses %.4f; uses after 2N: %.4f; 2^(k+1-N)=%.4f'%(k,4*N,r,l,min(1,2**(k+1-N))))
