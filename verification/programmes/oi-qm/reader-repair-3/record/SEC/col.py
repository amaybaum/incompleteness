# free columns of a crystal and test of the one-dimensional OR law
import sys,json,random
sys.path.insert(0,'SEC'); from leave import Med,N6
d=json.load(open(sys.argv[1]));m=Med(d);C=m.CR
def w(p): return tuple(p[i]%C[i] for i in range(3))
def op(q,p,t): return (m.n[t][w(p)],m.st[t][w(q)]) in((1,0),(2,1),(4,0),(5,1))
tot={}
for ax in range(3):
    free=[]
    for q0 in m.st[0]:
        if q0[ax]: continue
        good=1
        for z in range(C[ax]):
            q=list(q0);q[ax]=z;q=tuple(q)
            for t in range(m.P):
                if (sum(q)+t+m.o)%2: continue
                for e in N6:
                    p=tuple(q[i]+e[i] for i in range(3))
                    if op(q,p,t)!=(e[ax]!=0): good=0
        if good: free.append(q0)
    print('axis',ax,'free columns',len(free),free[:20])
    if free:
        # structure: s_t and k_t
        q0=free[0];print('  s_t per tick',[{m.st[t][w(tuple(z if i==ax else q0[i] for i in range(3)))] for z in range(C[ax]) if (z+sum(q0)+t+m.o)%2==0} for t in range(m.P)])
        random.seed(1);bad=0
        for c in range(300):
            q0=random.choice(free);t0=random.randrange(m.P)
            Z={z for z in range(12) if random.random()<.4};X={tuple(z if i==ax else q0[i] for i in range(3)) for z in Z}
            for t in range(t0,t0+25):
                X=m.step(X,t)
                new=set(Z)
                for z in range(-60,80):
                    if (z+sum(q0)+t+m.o)%2 and ((z-1 in Z) or (z+1 in Z)): new^={z}
                Z=new
                if X!={tuple(z if i==ax else q0[i] for i in range(3)) for z in Z}: bad+=1;break
        print('  OR law wrong in',bad,'of 300 random column damages (25 ticks)')
# open-degree statistics of single flips at first step
