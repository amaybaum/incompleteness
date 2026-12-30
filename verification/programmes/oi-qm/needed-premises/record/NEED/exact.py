# exact arithmetic in a + b*sqrt2 for the two plans, and the certainties used for P7
from fractions import Fraction as F
import itertools as I
class R:
    def __init__(s,a,b=0): s.a,s.b=F(a),F(b)
    def __add__(s,o): return R(s.a+o.a,s.b+o.b)
    def __mul__(s,o): return R(s.a*o.a+2*s.b*o.b,s.a*o.b+s.b*o.a)
    def inv(s): n=s.a**2-2*s.b**2; return R(s.a/n,-s.b/n)
    def __repr__(s): return f'{s.a}+{s.b}*sqrt2'
X=[[1,0],[0,-1]];P=[[0,1],[1,0]];E=[[1,0],[0,1]]
def kr(A,B): return [[a*b for a in r for b in q] for r in A for q in B]
def op(w):
    m=[[1]]
    for c in w: m=kr(m,{'X':X,'P':P,'.':E}[c])
    return [[R(v) for v in r] for r in m]
def mm(A,B): return [[sum((A[i][k]*B[k][j] for k in range(len(B)) if (A[i][k].a or A[i][k].b)),R(0)) for j in range(len(B))] for i in range(len(A))]
def lin(A,B,c): return [[x+y*c for x,y in zip(r,q)] for r,q in zip(A,B)]
def tr(A): return sum((A[i][i] for i in range(len(A))),R(0))
def rho(n):
    h=R(0,F(1,2)); m=[[R(1)]]
    s=[[(R(E[i][j])+R(X[i][j]+P[i][j])*h)*R(F(1,2)) for j in(0,1)] for i in(0,1)]
    for _ in range(n): m=[[a*b for a in r for b in q] for r in m for q in s]
    return m
def do(r,w,z): Q=lin(op('.'*len(w)),op(w),R(z)); Q=[[v*R(F(1,2)) for v in q] for q in Q]; return mm(mm(Q,r),Q)
def mean(r,w): return tr(mm(op(w),r))
r=rho(3)
for w in('PX.','X.X','.PP'): r=do(r,w,1)
q=tr(r); v=[mean(r,w)*q.inv() for w in('X.P','P.P','XXX','PXX')]
print('six acts: chance of notes',q,'means',v,'sum',v[0]+v[1]+v[2]+v[3]*R(-1))
r=rho(3)
for w in('XX.','P.P'): r=do(r,w,1)
q=tr(r); t=R(0)   # half 3 against XP12 and then, by its note, X1 or PX12
for s in(1,-1):
    for z in(1,-1):
        best=[]
        for w in('X..','PX.'):
            u=do(r,'XP.',z); a=(mean3:=None)
            g=R(0)
            for y in(1,-1):
                f=do(u,w,y); e=(mean(f,'..X')+mean(f,'..P')*R(s))*q.inv(); e=e if e.a+e.b*F(14142,10000)>0 else e*R(-1); g=g+e
            best.append(g)
        t=t+max(best,key=lambda e:float(e.a)+float(e.b)*2**.5)
print('five acts: chance of notes',q,'sum',t)
import random
bad=0
for a,b,c,d in I.product((1,-1),repeat=4):
    r=rho(2)
    for w,z in(('XX',a),('PP',b),('XP',c),('PX',d)): r=do(r,w,z)
    if (tr(r).a or tr(r).b) and a*b*c*d!=-1: bad+=1
print('XX,PP,XP,PX with product +1 possible:',bad)
for a,b,d in I.product((1,-1),repeat=3):
    for c in(1,-1):
        r=rho(2)
        for w,z in(('P.',a),('.X',b),('XP',c),('PX',d)): r=do(r,w,z)
        if (tr(r).a or tr(r).b) and d!=a*b: bad+=1
print('P1,X2,XP,PX with wrong PX possible:',bad)
