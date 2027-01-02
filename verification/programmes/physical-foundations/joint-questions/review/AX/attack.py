from itertools import product,combinations
from fractions import Fraction as F
# 1. more than three questions
def full(S,k): return all(len({(p[i],p[j]) for p in S})==4 for i,j in combinations(range(k),2))
P4=list(product((1,-1),repeat=4)); print('4 questions, 4 patterns, pair-full sets:',sum(full(S,4) for S in combinations(P4,4)))
L=[(a,b,a^b) for a in range(1,8) for b in range(a+1,8) if a^b>b]
pt=[]
for p in product((1,-1),repeat=7):
    if all(p[a-1]*p[b-1]*p[c-1]==-1 for a,b,c in L): pt.append(p)
print('7 questions, odd on 7 lines:',len(pt),'patterns, pair-full',full(pt,7),'sums',sorted({sum(p) for p in pt}))
# 2. W is a quantum pair with Y renamed on one carrier: flip YY
def rho(xx,yy,z,zz): # basis 00,01,10,11; real
    a=F(1)+2*z+zz; d=F(1)-2*z+zz; b=F(1)-zz
    return [x/4 for x in(a,b,d,xx-yy,xx+yy)]   # diag 00, 01=10, 11; corner 00-11, corner 01-10
def pos(r): a,b,d,c,e=r; return min(a,b,d)>=0 and a*d>=c*c and b>=abs(e)
h=F(1,2)
print('W quantum?',pos(rho(h,-h,h,0)),' W with Y renamed on one carrier quantum?',pos(rho(h,h,h,0)),rho(h,h,h,0))
# 3. W against V, own count; and mirrored W against V
def least(s,t):
    odd=[(a,b,-a*b) for a in(1,-1) for b in(1,-1)]
    return min(sum(((1,)+p)[i]*((1,)+q)[j]*s.get((i,j),0)*t.get((i,j),0) for i in range(4) for j in range(4)) for p in odd for q in odd)/F(16)
W={(0,0):1,(0,3):h,(3,0):h,(1,1):h,(2,2):-h}; Wm=dict(W); Wm[2,2]=h
V={(0,0):1,(0,3):F(3,5),(3,0):F(3,5),(1,1):F(-4,5),(2,2):F(4,5),(3,3):1}; Vm=dict(V); Vm[2,2]=-V[2,2]
print('least chance W,V',least(W,V),' W,Vmirror',least(W,Vm),' Wmirror,V',least(Wm,V),' W,W',least(W,W))
# 4. joint reading of X,Z beyond |x|+|z|=1 when y != 0
pts=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1),(F(3,5),F(1,2),F(3,5))]; g=F(1,2)
print('joint X,Z reading at (.6,.5,.6), least',min(1+a*x+b*z+a*b*g*y for x,y,z in pts for a in(1,-1) for b in(1,-1)),' norm',sum(c*c for c in pts[-1]))
