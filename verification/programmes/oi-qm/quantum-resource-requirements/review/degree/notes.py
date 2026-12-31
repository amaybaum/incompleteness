"""Exact finite controls for the two additions concerning ACCESS."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations, permutations
from time import process_time
start=process_time()

def pairs(d,s):
    return [(i,i^s) for i in range(d) if i<(i^s)]

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def cosets_and_single_choice():
    # Full d=8 sign prior. First project onto the two cosets of span(1,2).
    d=8
    for x in product((-1,1),repeat=d):
        for h in [0,4]:
            p=sum(Q(x[i]**2,d) for i in range(h,h+4))
            assert p==Q(1,2)
            for s in (1,2):
                nums=[(Q((x[i]+z*x[j])**2,2*d),z*x[i]*x[j])
                      for i,j in pairs(d,s) if h<=i<h+4 for z in (-1,1)]
                assert sum(m for m,g in nums)==sum(m*g for m,g in nums)==p
    # For a single shift a classical early matching measurement leaks one bit.
    for i,j in pairs(d,1):
        for z in (-1,1):
            probs=Counter(Q((x[i]+z*x[j])**2,2*d) for x in product((-1,1),repeat=d))
            assert probs==Counter({Q(0):128,Q(1,4):128})
    print('coset projection on d=8, score one, TV to product zero')
    print('single shift, each label likelihood 0 or 2 equiprobably under prior')

def two_kraus(pi):
    d=8
    b=1-max(pi.values())
    assert sum(pi.values())==1 and b>0
    score=tv=chi=Q(0)
    marg=Counter()
    for x in product((-1,1),repeat=d):
        for h in (-1,1):
            # K=(4I+hX_1)/sqrt(34), where X_1 translates by the first unit.
            y=[4*x[i]+h*x[i^1] for i in range(d)]
            p=Q(dot(y,y),34*d)
            marg[h]+=p/(2**d)
            tv+=abs(p-Q(1,2))/(2*2**d)
            chi+=2*(p-Q(1,2))**2/(2**d)
            for s,w in pi.items():
                nums=[(Q((y[i]+z*y[j])**2,68*d),z*x[i]*x[j]) for i,j in pairs(d,s) for z in (-1,1)]
                assert sum(m for m,g in nums)==p
                score+=w*sum(m*g for m,g in nums)/(2**d)
    assert list(marg.values())==[Q(1,2),Q(1,2)]
    assert score==1-(1-pi[1])/17
    assert score**2<=1-b*Q(1,17)
    assert 0<tv**2<=(1-score**2)/b
    assert 0<chi<=min(Q(2*(d-1),d),4*(1-score**2)/b)
    print('d=8 weights',*(str(w) for w in pi.values()),'b',b,'signed score',score,'note TV',tv,'chi^2',chi)

def determinant(M,indices):
    out=0
    for perm in permutations(indices):
        prod=1
        for i,j in zip(indices,perm):
            prod*=M[i][j]
        flips=sum(t>u for t,u in combinations(perm,2))
        out+=(-1)**flips*prod
    return out

def canonical(u):
    return tuple(next(a for a in u if a)*b for b in u)

def equality_rays():
    T=range(4)
    rays=[u for u in product((-1,0,1),repeat=4) if u.count(0)==1 and canonical(u)==u]
    assert len(rays)==16
    choices=[[None]+[(i,j,z) for i,j in pairs(4,s) for z in (-1,1)] for s in (1,2,3)]
    result={}
    count=0
    for options in product(*choices):
        count+=1
        M=[[2*int(i==j) for i in T] for j in T]
        for item in options:
            if item:
                i,j,z=item
                M[i][j]=M[j][i]=-z
        minors={I:determinant(M,I) for n in range(1,5) for I in combinations(T,n)}
        assert min(minors.values())>=0
        if minors[tuple(T)]==0:
            assert all(options) and max(v for I,v in minors.items() if len(I)==3)>0
            ker=[u for u in rays if not any(dot(v,u) for v in M)]
            assert len(ker)==1 and ker[0] not in result
            u=ker[0]
            assert all(u[i]*u[j]==z for i,j,z in options)
            result[u]=options
    assert count==125 and len(result)==16
    print('signed adjacency comparison all',count,'profiles including refusals, singular',len(result),'unique kernel rays')
    return result

def rank_fractional(rows):
    pivot={}
    for row in rows:
        v=[Q(u) for u in row]
        for i in range(len(v)):
            if not v[i]: continue
            if i not in pivot:
                pivot[i]=[u/v[i] for u in v]
                break
            v=[a-v[i]*b for a,b in zip(v,pivot[i])]
    return len(pivot)

def affine_certificate(actions):
    rays=list(actions)
    T=range(4)
    # Each row represents an affine functional of the sixteen weights, ending in its constant.
    constraints=[[Q(u[i]*u[j],3) for u in rays]+[-int(i==j)] for i in T for j in T if i<=j]
    base=rank_fractional(constraints)
    assert base==10
    goals=[]
    for x in product((-1,1),repeat=4):
        for o in T:
            agree=canonical(tuple(x[i] if i!=o else 0 for i in T))
            # C_o = sum correct mass across three incident edges, C'_o across complements.
            for incident in [True,False]:
                row=[]
                for u in rays:
                    num=sum(((o in (i,j))==incident) and (x[i]*x[j]==z) for i,j,z in actions[u])
                    cp=Q(num*dot(x,u)**2,12)
                    row.append(int(u==agree)+(1 if incident else -1)*Q(3,4)*cp)
                const=-Q(1,16)-Q(3,4)*Q(3,2) if incident else -Q(7,16)+Q(3,4)*Q(3,2)
                goals.append(row+[const])
    assert len(goals)==128
    assert rank_fractional(constraints+goals)==base
    print('all',len(goals),'coefficient identities in span of',base,'POVM affine constraints')

def constructions(actions):
    B=[(0,1,1,1),(1,0,-1,1),(1,1,0,-1),(1,-1,1,0)]
    assert all(dot(u,v)==3*int(u==v) for u in B for v in B)
    weights4={canonical(u):Q(1) for u in B}
    weights16={u:Q(1,4) for u in actions}
    for weights,target in [(weights4,Q(5,12)),(weights16,Q(1,6))]:
        assert all(sum(c*u[i]*u[j]/3 for u,c in weights.items())==int(i==j)
                   for i in range(4) for j in range(4))
        for x in product((-1,1),repeat=4):
            for s in (1,2,3):
                mass=Counter()
                for u,c in weights.items():
                    i,j,z=actions[u][s-1]
                    mass[i,j,x[i]*x[j]*z]+=c*dot(u,x)**2/12
                assert sum(mass.values())==1
                v=sum(z*p for (i,j,z),p in mass.items())
                tv=sum(abs(mass[i,j,z]-Q(int(z==1),2)) for i,j in pairs(4,s) for z in (-1,1))/2
                assert all(mass[i,j,-1]==Q(1,12) for i,j in pairs(4,s))
                assert v==Q(2,3) and tv==target
        print('full 16 inputs and 3 shifts, labels',len(weights),'score',v,'TV',tv)
    shared=Counter()
    for g in product((-1,1),repeat=4):
        for u in B:
            shared[canonical(tuple(a*b for a,b in zip(g,u)))]+=Q(1,16)
    assert dict(shared)==weights16
    print('uniform public sign changes of four-label measurement reproduce 16 equal weights')

cosets_and_single_choice()
two_kraus({1:Q(3,4),2:Q(1,4)})
two_kraus({1:Q(1,3),2:Q(1,3),4:Q(1,3)})
actions=equality_rays()
affine_certificate(actions)
constructions(actions)
print('CPU after imports',process_time()-start)
