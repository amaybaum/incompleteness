# S3: GHZ with parts S transposed, contracted with a projector on phi=|01>+|10> (one part transposed if s=+1). Remaining cell must be >=0.
import itertools
from fractions import Fraction as F
B=(0,1)
def ghz(S):
    M={}
    for i in B:
        for j in B:
            r=[i]*3;c=[j]*3
            for k in S: r[k],c[k]=c[k],r[k]
            M[tuple(r),tuple(c)]=F(1,2)
    return M
def phis():
    for v in itertools.product((-1,0,1),repeat=4):
        if any(v): yield dict(zip(itertools.product(B,B),v))
def neg(S,i,j,s):
    k=3-i-j; M=ghz(S)
    for ph in phis():
        R=[[0,0],[0,0]]
        for (r,c),v in M.items():
            a,b=(c[i],c[j]),(r[i],r[j])         # Tr(M E)=sum M_rc E_cr
            if s: a,b=(b[0],a[1]),(a[0],b[1])
            R[r[k]][c[k]]+=v*ph[a]*ph[b]
        if R[0][0]<0 or R[1][1]<0 or R[0][0]*R[1][1]-R[0][1]*R[1][0]<0: return True
    return False
for s in (0,1):
    good=[S for n in range(4) for S in itertools.combinations(range(3),n) if not any(neg(S,i,j,s) for i,j in ((0,1),(0,2),(1,2)))]
    print("pair effects", "transposed" if s else "ordinary","-> admissible S:",good)
