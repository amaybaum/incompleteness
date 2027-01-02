# one tick reading of a link digit under four laws, all cases
from itertools import product
def rounded(n): return ((n+1)//3)%2
def additive(n): return n%2
for name,f in(('rounded',rounded),('additive',additive)):
    # reader cell j: old digit p, number k of its five other neighbours that are on
    r={(p,k):(f(k)^p,f(k+1)^p) for p in(0,1) for k in range(6)}
    print(name,'known surroundings that read the digit: k in',[k for k in range(6) if r[0,k][0]!=r[0,k][1]])
    # unknown old digit: chances independent of digit; unknown even surroundings, known p: correlation
    from math import comb
    p1=[sum(comb(5,k)*f(k+d) for k in range(6)) for d in(0,1)]
    print('  even unknown surroundings, known old digit: chance of 1 given digit 0/1 = %d/32, %d/32'%tuple(p1))
# ring rule of SM 3.1: which cells can read the digit x_{i+1} that lays the link of i
for q in(2,3,5):
  for L in(5,6):
    R=lambda i,x:(i+2)%L if x[(i+1)%L]==0 else (i+1)%L
    F=lambda x,i:(x[(i-1)%L]+x[R(i,x)])%q
    full=[];
    for bg in product(range(q),repeat=2): # x_{i-1}, x_{i+2}; i=0
        vals=[]
        for d in range(q):
            x=[0]*L; x[L-1]=bg[0]; x[2]=bg[1]; x[1]=d; vals.append(F(x,0))
        if len(set(vals))==q: full.append(bg)
    print('ring q=%d L=%d: surroundings (x_-1,x_2) in which cell 0 shows the link digit x_1 completely: %d of %d; needs x_2=0: %s'%(q,L,len(full),q*q,all(b[1]==0 for b in full)))
    # clean for all other cells: does presence of known reader change others compared with formula? all current digits stay in old slice by the law
