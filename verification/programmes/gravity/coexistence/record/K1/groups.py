# crossed tracks: random groups of k wrong cells in a 3x3x3 box (two slices), and a second error beside a passing signal
import random,sys
from pairs import go
random.seed(5)
from collections import Counter
for k in(3,4,6,10):
    c=Counter()
    for _ in range(400):
        t0=random.randrange(4);o=(0,random.randrange(10),random.randrange(2));P=set();C=set()
        while len(P)+len(C)<k:
            r=tuple(o[i]+random.randrange(3) for i in range(3));(C if (sum(r)-sum(o))%2==0 else P).add(r)
        a=go(t0,P,C,120,400);b=a and go(t0+120,a[0],a[1],120,400)
        c['grows' if not a or not b or len(b[0]|b[1])>max(4*k,len(a[0]|a[1])+4) else 'stays small']+=1
    print('groups of',k,dict(c))
# two errors at different times: second one cell r1 at delay s
c=Counter()
for _ in range(3000):
    t0=random.randrange(4);o=(0,random.randrange(10),random.randrange(2));s=random.randrange(1,16)
    p,q=go(t0,[],[o],s,99); r=tuple(o[i]+random.randrange(-3,4) for i in range(3))
    if (sum(r)-sum(o)-s)%2: continue
    a=go(t0+s,p,set(q)^{r},160,200); c['grows' if a is None else 'stays small']+=1
print('second error 1-15 ticks later within 3 cells',dict(c))
