"""Partner tests in all six orders of the last full comparison (after the critic IC): world J and world P with opposite twists.  Samples."""
import sys; sys.dont_write_bytecode=True
from battery import *
X4=((X,1),)*4; link=[c(0,1,X),c(0,1,Y),c(0,1,Z),c(2,3,X),c(2,3,Y),c(2,3,Z)]
def tests(w,o):
    f=0
    for tu in (0,1):
        for k in range(3):
            a,g=((k,1),({X:Y,Y:X,Z:Z}[k],-1 if k==Y else 1))[tu]
            f+=(1-mean(law(w,X4,link+[t(0)]*tu+[c(0,2,m) for m in o]+[s(1,a),s(3,k)],lambda r:r[6+o.index(k)]*r[9]*r[10]*r[a]*r[3+k]*g)))/2
    return f
for n,R in (('J',1),('P with opposite twists',0)):
    w=worldP(-1,R,600); print('world',n,': sum of six failures; partners made in the order XYZ, last comparison read in the order',", ".join("%s %.2f"%("".join("XYZ"[k] for k in o),tests(w,o)) for o in I.permutations(range(3))))
