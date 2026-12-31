from line import *
from collections import Counter
import itertools
def seq(S,sg,pad):   # list of symbols, front first ; infinite zeros outside
    return S
def word(R,lo,hi): return [int(u in R) for u in range(hi,lo-1,-2)]
def rel(x,y):
    "smallest description: y=x, one insertion, one deletion, one substitution, ins+del"
    if x==y: return '='
    n=len(x)
    # strip common prefix/suffix with shifts
    def cp(a,b):
        k=0
        while k<len(a) and k<len(b) and a[k]==b[k]: k+=1
        return k
    pre=cp(x,y)
    for name,dx,dy in(('ins',0,1),('del',1,0)):
        if x[pre+dx:n-dy]==y[pre+dy:n-dx]: return name
    # general: x = P a S.., y = P b S with |a|=p,|b|=q minimal p+q ; tails equal up to the shift
    best=None
    for p in range(6):
        for q in range(6):
            for back in range(3):
                k=pre-back
                if k<0: continue
                if x[k+p:n-q]==y[k+q:n-p] :
                    c=(p+q,p,q); best=c if best is None or c<best else best
    return best
cnt=Counter()
W=8
def run(P,C,z,s):
    P2,C2=set(P),set(C)
    (C2 if s else P2).symmetric_difference_update({z})
    a=final(P,C,0);b=final(P2,C2,0)
    out=[]
    for d in(0,1):
        A=a[d];B=b[d]
        lo,hi=-60,60
        if d==0: x,y=word(A,lo,hi),word(B,lo,hi)
        else: x,y=[int(v in A) for v in range(lo,hi+1,2)],[int(v in B) for v in range(lo,hi+1,2)]
        out.append((rel(x,y),len(B)-len(A)))
    return out
random.seed(1)
# exhaustive: zigzag rows of length m: slice0 at odd z, slice1 at even z
m=10
for bits in itertools.product((0,1),repeat=m):
    P={i for i in range(m) if i%2 and bits[i]};C={i for i in range(m) if i%2==0 and bits[i]}
    for z in range(-2,m+2):
        o=run(P,C,z,z%2==0); cnt[o[0]]+=1; cnt['L',o[1]]+=1
for k,v in sorted(cnt.items(),key=str): print(k,v)
