"""Independent trit controls for #1973, from the proposed domain and accepted formulas.
Integers are raw numerators. No author programs or imports.
"""
from collections import Counter
from itertools import product, permutations, combinations
from math import prod

F=range(3)
P=list(product(F,repeat=2))
zero=(0,0)
def sym(*args):
    return tuple(sorted(args))
def col(p,q,r):
    return all(sum(c)%3==0 for c in zip(p,q,r))
def dif(a,b):
    return (a-b)%3
def plus(a,b):
    return (a+b)%3

def fixed_identities():
    # Check every coefficient after homogenising with total mass M.
    # Eisenstein exponents are kept modulo 3, quotient by 1+w+w^2 only at the end.
    tr=Counter(); det=Counter()
    for i,j,y,t in product(F,repeat=4):
        x=(2*(i+j))%3
        tr[sym((x,y),(x,t)),(i-j)*(y-t)%3]+=1
    for perm in permutations(F):
        sign=(-1)**sum(perm[i]>perm[j] for i,j in combinations(F,2))
        for ys in product(F,repeat=3):
            m=sym(*[((2*(i+perm[i]))%3,ys[i]) for i in F])
            exponent=sum((i-perm[i])*ys[i] for i in F)%3
            det[m,exponent]+=sign
    for a,b in product(P,repeat=2):
        r,s,t=[tr[sym(a,b),z] for z in F]
        assert r-t==3*int(a==b) and s==t
    e=Counter()
    raw=Counter()
    for a,b,c in product(P,repeat=3):
        m=sym(a,b,c)
        e[m]+=1-3*int(a==b)+2*int(a==b==c)
        # Original input constraints for T, with kept pair (x0-x1,y1-y0).
        if col(a,b,c):
            raw[m,(dif(a[0],b[0]),dif(b[1],a[1]))]+=1
    lines=0; other=0
    for m in e:
        a,b,c=m
        line=(len(set(m))==3 and col(a,b,c))
        distinct_noncol=(len(set(m))==3 and not line)
        lines+=line
        other+=distinct_noncol
        assert e[m]-6*line==6*distinct_noncol
        r,s,t=[det[m,z] for z in F]
        assert s==t and r-t==3*line-int(a==b==c)
        assert raw[m,zero]==int(a==b==c)
        assert sum(raw[m,z] for z in P)==6*line+int(a==b==c)
        for i,j in P:
            want=sum(v==m for x,y in P for v in [
                sym((x,y),(plus(x,i),dif(y,j)),(dif(x,i),plus(y,j)))])
            assert raw[m,(i,j)]==want
    assert (len(e),lines,other)==(165,12,72)
    print('symbolic: 45 quadratic and 165 cubic monomials, 12 lines and 72 noncollinear triples')
    print('tr(rho^2), det(rho), identity, raw T all nine positions incl. y sign: pass')

def gate():
    for d in (2,3):
        I=tuple(tuple(int(i==j) for j in range(d)) for i in range(d))
        got={I}
        todo=[I]
        while todo:
            g=todo.pop()
            for i,j in permutations(range(d),2):
                new=g[:i]+(tuple((a-b)%3 for a,b in zip(g[i],g[j])),)+g[i+1:]
                if new not in got:
                    got.add(new)
                    todo.append(new)
        with_swap=got|{(g[1],g[0])+g[2:] for g in got}
        gl=prod(3**d-3**k for k in range(d))
        print('free shears',d,len(got),'with swap',len(with_swap),'GL',gl)
        assert gl==len(with_swap)==2*len(got)
    event=[(a,b,c) for a,b,c in product(P,repeat=3)
           if a[0]==b[0]==c[0] and (a[1]+b[1]+c[1])%3==0]
    assert len(event)==27
    for k in (1,2):
        sections=Counter(tuple(r[k:]) for r in event)
        assert set(sections.values())=={3**(k-1)}
        print('labelled rectangle, block size',k,'max section',max(sections.values()),
              'required at least',3**k)
    print('triple target is itself split: x rows (-1,1,0), (-1,0,1), y row (1,1,1)')

def raw_three(W):
    r={z:0 for z in P}
    for a,b,c in product(P,repeat=3):
        if col(a,b,c):
            r[dif(a[0],b[0]),dif(b[1],a[1])]+=W[a]*W[b]*W[c]
    return r

def raw_four(W,V):
    # Explicit 9^4 primitive words grouped by all terminal values, even when
    # the earlier zero-sum readings failed. Sum of all 81 buckets must be M^3 N.
    hist=Counter()
    for (x,y),(u,t),(h,l),(r,s) in product(P,repeat=4):
        hist[(x+u+h)%3,(y+t+l)%3,(r-x+u)%3,(s+t-y)%3]+=W[x,y]*W[u,t]*W[h,l]*V[r,s]
    assert len(hist)==81 and sum(hist.values())==sum(W.values())**3*sum(V.values())
    return {z:hist[0,0,*z] for z in P}

def direct():
    point={p:int(p==zero) for p in P}
    line={p:int(p[0]==0) for p in P}
    assert raw_three(point)==point
    assert sum(raw_three(line).values())==9
    for pos in P:
        vs={p:1-3*int(p==pos) for p in P}
        assert all(t==0 for t in raw_three(vs).values())
        assert sum(t*t for t in vs.values())*3==36 and sum(vs.values())==6
        f=raw_four(point,vs); r=raw_four(vs,point)
        assert f==vs and all(t==0 for t in r.values())
        print('omission',pos,'forward /6',list(f.values()),'reverse /216',list(r.values()),
              'pair union /6',f[pos]+next(a for a in f.values() if a>0))
    print('81 bins per direction/offset incl failed prefixes; all sums normalised')

def compare_two(W,V):
    # Two triple seeds plus probe on all 3^7 original states satisfying
    # the five earlier readings and a fixed terminal value, for X_2 or Y_2.
    T=raw_three(W)
    accepted=[(a,b,c) for a,b,c in product(P,repeat=3) if col(a,b,c)]
    for mode in ('x','y'):
        raw=Counter(); alt=Counter(); size=Counter()
        for A,B in product(accepted,repeat=2):
            (a,b,c),(d,e,f)=A,B
            i=a[0]-b[0]; j=b[1]-a[1]; k=d[0]-e[0]; l=e[1]-d[1]
            if (i-k if mode=='x' else j-l)%3:
                continue
            for r,s in P:
                z=((r-i-(k if mode=='y' else 0))%3,(s+j+(l if mode=='x' else 0))%3)
                raw[z]+=prod(W[p] for p in A+B)*V[r,s]
                size[z]+=1
        for (i,j),(k,l),(r,s) in product(P,repeat=3):
            if i==k and mode=='x':
                alt[r,s]+=T[i,j]*T[k,l]*V[plus(r,i),(s-j-l)%3]
            if j==l and mode=='y':
                alt[r,s]+=T[i,j]*T[k,l]*V[(r+i+k)%3,dif(s,j)]
        assert raw==alt and set(size.values())=={3**7}
        print(mode,'agreement signed primitive vs T contraction, non-symmetric values',list(raw[z] for z in P))

def nested():
    W=dict(zip(P,(5,0,0,1,1,-1,1,-1,1)))
    V={p:1-3*int(p==zero) for p in P}
    terms=((1,0,4),(2,1,2),(2,-1,2),(3,0,1))
    by_width=Counter()
    for (k,s,c),(m,t,d) in product(terms,repeat=2):
        q=k+m+1
        total=0; fibres=0
        for a,b in product(F,repeat=2):
            for ys in product(F,repeat=k+m-1):
                S=sum(ys[:k])
                ylast=(S+s-t-sum(ys[k:]))%3
                v=(plus(a,b),(-S-s)%3)
                total+=prod(W[a,j] for j in ys[:k])*prod(W[b,j] for j in ys[k:]+(ylast,))*V[v]
                fibres+=1
        assert fibres==3**q
        print('nested',k,s,m,t,'raw',total,'/',6*7**(k+m),'factor in numerator units',c*d)
        by_width[q]+=total*c*d
    D=dict(zip(P,(145,50,50,3,3,3,3,3,3)))
    independent=sum(D[x,y]*D[u,y]*V[plus(x,u),(-y)%3] for x,y,u in product(F,repeat=3))
    assert sum(by_width.values())==independent==-34056
    print('16 rows by length',dict(by_width),'total',independent,'/',6*7**6,
          'with term coefficients c*d*7^(k+m-6)')

if __name__=='__main__':
    fixed_identities()
    gate()
    direct()
    # Noncentral signed controls to expose antisymmetric and transpose errors.
    A=dict(zip(P,(1,4,2,-2,-2,0,2,0,1)))
    B=dict(zip(P,(3,0,-1,2,5,3,1,-1,0)))
    print('nonsymmetric table denominators',sum(A.values()),sum(B.values()))
    compare_two(A,B)
    nested()
    print('PASS')
