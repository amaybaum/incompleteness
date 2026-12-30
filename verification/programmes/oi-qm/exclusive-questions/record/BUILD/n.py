import itertools
from fractions import Fraction as Fr
# q=2 cubic rounded: chance that some neighbour of r has the five other neighbours summing to 1 mod 3
E=[(0,1),(0,-1),(1,1),(1,-1),(2,1),(2,-1)]
pairs=[(i,j) for i in range(6) for j in range(i) if E[i][0]!=E[j][0]]
tot=Fr(0)
for b in itertools.product((0,1),repeat=12):
    h=[0]*6
    for (i,j),v in zip(pairs,b): h[i]+=v;h[j]+=v
    no=Fr(1)
    for v in h: no*= Fr(sum((v+z)%3!=1 for z in(0,1)),2)
    tot+=1-no
print('q=2: size of outside set for x at time 1 / all =',tot/2**13,float(tot/2**13),'> 1/4')
# rounded law, room: one outside cell, everything else record; facts with q^2 equal values
def go(N,q,T):
    Z=list(itertools.product(range(q),repeat=2*(N-1)));facts={}
    f0=lambda u,b:tuple(((4*u[i]+u[i-1]+u[(i+1)%N]+1)//3-b[i])%q for i in range(N))
    for o in itertools.product(range(q),repeat=2):
        st=[((o[0],)+z[:N-1],(o[1],)+z[N-1:]) for z in Z];s0=st
        for t in range(1,T+1):
            st=[(f0(u,b),u) for u,b in st]
            for m in range(2**(N-1)):
                par=list(range(len(Z)))
                def f(a):
                    while par[a]!=a:par[a]=par[par[a]];a=par[a]
                    return a
                for s in(0,1):
                    d={}
                    for k,(u,b) in enumerate(st):
                        key=tuple((u[i],b[i]) for i in range(N) if(m>>i&1)==s)
                        if key in d:par[f(k)]=f(d[key])
                        else:d[key]=k
                lab=tuple(f(k) for k in range(len(Z)))
                n=len(set(lab))
                if n>1:
                    ren={};lab=tuple(ren.setdefault(v,len(ren)) for v in lab)
                    facts.setdefault(lab,(n,o,t,m))
            if st==s0:break
    mx=max((v[0] for v in facts.values()),default=1)
    two=[k for k,v in facts.items() if v[0]==mx]
    # pairs of facts that together have more than q^2 values: excluded for every start
    ex=[(a,b) for i,a in enumerate(two) for b in two[:i] if len(set(zip(a,b)))>q*q]
    print('rounded',N,'x1x1 q',q,'most values of a fact',mx,'(bound',q*q,') number',len(two),'pairs excluded by counting',len(ex))
    if ex:
        a,b=ex[0];print('   e.g. facts',facts[a],facts[b],'together',len(set(zip(a,b))),'values')
        if N==3:print('   questions as functions of (now2,now3,before2,before3):',a,b)
    # single digits
    D=2*(N-1)
    print('   single record digits that are facts for some start:',[i for i in range(D) if any(all(len({Z[k][i] for k in range(len(Z)) if l[k]==c})==1 for c in set(l)) for l in facts)])
go(3,2,60);go(4,2,60);go(3,3,40)
