import time;from rp import *
rng=random.Random(4);bad=defaultdict(int);ev=[0]*4;st=0
def crowd(n,c,L):
    w=W(c);v=lambda a:tuple(rng.randint(-a,a) for _ in(0,1))
    while len(w.z)<n:
        p=None
        kind=rng.random()
        if kind<.25:      # pair near the special states
            u=rng.choice((-1,1))*rng.randint(5,max(5,2*c));d=rng.randint(0,1);S=(rng.randint(0,1),rng.randint(0,1));z=(rng.randint(0,3*L),rng.randint(0,3*L));t=rng.randint(0,1)
            w1=u//2-1 if u%2==0 else u//2;e=lambda x:(x,0) if d==0 else (0,x);z2=tuple(z[q]+A[t][q]+S[q] for q in(0,1))
            if rng.random()<.5:
                a,b=half(w1,w1%2);x,y=half(u-w1,(u-w1)%2)
                if max(map(abs,(a,b,x,y)))<=c: w.add(z,e(b),e(a),rng.randint(0,15));w.add(z2,e(y),e(x),0)
            else:
                g=list(S);g[d]=S[d] if u%2==0 else 1-S[d];a,b=half(u,S[d]-g[d])
                if max(abs(a),abs(b))<=c:i=w.add(z,e(0),e(a),rng.randint(0,9));j=w.add(z2,e(b),e(0));w.link(i,j,t,g)
            continue
        for m in range(rng.randint(1,5)):
            r,l=v(c),v(c)
            if rng.random()<.4:r=v(1);l=r
            if p is None:z=(rng.randint(0,L),rng.randint(0,L));i=w.add(z,r,l,rng.randint(0,8))
            else:
                t=rng.randint(0,1);g=(rng.randint(0,1),rng.randint(0,1));z=tuple(w.z[p][q]+A[t][q]+g[q]+w.l[p][q]-r[q] for q in(0,1));i=w.add(z,r,l,rng.randint(0,8));w.link(p,i,t,g)
            p=i
    return w
for run in range(500):
    c=rng.choice((3,3,4,2));w=crowd(rng.randint(3,18),c,rng.choice((6,12,30)));assert w.legal()
    for q in range(6):
        k,e,p=w.key(),w.E(),w.P();w.step();st+=1;bad['E']+=w.E()!=e;bad['P']+=w.P()!=p;bad['legal']+=not w.legal()
        ev=[a+b for a,b in zip(ev,w.ev)];w.back();bad['inv']+=w.key()!=k;w.back();w.step();bad['inv2']+=w.key()!=k;w.step();w.ev=[0]*4
print("crowds",st,"steps; faults",dict(bad),"open,close,pair-open,pair-close",ev)
ill=0
for run in range(100):
    w=crowd(12,3,8);w.mut=1
    for q in range(4):w.step()
    ill+=not w.legal()
print("control sigma not flipped: illegal",ill,"of 100")
def hits(N,c,shapes,D=3,mut=0,us=None):
    R=defaultdict(lambda:[0,0,0,0])
    for steps,gs in shapes:
        for j in range(N):
            for d in((1,0),(-1,0),(0,1),(0,-1)):
                for u in us or range(1,2*c):
                    w=body(steps,gs,c,D);w.mut=mut;U=[u*x for x in d];pr=[half(x,x%2) for x in U]
                    z=w.z[j];a=w.add((z[0]-U[0],z[1]-U[1]),(pr[0][1],pr[1][1]),(pr[0][0],pr[1][0]));h=False;ever=False
                    for q in range(4*N+4):
                        w.step();h|=sum(map(abs,w.r[a]+w.l[a]))==0;ever|=sum(f>=0 for f in w.f)<N-1
                    r=R[u];r[0]+=1;r[1]+=h;r[2]+=ever;r[3]+=sum(f>=0 for f in w.f)<N-1
    return dict(R)
G=list(itertools.product((0,1),repeat=2))
def all_(N): return [(s,g) for s in itertools.product((0,1),repeat=N-1) for g in itertools.product(G,repeat=N-1)]
def some(N,k): return [([rng.randint(0,1) for _ in range(N-1)],[rng.choice(G) for _ in range(N-1)]) for _ in range(k)]
print("speed: [hits, taken up, bond opened, open at end]")
print("N=2 all shapes",hits(2,5,all_(2)))
print("N=3 all shapes",hits(3,5,all_(3)))
print("N=4..8 sample")
for N in(4,5,6,7,8): print(N,hits(N,5,some(N,8)))
print("control D=0, N=3",hits(3,5,some(3,6),D=0,us=(1,2,3)))
print("control pair clause off",hits(2,5,all_(2),mut=3,us=(5,7,9)))
for N,u in((2,3),(5,1),(8,2)):
    w=body([rng.randint(0,1) for _ in range(N-1)],[rng.choice(G) for _ in range(N-1)],5);z=w.z[N//2];a=w.add((z[0]-u,z[1]),(u//2,0),(u-u//2,0));c0=None;er=mx=0
    for q in range(10000):
        w.step();X=sum(z[0] for z in w.z[:N])
        if c0 is None:c0=X
        er=max(er,abs(X-c0-u*q));mx=max(mx,w.stretch())
    print("N",N,"speed",u,"10000 steps: error",er,"max stretch",mx,"bonds",sum(f>=0 for f in w.f))
# ONELAW chain
w=W(2);[w.add((x,0)) for x in(10,15,20,25)];[w.link(i,i+1,0) for i in range(3)]
for x in(27,29,31,33):w.add((x,0))
for n in range(3):w.add((10-2*(2+8*n),0),(1,0),(1,0))
for q in range(40):w.step()
print("ONELAW chain after 3 pushes:",[z[0] for z in w.z[:4]],"cold",all(sum(map(abs,w.r[i]+w.l[i]))==0 for i in range(4)),"bonds",sum(f>=0 for f in w.f),"sigma",w.g[:3])
