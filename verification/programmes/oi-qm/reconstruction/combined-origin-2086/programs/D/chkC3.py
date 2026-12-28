from math import comb,log2,ceil
import itertools,random
for n in range(2,11):
    N=2**n;q=N//4;a=4*sum(comb(N-1,i) for i in range(q));print(n,round(N-log2(a),2),end=' | ')
print('rate n=16',round((2**16-log2(4*sum(comb(2**16-1,i) for i in range(2**14))))/2**16,4) if 0 else '')
# parity matrix facts for N=8,16
for N in(8,16,32):
    q=N//4;print(N,'offdiag even:',all(comb(d//2-1,q-1)%2==0 for d in range(2,N,2) if d!=N//2),'excluded distance odd:',comb(q-1,q-1)%2)
# W3 inequality on random small cases: graph on V, hidden states H, random mu; check V<= sqrt(H a (V+2*sum_edges overlap))
rng=random.Random(2);w=9
for _ in range(300):
    V=7;H=rng.randint(2,6);E=[e for e in itertools.combinations(range(V),2) if rng.random()<.5]
    mu=[]
    for x in range(V):
        r=[rng.random()**6 for _ in range(H)];s=sum(r);mu.append([z/s for z in r])
    a=max(len(c) for k in range(1,V+1) for c in itertools.combinations(range(V),k) if not any(set(e)<=set(c) for e in E))
    ov=sum(min(mu[x][l],mu[y][l]) for x,y in E for l in range(H));w=min(w,H-V*V/(a*(V+2*ov)))
print('W3 least slack',w)
# candidate: two independent fair records, then the first is undone. Cells: 0=c1,1=m1,2=c2,3=m2 ; real amplitudes; y spectator
exec(open('C/whole.py').read().split('def digits')[1].join(['def digits','']).split('# two linked cells')[0],globals()) if 0 else None
from math import cos,sin,pi
def digits(psi,order,y):
    fixed={};lo=0.
    for c in order:
        p0=sum(a*a for i,a in enumerate(psi) if all(i>>d&1==v for d,v in fixed.items()) and not i>>c&1)
        if y<lo+p0:fixed[c]=0
        else:fixed[c]=1;lo+=p0
    return fixed
def rot(p,c,t):
    o=list(p)
    for i in range(len(p)):
        if not i>>c&1:a,b=p[i],p[i|1<<c];o[i]=cos(t)*a-sin(t)*b;o[i|1<<c]=sin(t)*a+cos(t)*b
    return o
cn=lambda p,c,t:[p[i^(1<<t)] if i>>c&1 else p[i] for i in range(len(p))]
Y=[(k+.5)/4000 for k in range(4000)]
p=[1.]+[0.]*31
p=cn(rot(p,0,pi/4),0,1); p=cn(rot(p,2,pi/4),2,3); p=cn(p,3,4)           # cell 4: a copy of m2
b=[digits(p,(1,3,4,0,2),y) for y in Y]
r=rot(cn(p,0,1),0,-pi/4)                                                # undo record 1 only
for nm,o in(('order kept',(1,3,4,0,2)),('m1 dropped from order',(3,4,1,0,2))):
    c=[digits(r,o,y) for y in Y]
    print(nm,': m2 changed for share',sum(u[3]!=v[3] for u,v in zip(b,c))/4000,'copy still equals m2:',all(v[3]==v[4] for v in c),'chance m2=1',sum(v[3] for v in c)/4000)
b2=rot(cn(r,0,1),0,0);
# control: undoing the later record leaves m1 alone
r2=rot(cn(cn(p,3,4),2,3),2,-pi/4);c=[digits(r2,(1,3,4,0,2),y) for y in Y];print('control, undo record 2: m1 changed',sum(u[1]!=v[1] for u,v in zip(b,c))/4000)
# control: record 1 undone and made again gives the same m1 and m2
s=cn(rot(r,0,pi/4),0,1);c=[digits(s,(1,3,4,0,2),y) for y in Y];print('undo and redo record 1: changed',sum(u!=v for u,v in zip(b,c)))
