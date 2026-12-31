"""Finite spot checks of independent-paper predictions, stdlib only."""
from math import sqrt, sin, cos, log2
from itertools import product
signs = (-1, 1)
def entropy(p):
    return -p*log2(p) - (1-p)*log2(1-p)
def check(x, y):
    assert abs(x-y)<1e-12, (x, y)
for phi in (0.001, 0.23, 0.71):
    q, delta = cos(phi), sin(phi)
    for mode in ('wired', 'control', 'reversed'):
        parity = {(p,r):[0.,0.,0.] for p,r in product(signs,repeat=2)}
        score = corr = 0
        for u,v,r,w in product(signs,repeat=4):
            drive = {'wired':r, 'control':w, 'reversed':-r}[mode]
            z, x = u/sqrt(2), v/sqrt(2)
            def rotate(a,b,d):
                return a*q-b*d*delta, b*q+a*d*delta
            s,t = rotate(z,x,drive)
            corr += r*(-x*s+z*t)/16
            for j,k in enumerate((1,s,t)):
                parity[u*v,r][j] += k/8
            if mode != 'control':
                s,t = rotate(s,t,-drive)
            score += ((1+u*s)+(1+v*t))/64
        for r in signs:
            for a,b in zip(parity[1,r],parity[-1,r]):
                check(a,b)
        check(corr,{'wired':delta, 'control':0, 'reversed':-delta}[mode])
        check(score, (1+(q if mode=='control' else 1)/sqrt(2))/2)
        print(phi,mode,format(corr,'.10f'),format(score,'.10f'))
print('BSC bits',1-entropy(0.5005))
