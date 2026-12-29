import random
from fractions import Fraction as F
random.seed(1)
def H(v,c): return [ (v[z&~(1<<c)]+(v[z|(1<<c)] if not z>>c&1 else -v[z|(1<<c)])) for z in range(8)]
best=None
for w in range(400):
    word=[('H',random.randrange(3)) if random.random()<.6 else ('T',random.randrange(3)) for _ in range(random.choice((4,5,6,7,8)))]
    v=[0]*8; v[0]=1; h=0; ds=[]
    for r in range(12):
        for k,c in word:
            if k=='H': v=H(v,c); h+=1
            else: v=[v[z^(1<<c)] if all(z>>j&1 for j in range(3) if j!=c) else v[z] for z in range(8)]
        ds.append(F(sum(v[z]**2 for z in range(8) if z&1),2**h).denominator)
    if best is None or ds[-1]>best[0]: best=(ds[-1],word,ds)
print("same word repeated 1..12 times, denominators of one chance",best[2],"word",best[1])
