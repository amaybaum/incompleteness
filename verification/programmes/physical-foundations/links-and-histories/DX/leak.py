# "Names and calls" (D2's law, calls.py imported read-only): no pair meets twice, records are kept.
import sys,io,contextlib
sys.path.insert(0,"../D2"); src=open("../D2/calls.py").read().split("def S(")[0]; exec(src)
from itertools import product
new=[100]
def meet(w,i,j):                       # contact as worded in calls.py
    w=list(w); new[0]+=1; r=w[i][1]^w[j][1]; h=w[i][2]^w[j][2]; w[i]=w[j]=(new[0],r,h,0); return tuple(w)
# bodies 0..3 here (fresh, r even), body 4 far away, never met any of them
def A(digits,a):                       # ask one of each couple, keep the record, join the two others
    w=tuple((i,digits[i],0,0) for i in range(5))
    w=meet(w,0,1); w=meet(w,2,3)
    w,x=ask(w,0,0); w,y=ask(w,2,0); w=meet(w,1,3)
    if a is not None: w,_=ask(w,4,a)   # the far choice (None: nothing done)
    w,z=ask(w,1,1); return x^y^z
def B(digits,a):                       # no asking before: 0-1, 2-3, 0-2, 1-3, 0-3
    w=tuple((i,digits[i],0,0) for i in range(5))
    for i,j in ((0,1),(2,3),(0,2),(1,3),(0,3)): w=meet(w,i,j)
    if a is not None: w,_=ask(w,4,a)
    w,z=ask(w,0,1); return z
for nm,f in (("A (records)",A),("B (closed loop)",B)):
    print(nm,"| chance that the reading is 1, far choice 0, 1, none:",[f"{sum(f(d,a) for d in product((0,1),repeat=5))}/32" for a in (0,1,None)])
