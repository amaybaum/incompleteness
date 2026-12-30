# smallest second-order world with a state-dependent link: b reads x only if y is on. All binary, next = F(now) xor before.
# cells: h (link digit), a, b (answers), x, y (settings), u, v (feeders of the settings), n (blank reader), w (feeder of h)
from itertools import product
C='h a b x y u v n w'.split(); I={c:i for i,c in enumerate(C)}
def F(c,kick,feed):
    g=lambda k:c[I[k]]
    return ((g('a')^g('b') if kick else 0)^(g('w') if feed else 0), g('h'), g('h')^(g('x')&g('y')), g('u'), g('v'),0,0,g('h'),0)
def run(old,now,T,kick,feed,ext=None):
    H=[now]
    for t in range(T):
        f=F(now,kick,feed); new=tuple(i^j for i,j in zip(f,old))
        if ext and feed: l=list(new); l[I['w']]^=ext[t]; new=tuple(l)   # fresh digits arriving from outside
        old,now=now,new; H.append(now)
    return H
def st(**k): return tuple(k.get(c,0) for c in C)
# setting at time 0: now.x ; at time 1: old.x ^ u(0); at time 2: x(0) ^ u(1) , u(1)=old.u
def dist(xs,ys,kick,feed,f):
    r={}; hid=list(product((0,1),repeat=2+(3 if feed else 0)))
    for z in hid:
        old=st(h=z[0],x=xs[1],y=ys[1],u=xs[2]^xs[0],v=ys[2]^ys[0]); now=st(h=z[1],x=xs[0],y=ys[0])
        H=run(old,now,3,kick,feed,z[2:])
        assert all(H[t][I['x']]==xs[t] and H[t][I['y']]==ys[t] for t in range(3))
        k=f(H); r[k]=r.get(k,0)+1/len(hid)
    return r
B8=list(product((0,1),repeat=3))
tv=lambda p,q:sum(abs(p.get(k,0)-q.get(k,0)) for k in set(p)|set(q))/2
for kick,feed in((0,0),(1,0),(0,1),(1,1)):
    print('kick back',bool(kick),'| fresh feed',bool(feed))
    for T in(1,2,3):
        E={}
        # answer of round T = change of the cell: a(T)^a(T-2), b(T)^b(T-2) (own earlier digits, known to the owner)
        prev=lambda H,c:0 if T==1 else (0 if T==2 else H[T-2][I[c]])
        base=(0,)*3; S=0
        for x,y in product((0,1),repeat=2):
            xs=list(base); ys=list(base); xs[T-1]=x; ys[T-1]=y
            d=dist(xs,ys,kick,feed,lambda H:H[T][I['a']]^prev(H,'a')^H[T][I['b']]^prev(H,'b'))
            S+=(-1 if x&y else 1)*(d.get(0,0)-d.get(1,0))
        cell=max(tv(dist(x1,y,kick,feed,lambda H:H[T][I['b']]),dist(x2,y,kick,feed,lambda H:H[T][I['b']])) for y in B8 for x1 in B8 for x2 in B8)
        full=max(tv(dist(x1,y,kick,feed,lambda H:tuple(h[I['b']] for h in H[:T+1])),dist(x2,y,kick,feed,lambda H:tuple(h[I['b']] for h in H[:T+1]))) for y in B8 for x1 in B8 for x2 in B8)
        nt=max(tv(dist(x1,y,kick,feed,lambda H:(H[T][I['b']],H[T][I['n']])),dist(x2,y,kick,feed,lambda H:(H[T][I['b']],H[T][I['n']]))) for y in B8 for x1 in B8 for x2 in B8)
        print('  round',T,'S =',S,'| signal in cell b alone',cell,'| in all b so far',full,'| with the reader cell n beside b',nt)
