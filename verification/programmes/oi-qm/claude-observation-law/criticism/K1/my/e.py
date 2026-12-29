import sys; sys.path.insert(0,'my')
src=open('my/c.py').read(); s=src.index('# 2.'); e=src.index('rule linear') if 'rule linear' in src else src.index('for q,n,nm,G in')
import numpy as np, itertools, math
exec(src[s:e])
for q in (3,5,7):
    for nm,vals in (('known 0',[(0,0,0)]),('all/sampled known values',list(itertools.product(range(q),repeat=3))[::max(1,q**3//27)])):
        m=[cell(q,4,lambda s:s//2,6,'c',list(v))[2:] for v in vals]
        print('half-sum ring 4 q',q,nm,'n',len(vals),'excess',round(min(x for x,_ in m),3),round(max(y for _,y in m),3),'largest in bits',round(max(y for _,y in m)*math.log2(q),3))
