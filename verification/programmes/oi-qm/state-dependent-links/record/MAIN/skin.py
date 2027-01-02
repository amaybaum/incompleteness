"""Own check of OBST's attack: start digits left in w(T)+w(T+2n) when only a ball of radius R around W is uncertain (sets of sites, additive law mod 2)."""
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(o,x):
    n=set(o)
    for c in x:
        for e in E: n^={(c[0]+e[0],c[1]+e[1],c[2]+e[2])}
    return x,n
o,x=set(),{(0,0,0)}; H=[(o,x)]
for t in range(26): o,x=step(o,x); H.append((o,x))
ball=lambda S,R:[c for c in S if abs(c[0])+abs(c[1])+abs(c[2])<=R]
for T,n in((4,4),(8,8),(8,4)):
    for R in(T+1,T+2,T+3,T+4,T+8):
        a,b=H[T],H[T+2*n]; s=[ball(a[k]^b[k],R) for k in(0,1)]; one=[ball(a[k],R) for k in(0,1)]
        N=len(s[0])+len(s[1]); M=len(one[0])+len(one[1])
        print(f'T={T} second question {2*n} ticks later, region radius {R}: digits left in one answer {M}, in both together {N}; B right with e=.99: {(1+.99**N)/2:.3f}, .9: {(1+.9**N)/2:.3f}')
