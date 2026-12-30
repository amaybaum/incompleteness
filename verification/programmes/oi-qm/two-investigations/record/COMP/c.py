# inequality: all deterministic local strategies, and best possible value with noise; gbit and qubit controls
from itertools import product
print(max(a*G+b*H-1-a*b*G*H for a,b,G,H in product((-1,1),repeat=4)),'= max of aG+bH-1-abGH (0 wanted)')
# exact LP-free check: G,H deterministic functions of label (a,b): delta=|E[GH|even]-E[GH|odd]|/2
w=-9
for f in product(product((-1,1),repeat=2),repeat=4):
  L=dict(zip(product((-1,1),repeat=2),f)); al=sum(a*L[a,b][0] for a,b in L)/4; be=sum(b*L[a,b][1] for a,b in L)/4
  e=sum(L[a,b][0]*L[a,b][1]*(a*b) for a,b in L)/4; w=max(w,al+be-1-abs(e))
print('worst alpha+beta-1-|parity score| over 256 readers',w)
