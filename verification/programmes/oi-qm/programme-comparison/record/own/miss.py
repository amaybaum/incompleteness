import sys,itertools;sys.path.insert(0,'.')
from device import *
d=parse('steer.txt')[0]
for side in 'LR':
    for j in (0,5,10,15): print(side,j,sorted({(tuple(run(d,side,j,b[:2],b[2:])[0])) for b in itertools.product((0,1),repeat=4)}),len(set().union(*[set(run(d,side,j,b[:2],b[2:])[1][1:]) for b in itertools.product((0,1),repeat=4)])))
