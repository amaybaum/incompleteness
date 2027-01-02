"""A wave that steers one indivisible lump. Exact counts with ten-step digits (0.05, 0.15, ... 0.95)."""
from fractions import Fraction as Q
from itertools import product
D=[Q(2*i+1,20) for i in range(10)]; av=lambda L:sum(L,Q(0))/len(L)
AX=dict(X=(1,0,0),Y=(0,1,0),Z=(0,0,1)); dot=lambda u,v:sum((Q(a)*b for a,b in zip(u,v)),Q(0))
six={(k,s):tuple(s*c for c in v) for k,v in AX.items() for s in(1,-1)}
ans=lambda w,q,d:1 if d<(1+dot(w,q))/2 else -1              # lump follows the share; d = its place in the wave
# 1. divided body: half of the wave goes to an X-catcher, half to a Z-catcher; the lump is in one of them
both=none=0; table={}
for (k,s),w in six.items():
    shares=[('X',1,(1+w[0])/Q(4)),('X',-1,(1-w[0])/Q(4)),('Z',1,(1+w[2])/Q(4)),('Z',-1,(1-w[2])/Q(4))]
    for i in range(40):
        d=Q(2*i+1,80); c=Q(0); hit=[]
        for n,t,p in shares:
            if c<=d<c+p: hit.append((n,t))
            c+=p
        both+=len(hit)>1; none+=len(hit)==0
        for h in hit: table[(k,s),h]=table.get(((k,s),h),0)+Q(1,40)
print('divided body: runs with two answers',both,', with none',none)
f=lambda h:[sum(table.get(((k,s),h),0) for s in(1,-1)) for k in 'XYZ']
print('  sums over the two signs for prepared X, Y, Z (equal = mark unread):',{h:[str(x) for x in f(h)] for h in product('XZ',(1,-1))})
# 2. the mark = wave. digit unknown / known
for name,Ds in (('unknown',D),('known, 0.95',[D[-1]])):
    print('place of the lump',name,': chance of X=+ after X, Y, Z (sign random):',[str(av([Q(ans(six[k,s],AX['X'],d)==1) for s in(1,-1) for d in Ds])) for k in 'XYZ'])
# 3. copies of the wave, each with its own lump (made by mixing with a strong wave): three bodies, asked X, Y, Z
for rep in (1,2,3,5):                                         # chances only: letter asked rep times
    err=Q(0)
    for used in 'XYZ':                                       # the used letter always agrees with itself; each other agrees with chance 2^(1-rep)
        p=Q(2)/2**rep; err+=p*p*Q(1,3)/3
    print('copies per question',rep,': error of naming an unused question',err)
# 4. wave on the pair, each body one lump; whoever is asked first reshapes the wave of the other
A=dict(a0=(0,0,1),a1=(1,0,0)); B=dict(b0=(Q(3,5),0,Q(4,5)),b1=(-Q(3,5),0,Q(4,5)))
neg=lambda u,s:tuple(s*c for c in u)
def run(a,b,d,e,first):                                       # link: equal answers for X and Z, opposite for Y; all settings have y=0
    if first=='A': r=1 if d<Q(1,2) else -1; return r,ans(neg(a,r),b,e)
    r=1 if e<Q(1,2) else -1; return ans(neg(b,r),a,d),r
for fst in 'AB':
    E={(x,y):av([Q(p*q) for d in D for e in D for p,q in [run(A[x],B[y],d,e,fst)]]) for x in A for y in B}
    print('pair wave,',fst,'first: S =',E['a0','b0']+E['a0','b1']+E['a1','b0']-E['a1','b1'])
print('  B answers + for A asking a0, a1 (digits unknown):',[str(av([Q(run(A[x],B['b0'],d,e,'A')[1]==1) for d in D for e in D])) for x in A],
      '; B\'s digit known, 0.85:',[str(av([Q(run(A[x],B['b0'],d,Q(17,20),'A')[1]==1) for d in D])) for x in A])
print('  share of single runs in which the order matters:',av([Q(run(A[x],B[y],d,e,'A')!=run(A[x],B[y],d,e,'B')) for x in A for y in B for d in D for e in D]))
# 5. each body its own contents, pairs linked by a common past, exact far agreement in X, Y, Z; odd near comparison; both pairs alike
low=min(Q(sum(x*y!=z for x,y,z in zip(u,v,o))) for u in product((1,-1),repeat=3) for v in product((1,-1),repeat=3) if u[0]*u[1]*u[2]==v[0]*v[1]*v[2] for o in product((1,-1),repeat=3) if o[0]*o[1]*o[2]==-1)
print('own contents after swapping: wrong comparisons per run, like products: at least',low)
# with two comparisons only
print('  XX and ZZ alone: errors',min(sum((u[0]*v[0]!=s)+(u[1]*v[1]!=t) for s,t in [(u[0]*v[0],u[1]*v[1])]) for u in product((1,-1),repeat=2) for v in product((1,-1),repeat=2)))
