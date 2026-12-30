"""Two labels carried by one linked pair and one plain digit. Exact fractions. Link of strength t: the answers obey A+B = a*b with chance (1+t)/2 for every pair of settings; S = 4t."""
import itertools
from fractions import Fraction as F
def run(t):
    al=be=F(0); joint={}   # joint[(b,m,B)][parity]
    for x0,x1,A,ok in itertools.product((0,1),repeat=4):
        w=F(1,8)*((1+t)/2 if ok else (1-t)/2); a=(x0+x1)%2; m=(x0+A)%2
        for b in (0,1):
            B=(A+a*b+(1-ok))%2; g=(m+B)%2
            if b==0: al+=w*(1 if g==x0 else -1)
            else: be+=w*(1 if g==x1 else -1)
            joint.setdefault((b,m,B),[F(0),F(0)])[a]+=w
    dl=max(sum(abs(v[0]-v[1]) for k,v in joint.items() if k[0]==b) for b in (0,1))
    return al,be,dl
for t in (F(1,2),F(5,8),F(70,99),F(17,24),F(1)):
    a,b,d=run(t); print(f'S={float(4*t):.4f}: alpha={float(a):.4f} beta={float(b):.4f} parity readable delta={d}; sum={float(a+b):.4f}; squares={float(a*a+b*b):.4f} against 1+delta={float(1+d)}')
