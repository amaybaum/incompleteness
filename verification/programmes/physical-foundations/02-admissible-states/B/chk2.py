# ring of 4: bodies r (+1, right), l (-1, left); charge q=r-l, energy label e=r+l, background 1; two registers, leak rule; exhaustive
import itertools
L=4
def rule(h,d):
    R=[h[i]-h[i-1]-d[i] for i in range(L)]
    return [h[i]-(1 if (R[i]>0 or R[(i+1)%L]<0) else 0) for i in range(L)],R
norm=lambda h:tuple(x-h[0] for x in h)
def viol(s):
    r,l,a,b=s
    q=[r[i]-l[i] for i in range(L)];e=[r[i]+l[i]-1 for i in range(L)]
    return sum(abs(a[i]-a[i-1]-q[i])+abs(b[i]-b[i-1]-e[i]) for i in range(L))
def f(s,leak=True):
    r,l,a,b=s
    q=[r[i]-l[i] for i in range(L)];e=[r[i]+l[i]-1 for i in range(L)]
    A,B=(rule(a,q)[0],rule(b,e)[0]) if leak else (list(a),list(b))
    # Div h = d and d' - d = -(net outflow of the body current): register falls by the current
    A=[A[i]-(r[i]+l[(i+1)%L]) for i in range(L)]      # charge current: + right, - left both count +
    B=[B[i]-(r[i]-l[(i+1)%L]) for i in range(L)]
    r2=tuple(r[i-1] for i in range(L)); l2=tuple(l[(i+1)%L] for i in range(L))
    return (r2,l2,norm(A),norm(B))
X=set()
mats=[m for m in itertools.product((0,1),repeat=L) if sum(m)==2]
Rs=[R for R in itertools.product((-1,0,1),repeat=L) if sum(R)==0]
def fill(d,R):
    h=[0]*L
    for i in range(1,L):h[i]=h[i-1]+d[i]+R[i]
    return tuple(h)
for r in mats:
    for l in mats:
        q=[r[i]-l[i] for i in range(L)];e=[r[i]+l[i]-1 for i in range(L)]
        for R1 in Rs:
            for R2 in Rs:X.add((r,l,fill(q,R1),fill(e,R2)))
for leak in(True,False):
    Y=set(X);n=0
    while True:
        Z={f(s,leak) for s in Y}
        if not Z<=X:print('leaves X');break
        if len(Z)==len(Y):break
        Y=Z;n+=1
    C={s for s in X if viol(s)==0}
    print('leak',leak,'|X|',len(X),'eventual image',len(Y),'after',n,'ticks; constrained states',len(C),'equal',Y==C)
