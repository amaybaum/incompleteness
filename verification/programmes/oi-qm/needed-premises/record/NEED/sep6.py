import sys; src=open('NEED/plan5.py').read().split("if __name__")[0]; exec(src)
from fractions import Fraction
pre,no=('PX12','XX13','PP23'),(1,1,1); x,q=after(pre,no); print('notes',pre,no,'chance',q)
def best1(x,h,s,r):
    b=(abs(x @ D[h,s] @ x),'stop')
    if r:
        for k,(t,A) in acts.items():
            if h in t or len(t)>1: continue
            Y=A @ x; l=[best1((x+z*Y)/2,h,s,r-1) for z in(1,-1)]
            if l[0][0]+l[1][0]>b[0]+1e-12: b=(l[0][0]+l[1][0],(k,l[0][1],l[1][1]))
    return b
for h in range(3):
    for s in(1,-1): v,p=best1(x,h,s,2); print('half',h+1,'x+p' if s==1 else 'x-p',v/q,p)
S3=list(I.product((0,1),repeat=3)); names='XP'
print('means after the notes:')
for c in I.product((None,0,1),repeat=3):
    m=x @ op({i:(X,P)[k] for i,k in enumerate(c) if k is not None}) @ x/q
    if abs(m)>1e-9: print(' ',''.join('.' if k is None else names[k] for k in c),round(float(m),6),end=';')
asg=list(I.product((1,-1),repeat=6)); cs=list(I.product((None,0,1),repeat=3))
A=np.array([[np.prod([a[2*i+k] for i,k in enumerate(c) if k is not None]) for a in asg] for c in cs],float)
b=np.array([x @ op({i:(X,P)[k] for i,k in enumerate(c) if k is not None}) @ x/q for c in cs]); print('\ndistance from fixed digits (separate questions, no decisions)',nnls(A,b))
print('1+5*sqrt2/6 =',1+5*2**.5/6)
