from field import *
from probe import hist,c
H=field([45],[],lambda h:0,range(0,70),95)
R=hist([31],[],70)
for t in range(38,56):
    print(t,''.join('.#'[H[t][z]] for z in range(-14,15)),''.join('.#'[R[t][c+z]] for z in range(-14,15)))
