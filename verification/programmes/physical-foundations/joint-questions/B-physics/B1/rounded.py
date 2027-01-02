"""The rounded rule: a cell becomes f(s) - (its value two ticks before) mod 2, s = sum of its six neighbours, f(s)=(s+1)//3."""
from itertools import product
f=lambda s:((s+1)//3)%2
print('f mod 2 for s=0..6:',[f(s) for s in range(7)])
names={}
for r in range(5):
    t=tuple(f(r+k) for k in range(3)); print('four fixed neighbours with sum',r,': value for two inputs with sum 0,1,2 =',t,'comparison' if t in((0,1,0),(1,0,1)) else '-')
for m in range(3,7):
    hit=[r for r in range(7-m) if all(f(r+k)!=f(r+k+1) for k in range(m))]; print('parity of',m,'inputs in one contact: possible offsets',hit)
# one-way influence on a bond r-n: r listens to n iff the other five neighbours of r have sum 1 or 4
L=lambda s5:f(s5+1)!=f(s5)
c={}
for a in product((0,1),repeat=5):
    for b in product((0,1),repeat=5):
        k=(L(sum(a)),L(sum(b))); c[k]=c.get(k,0)+1
print('bond: (first listens, second listens): count of 1024',c)
# a single reading without kick: reader has one 1 among its other five, the cell read has other neighbours summing to 0,2,3,5
# two contacts on one target: t -> t + a -> t + a + b: comparison kept, if the target listens twice
print('comparison in two contacts:',all((t^f(1+a)^f(1+b))==(t^a^b) for t in(0,1) for a in(0,1) for b in(0,1)))
