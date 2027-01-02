"""IC, part 3: J's partner tests by order, straight and turned (few runs; a failure of 1/2 can't be missed)."""
import re,itertools as I,numpy as np
src=open(__file__.replace('own3','own2')).read().split("M=2500")[0]; exec(src); X,Y,Z=0,1,2
for tu in (0,1):
    for o in I.permutations(range(3)):
        f=np.zeros(3); N=60
        for _ in range(N):
            k=_%3; w=J([(X,1)]*4); a=[w.two(0,1,q) for q in range(3)]; b=[w.two(2,3,q) for q in range(3)]
            if tu: w.turn(0)
            c={q:w.two(0,2,q) for q in o}; l,g=((k,1),({0:1,1:0,2:2}[k],-1 if k==1 else 1))[tu]
            f[k]+=c[k]!=a[l]*w.one(1,l)*g*b[k]*w.one(3,k)
        print('turned' if tu else 'straight','order',''.join('XYZ'[q] for q in o),'failures X,Y,Z of 20 each:',f.astype(int))
