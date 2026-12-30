"""Best label scores over random half-known starts, q=2. Cells: record 0, label places {1,2} and {3,4}. Known set K: random, pairing zero. alpha=E|E[(-1)^x|L]| is the best score of ANY function of the digits in L."""
import random
random.seed(4); N=5
br=lambda f,g:sum(bin((f>>(2*i)&1)&(g>>(2*i+1)&1)).count('1')+((f>>(2*i+1)&1)&(g>>(2*i)&1)) for i in range(N))%2   # bit 2i = now, 2i+1 = before
def span(K):
    s={0}
    for k in K: s|={a^k for a in s}
    return s
mask=lambda L:sum(3<<(2*i) for i in L)
def score(S,f,L):   # |E| = 1 iff f + (something on L) is known, else 0: characters of a uniform coset
    m=mask(L); return int(any((k^f)&~m==0 for k in S))
X,P=1,2; both=sep=0; best={'x and p from separate places':0,'x and p from the same place, outside reader':0,'x+p from the record alone':0}
for _ in range(60000):
    K=[]
    if random.random()<.6: K.append(random.choice((X,P,X^P))^random.randrange(1<<2*N)&mask(random.choice(((1,2),(3,4),(1,2,3,4)))))
    for _ in range(random.randrange(1,8)):
        f=random.randrange(1,1<<2*N)
        if random.random()<.5: f&=mask(random.sample(range(N),2))|random.randrange(4)
        if f and all(br(f,k)==0 for k in K): K.append(f)
    S=span(K); a1,b2,b1=score(S,X,(1,2)),score(S,P,(3,4)),score(S,P,(1,2))
    best['x and p from separate places']=max(best['x and p from separate places'],a1+b2); best['x and p from the same place, outside reader']=max(best['x and p from the same place, outside reader'],a1+b1)
print(best)
# brute-force check of score() by listing all states of small starts
for _ in range(40):
    K=[]
    for _ in range(6):
        f=random.randrange(1,1<<2*N)
        if all(br(f,k)==0 for k in K): K.append(f)
    S=span(K); st=[z for z in range(1<<2*N) if all(bin(z&k).count('1')%2==0 for k in K)]
    for f in(X,P):
        d={}
        for z in st: d[z&mask((1,2))]=d.get(z&mask((1,2)),0)+(-1)**bin(z&f).count('1')
        assert abs(sum(map(abs,d.values()))/len(st)-score(S,f,(1,2)))<1e-12
# parity stays open: labels in the 'now' digits of cells 1 and 3, x+p+a+b known
K=[X^P^(1<<2)^(1<<6)]; print('x+p = label sum allowed by the premise:',all(br(f,g)==0 for f in K for g in K),'; both labels predicted (x+a, p+b): pairing',br(X^(1<<2),P^(1<<6)))
