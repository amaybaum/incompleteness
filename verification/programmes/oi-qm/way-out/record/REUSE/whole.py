import random
from collections import defaultdict
R=random.Random(3)
def gate(z,a,b):z[a][0]^=z[b][0];z[b][1]^=z[a][1]
def turn(z,a):z[a].reverse()
# E1, all starts: key 4 bits, window, record, helper p
k=4;T=12;tab=[[R.randrange(2) for _ in range(1<<k)] for _ in range(T+1)];bad=n=0
for s in range(1<<(k+4)):
    u=s&15;v=s>>4&1;xr=s>>5&1;pr=s>>6&1;ph=s>>7&1
    z=[[xr,pr],[0,ph]];t=0
    for rep in range(6):
        gate(z,1,0);v^=tab[t][u];t+=1
        c=z[1][0];z[1][1],v=v,z[1][1]
        v^=tab[t][u];t+=1
        z[1][0]^=c;n+=1;bad+=c!=xr or z[1][0]!=0
print('E1 honest cycle, all',1<<(k+4),'starts,',n,'readings: faults',bad)
# E2/E3 linear forms
def reduce(B,v):
    for b in B:v=min(v,v^b)
    return v
def ins(B,v):
    v=reduce(B,v)
    if v:B.append(v);B.sort(reverse=True)
def plans(mode,n=3000,L=25,C=4):
    both=one=0
    for _ in range(n):
        nxt=[0]
        def new():nxt[0]+=1;return 1<<(nxt[0]+1)
        z=[[1,2]]+[[0,new()] for _ in range(C-1)];w=new();B=[]
        for t in range(L):
            for _ in range(R.randrange(3)):
                a,b=R.sample(range(C),2);gate(z,a,b)
                if R.random()<.5:turn(z,R.randrange(C))
            a=R.randrange(C);ins(B,z[a][0])
            if mode=='outside':
                b=R.choice([i for i in range(C) if i!=a]);z[a][1],z[b][1]=z[b][1],z[a][1]
            else:
                z[a][1],w=w,z[a][1]
                if mode=='ideal':w=new()
        x,p=reduce(B,1)==0,reduce(B,2)==0;both+=x and p;one+=x or p
    return both,one,n
for m,l in(('ideal','E2 stirred window, everything kept'),('outside','E3a CONTROL shown against an outside cell'),('still','E3b CONTROL window not stirred')):
    print(l,': both digits in %d, one digit in %d of %d plans'%plans(m))
# E4 real store run through KICK, all starts, exact chance
def attack(k,m,tr):
    s=0
    for _ in range(tr):
        tab=[[R.getrandbits(1) for _ in range(1<<k)] for _ in range(m+2)]
        H=defaultdict(lambda:[0,0])
        for u in range(1<<k):
            for o in range(4):   # v, p ; x_r known after the first show (put 0: only a shift)
                v=o&1;p=o>>1;z=[0,p];d=[]
                v^=tab[0][u];z[1],v=v,z[1]
                for t in range(1,m+1):
                    v^=tab[t][u]
                    z.reverse();d.append(z[0]);z[1],v=v,z[1]
                H[tuple(d)+(z[1],)][p]+=1
        s+=sum(max(h) for h in H.values())/(4<<k)
    return s/tr
for k in(1,4,8,11):
    print('E4 key',k,'bits: chance to name p after x, by readings kept m:',' '.join('%d:%.3f'%(m,attack(k,m,6 if k>8 else 20)) for m in(1,2,4,6,8,10,13,16)))
