# worlds joined: class H (each outside cell one digit known), ring with own-value term w; T2 by swapping one cell; both facts within one start
import itertools,sys
sys.path.insert(0,'BUILD')
exec(open('BUILD/k.py').read().split("def inter")[0])
def go(N,w,q,T):
    D=2*N;e=lambda i:[int(j==i) for j in range(D)]
    seq=[];now=[e(i) for i in range(N)];bef=[e(N+i) for i in range(N)]
    for t in range(T):
        now,bef=[[(w*now[i][k]+now[i-1][k]+now[(i+1)%N][k]-bef[i][k])%q for k in range(D)] for i in range(N)],now
        seq.append((now,bef))
    res={}
    inS=lambda M,v:len(rref(M+[v],q))==len(M)
    for ch in itertools.product((0,1),repeat=N-1):
        K=[e(i+1+N*c) for i,c in enumerate(ch)];x=[];p=[];j=[]
        for t,(n,b) in enumerate(seq,1):
            for m in range(2**(N-1)):
                Y=[rref([v[i] for v in(n,b) for i in range(N) if (m>>i&1)==s]+K,q) for s in(0,1)]
                X=all(inS(y,e(0)) for y in Y);P=all(inS(y,e(N)) for y in Y)
                if X:x.append(t)
                if P:p.append(t)
                if X and P:j.append(t)
        res[ch]=(sorted(set(x)),sorted(set(p)),j)
    a=sum(bool(r[0]) for r in res.values());b=sum(bool(r[1]) for r in res.values());c=sum(bool(r[0] and r[1]) for r in res.values())
    sw=next(((c1,c2,res[c1][0][:3],res[c2][1][:3]) for c1 in res for c2 in res if sum(u!=v for u,v in zip(c1,c2))==1 and res[c1][0] and not res[c1][1] and res[c2][1]),None)
    ord1=next(((k,r[0][:4],r[1][:4]) for k,r in res.items() if r[0] and r[1] and max(r[1])>min(r[0])),None)
    # influence: does the carrier of p (digit of cell 0 at time 1) contain x; does cell 0 later depend on known digit used for x
    car=seq[0][0][0]
    print('ring',N,'own',w,'q',q,'starts',len(res),'x',a,'p',b,'both at different times',c,'joint',sum(bool(r[2]) for r in res.values()),'| now of r after one tick contains x:',car[0],'p:',car[N])
    print('    one cell changed, x instead of p:',sw,'| x then p in one start:',ord1)
for N,w,q in((5,0,2),(5,0,3),(6,0,3),(6,1,2),(6,1,3),(4,1,3),(5,1,3),(5,1,2)):go(N,w,q,12 if N<6 else 9)
