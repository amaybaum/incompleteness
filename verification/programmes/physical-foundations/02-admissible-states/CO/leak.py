# own check: ring restoration by local merging rule; recurrence on a small world with two kinds of movers and one charge register
import itertools
def leak(h,q):
    n=len(h); R=[h[i]-h[i-1]-q[i] for i in range(n)]
    return tuple(h[i]-(1 if (R[i]>0 or R[(i+1)%n]<0) else 0) for i in range(n)),R
tot=bad=0
for n in (4,5,6,7):
    for R in itertools.product((-1,0,1),repeat=n):
        if sum(R): continue
        tot+=1; h=[0]*n; s=0
        for i in range(1,n): s+=R[i]; h[i]=s
        h=tuple(h); q=[0]*n
        for t in range(n//2+1): h,r=leak(h,q)
        bad+=any(h[i]-h[i-1] for i in range(n))
print('starts',tot,'not restored within side//2+1 ticks',bad)
# recurrence: ring of 4, charge +1 bodies move right, charge -1 bodies move left, register h up to constant (use differences R directly via h normalised h[0]=0)
n=4; pos=[c for c in itertools.product((0,1),repeat=n) if sum(c)==2]
def norm(h): return tuple(x-h[0] for x in h)
def step(S,on):
    r,l,h=S; q=[r[i]-l[i] for i in range(n)]
    if on: h=leak(h,q)[0]
    r2=tuple(r[i-1] for i in range(n)); l2=tuple(l[(i+1)%n] for i in range(n))
    # current through link i (between i and i+1): r[i] to right (+1), l[i+1] (charge -1) to left = +1 ; charge i lowers by outflow -> h' = h - j
    h=tuple(h[i]-(r[i]+l[(i+1)%n]) for i in range(n)); return r2,l2,norm(h)
X=[]
for r in pos:
    for l in pos:
        for R in itertools.product((-1,0,1),repeat=n):
            if sum(R): continue
            h=[0]*n; s=0
            for i in range(1,n): s+=R[i]+r[i]-l[i]; h[i]=s
            X.append((r,l,norm(h)))
ok=lambda S:all(S[2][i]-S[2][i-1]-S[0][i]+S[1][i]==0 for i in range(n))
for on in (True,False):
    E=set(X)
    while True:
        N={step(S,on) for S in E}
        assert N<=set(X) or not on
        if N==E or len(N)==len(E): break
        E=N
    print('leak',on,'states',len(X),'recurring',len(N),'all obey',all(map(ok,N)),'constrained states',sum(map(ok,X)))
