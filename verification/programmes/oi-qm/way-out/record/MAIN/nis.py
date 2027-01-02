import numpy as np
rng=np.random.default_rng(5)
m=4;M=16
def mul(a,b):
    r=0
    for i in range(4):
        r^=np.where((b>>i)&1,a<<i,0)
    for i in (6,5,4): r^=np.where((r>>i)&1,0b10011<<(i-4),0)
    return r
s=np.arange(1<<20); x=s&15;a1=s>>4&15;b1=s>>8&15;a2=s>>12&15;b2=s>>16&15
h1=lambda y:mul(a1,y)^b1
h2=lambda y:mul(a2,y)^b2
g=[x,h1(x),h2(x),h1(h2(x))]
bits=[(g[t//4]>>(t%4))&1 for t in range(16)]
def machine(w,fresh,tabs):
    if fresh:
        d=np.zeros(w);d[0]=1
        for t in range(16):
            n=np.zeros(w)
            for c in (0,1): np.add.at(n,tabs[t][:,c],d/2)
            d=n
        return d
    q=np.zeros(1<<20,int)
    for t in range(16): q=tabs[t][q,bits[t]]
    return np.bincount(q,minlength=w)/(1<<20)
for w in (2,4,8):
    dif=[]
    for _ in range(12):
        tabs=[rng.integers(0,w,(w,2)) for _ in range(16)]
        # half of them permutation-like (keep more)
        if _%2: tabs=[np.stack([rng.permutation(w),rng.permutation(w)],1) for _ in range(16)]
        dif.append(abs(machine(w,0,tabs)-machine(w,1,tabs)).sum()/2)
    print('states',w,'largest difference over 12 random plans, all 2^20 keys:',round(max(dif),4))
# single bits uniform and pairwise independent?
print('largest bias of a bit / of a pair:',max(abs(b.mean()-.5) for b in bits),max(abs((bits[i]^bits[j]).mean()-.5) for i in range(16) for j in range(i)))
# control: maps h1,h2 known (only x hidden): bit t>=4 is a known sum of the first four bits
A1,B1,A2,B2=7,3,9,5; X=np.arange(16); H1=lambda y:mul(np.full_like(y,A1),y)^B1; H2=lambda y:mul(np.full_like(y,A2),y)^B2
G=[X,H1(X),H2(X),H1(H2(X))]; Bt=[(G[t//4]>>(t%4))&1 for t in range(16)]
ok=0
for t in range(4,16):
    best=max(max(((sum(((c>>i)&1)*Bt[i] for i in range(4))+e)%2==Bt[t]).mean() for e in (0,1)) for c in range(16)); ok+=best==1
print('CONTROL known maps: later bits foretold with one running digit:',ok,'of 12')
