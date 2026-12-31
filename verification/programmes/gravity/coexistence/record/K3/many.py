# lamp A: random groups of k flips at once in a 5x5x9 box; and a train of single flips; independent python program
from lampper import *
import random
from collections import Counter
rng=random.Random(4)
def st(t):
    P,C=map(set,LAMPS['A'])
    for _ in range(t): P,C=step3(P,C)
    return P,C
def cut(S,R): return {c for c in S if abs(c[2])<=R}
def alive(P,C,T,W=6):
    for t in range(T): P,C=step3(cut(P,W+T-t+4),cut(C,W+T-t+4))
    return any(abs(c[2])<=W for c in P|C)
if __name__=="__main__":
  base=[st(40+i) for i in range(6)]
  for k in (1,2,5,20):
      off=0;N=120
      for i in range(N):
          P,C=base[i%6];P=set(P);C=set(C)
          for _ in range(k): (P if rng.random()<.5 else C).symmetric_difference_update({(rng.randint(-1,3),rng.randint(-1,3),rng.randint(-4,4))})
          off+=not alive(P,C,80)
      print('lamp A,',k,'random flips at once:',N,'cases, switched off',off)
