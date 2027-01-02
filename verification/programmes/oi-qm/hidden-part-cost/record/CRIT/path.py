import random, itertools, math
from fractions import Fraction as Fr
random.seed(2)
def sv(c,n):                       # integer state vector, common factor 2^(-h/2)
    v=[0]*2**n;v[0]=1
    for g in c:
        w=[0]*2**n
        for s,a in enumerate(v):
            if g[0]=='H':
                b=s>>g[1]&1;w[s&~(1<<g[1])]+=a;w[s|(1<<g[1])]+=-a if b else a
            else:
                on=all(s>>k&1 for k in g[2]);w[s^(1<<g[1]) if on else s]+=a
        v=w
    return v
def amp(c,n,out):                  # path sum: memory = counter k (h digits), string s (n digits), sum
    h=sum(g[0]=='H' for g in c);tot=0;peak=0
    for k in range(2**h):
        s=0;i=0;sg=1
        for g in c:
            if g[0]=='H':
                nb=k>>i&1;i+=1
                if nb and s>>g[1]&1: sg=-sg
                s=s&~(1<<g[1])|nb<<g[1]
            elif all(s>>q&1 for q in g[2]): s^=1<<g[1]
        if s==out: tot+=sg
    return tot
def rc(n,h,o):
    c=[('H',random.randrange(n)) for _ in range(h)]
    for _ in range(o):
        q=random.sample(range(n),3);c.append(('X',q[0],tuple(q[1:1+random.randint(1,2)])))
    random.shuffle(c);return [('H',i) for i in range(n)]+c
n=4;bad=0;ctl=0;N=0
for t in range(25):
    c=rc(n,5,6);h=sum(g[0]=='H' for g in c);v=sv(c,n)
    p=[Fr(amp(c,n,o)**2,2**h) for o in range(2**n)];q=[Fr(a*a,2**h) for a in v]
    bad+=p!=q or sum(p)!=1;N+=1
    d=c[:-3]+[('H',0)]+c[-3:];w=sv(d,n);ctl+=[Fr(a*a,2**(h+1)) for a in w]!=q
print('circuits',N,'path sum differs from state vector:',bad,'| control (one gate more) differs:',ctl)
# pair
e=math.sin(math.pi/8)**2;S=4*(1-2*e);H=lambda p:-p*math.log2(p)-(1-p)*math.log2(1-p)
loc=max(abs(sum((-1)**(a[x]^b[y]^(x&y)) for x in(0,1) for y in(0,1))) for a in itertools.product((0,1),repeat=2) for b in itertools.product((0,1),repeat=2))
print('pair: S',round(S,4),'supply bits',round(1+H(e),4),'| control without travel, best S',loc)
