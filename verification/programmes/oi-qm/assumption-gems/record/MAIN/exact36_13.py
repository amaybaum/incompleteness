# exact world, S = 36/13: shared cause that leans A's answers; the second note keeps its chances with each of A's answers (tables from strong_lp.py, 4)
import sys; sys.path.insert(0,"MAIN")
from fractions import Fraction as F
from itertools import product
from lean_cause import test,turn
R=(1,-1); h=F(1,2); q=F(1,4)
def W(w,q0,q1,g): return (w,(q0,q1),dict(zip(product(R,repeat=4),map(F,g))))
ppp,mpp,mmm,ppm,mmp,pmp=(1,1,1),(-1,1,1),(-1,-1,-1),(1,1,-1),(-1,-1,1),(1,-1,1)
L=[W(F(4,13),{ppp:q,mpp:q,mmm:h},{ppm:h,mmp:h},[-1,-1,-1,-1,-1,1,1,1,-1,1,1,1,-1,1,"1/4","-3/4"]),
   W(F(4,13),{ppp:h,mmm:h},{ppm:h,pmp:q,mmp:q},[1,1,-1,1,"-1/2","-3/4",-1,1,-1,-1,-1,-1,1,1,-1,1]),
   W(F(2,13),{ppp:q,ppm:q,mmm:h},{ppm:h,mmp:q,mmm:q},[1,1,1,1,1,1,1,-1,-1,1,1,1,1,-1,1,1]),
   W(F(3,26),{ppp:h,mmm:h},{ppm:h,pmp:h},[1,1,-1,1,1,1,-1,1,-1,-1,1,-1,1,1,-1,-1]),
   W(F(3,26),{mpp:h,mmm:h},{ppm:h,mmp:h},[1,-1,-1,-1,-1,1,1,1,-1,1,-1,1,-1,"1/3",-1,1])]
print("weights",sum(l[0] for l in L)); print([str(z) for z in test(turn(L))])
