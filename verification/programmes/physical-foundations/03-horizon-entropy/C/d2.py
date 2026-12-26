# 2-dim torus: + walks by a pointer (rotor), - stands, + meeting - annihilates; registers take the largest neighbour value.
import random,itertools
random.seed(3)
D=((1,0),(0,1),(-1,0),(0,-1))
def step(q,p,L):
    q2=dict(q);p2=dict(p);want={}
    for n in q:
        if q[n]==1:
            d=D[p[n]];m=((n[0]+d[0])%L,(n[1]+d[1])%L);p2[n]=(p[n]+1)%4
            if q[m]<1 and m not in want: want[m]=n      # one entry per place, others wait
    for m,n in want.items(): q2[n]=0;q2[m]=q[m]+1
    return q2,p2
def grow(E,L): return {n:tuple(max(E[((n[0]+a)%L,(n[1]+b)%L)][s] for a,b in D+((0,0),)) for s in(0,1)) for n in E}
def viol(q,E,L): return any(E[x,y][0]-E[(x-1)%L,y][0]+E[x,y][1]-E[x,(y-1)%L][1]!=q[x,y] for x,y in q)
def run(q,p,E,L):
    t=0
    while any(q.values()) or viol(q,E,L):
        q,p=step(q,p,L);E=grow(E,L);t+=1;assert sum(q.values())==0 and t<20000
    return t
# exhaustive L=2 pointers+charges (registers trivial there), random larger
P2=list(itertools.product(range(2),repeat=2));w=0;c=0
for q in itertools.product((-1,0,1),repeat=4):
    if sum(q):continue
    for p in itertools.product(range(4),repeat=4):
        w=max(w,run(dict(zip(P2,q)),dict(zip(P2,p)),{n:(random.randint(-1,1),random.randint(-1,1)) for n in P2},2));c+=1
print("L=2 starts",c,"all healed, worst",w)
for L in(4,6,8):
    P=list(itertools.product(range(L),repeat=2));w=0
    for tr in range(60):
        k=random.choice((1,2,L*L//4,L*L//2));q=[1]*k+[-1]*k+[0]*(L*L-2*k);random.shuffle(q)
        w=max(w,run(dict(zip(P,q)),{n:random.randrange(4) for n in P},{n:(random.randint(-1,1),random.randint(-1,1)) for n in P},L))
    print("L",L,"60 starts healed, worst",w)
