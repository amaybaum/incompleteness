import re
from math import lcm
src=open('gen2.py').read().split("S=2; par")[0].replace('"""writes','"""')
exec(src)
from collections import Counter
D=Counter()
for u in range(32):
    for v in range(32):
        a,b=it(64|u<<7,64|v<<7,11)
        for p in(0,1):
            for c in(0,1):
                x,y=a|p<<2,b|c<<2; n=0; q=(x,y)
                while True:
                    q=(q[1],q[0]^tab[q[1]]);n+=1
                    if q==(x,y):break
                D[n]+=1
print(sorted(D.items())); L=1
for n in D:L=lcm(L,n)
print('common return',L)
