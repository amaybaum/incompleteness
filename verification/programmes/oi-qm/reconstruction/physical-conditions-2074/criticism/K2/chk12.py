# register world with exact integers/fractions: state=(M,M'), T swaps, turns act on M only
from fractions import Fraction as F
import numpy as np
one=lambda a,b:np.outer([1,*a],[1,*b]); mm=one((0,0,0),(0,0,0))
Rz=np.array([[1,0,0,0],[0,0,-1,0],[0,1,0,0],[0,0,0,1]])
turn1=lambda s:(Rz@s[0],s[1]); T=lambda s:(s[1],s[0])
a,b,c=(1,0,0),(0,0,1),(0,1,0)
s=T((one(a,b),mm)); r=T((one(c,b),mm))
print("equal local statistics:",(s[0]==r[0]).all()," later difference after T:",(T(s)[0]!=T(r)[0]).any()," turn leaves M' alone:",(turn1(s)[1]==s[1]).all()," T^2=1:",(T(T(s))[0]==s[0]).all())
