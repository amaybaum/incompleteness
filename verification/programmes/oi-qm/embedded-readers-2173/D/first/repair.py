import runpy
from itertools import product
from random import Random
s=runpy.run_path('screen.py')
for v in [32,48,144,160,176]:
    rows=[i for i in range(1,256) if not s['dot'](v,i)]
    d={}
    r=Random(0)
    for j in range(300):
        p=r.sample(rows,3)
        z=[s['project'](p,x) for x in s['H']]
        if len(set(z))!=8:
            continue
        for group in product(*([m for m in range(16) if z[m]==n] for n in range(8))):
            i=sum(1<<b for b in group)
            if i^65535 in d:
                break
            d[i]=p
        else:
            continue
        print(v, j, i, p,d[i^65535])
        break
    else:
        print('miss',v)
