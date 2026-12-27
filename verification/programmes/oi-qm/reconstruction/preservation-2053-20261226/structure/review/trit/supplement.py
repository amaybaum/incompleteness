"""Post-inspection cross-checks. Use only this reviewer's independent code."""
from primitive import F,P,zero,raw_three
from collections import Counter
from itertools import product,combinations
from math import prod
from fractions import Fraction as Rat

def transform(G,x):
    return tuple(sum(a*b for a,b in zip(row,x))%3 for row in G)

def dual(G):
    H=[]
    for i in range(len(G)):
        unit=tuple(int(k==i) for k in range(len(G)))
        row,=[x for x in product(F,repeat=len(G)) if transform(G,x)==unit]
        H.append(row)
    return tuple(H)

def leaves():
    DX=((1,-1),(-1,-1)); TX=((1,1,1),(0,0,1),(1,-1,0))
    DY=dual(DX); TY=dual(TX)
    for p,q in product(P,repeat=2):
        x,y=zip(p,q)
        assert transform(DX,x)[0]==(p[0]-q[0])%3
        assert transform(DY,y)[0]==(q[1]-p[1])%3
    for p,q,r in product(P,repeat=3):
        x,y=zip(p,q,r)
        a,b=transform(TX,x),transform(TY,y)
        assert (a[0],b[1],a[2],b[2])==(sum(x)%3,sum(y)%3,(p[0]-q[0])%3,(q[1]-p[1])%3)
    print('pair and triple on 81,729 input atoms, dual rows',DY,TY)

def signs():
    # Derive actual readings and retained coordinates by inversion, on all delta inputs.
    X=((1,0),(-1,1)); Y=dual(X); C=((-1,1),(1,0))
    mat=[(g,dual(g)) for g in (X,Y,C)]
    for (x,y),(u,v),(i,j),(k,l) in product(P,repeat=4):
        for axis,(g,h) in enumerate(mat):
            ra,rb=transform(g,(x,u)),transform(h,(y,v))
            ma,mb=transform(g,(x-i,u-k)),transform(h,(y-j,v-l))
            if axis==0: # X agreement
                assert ra[1]==(u-x)%3 and rb[0]==(y+v)%3
                assert (ma[1]==0)==(ra[1]==(k-i)%3)
                assert (ma[0],mb[0])==((ra[0]-i)%3,(rb[0]-j-l)%3)
            elif axis==1: # Y agreement
                assert rb[1]==(v-y)%3 and ra[0]==(x+u)%3
                assert (mb[1]==0)==(rb[1]==(l-j)%3)
                assert (ma[0],mb[0])==((ra[0]-i-k)%3,(rb[0]-j)%3)
            else: # comparison, second index is an offset request here
                assert (ra[0],rb[1])==((u-x)%3,(v+y)%3)
                ax=transform(g,(x-i,u))[0]; by=transform(h,(y-j,v))[1]
                assert ((ax,by)==(k,l))==((ra[0],rb[1])==((k-i)%3,(l+j)%3))
    print('X,Y,comparison offsets on 6561 delta/shift quadruples each: pass')
    # A balanced read is shifted X followed by shifted X followed by y=1.
    for a,b,c in product(P,repeat=3):
        x,y=zip(a,b,c)
        left=(b[0]-a[0])%3==1 and (c[0]-a[0])%3==2 and sum(y)%3==1
        right=(a[0]==(b[0]-1)%3==(c[0]-2)%3 and sum(y)%3==1)
        assert left==right
    print('cyclic balance on 729 atoms: pass')

def prefixes():
    for z in P:
        S={p:1-3*int(p==z) for p in P}
        freq=Counter()
        for a,b,c in product(P,repeat=3):
            h=tuple(sum(t)%3 for t in zip(a,b,c))
            d=tuple((i-j)%3 for i,j in zip(a,b))
            freq[h,d]+=S[a]*S[b]*S[c]
        assert len(freq)==81
        for (h,d),x in freq.items():
            assert x==9*(int(d==zero)+int(d==h)+int(d==tuple(-i%3 for i in h)))-27*int(d==h==zero)
        reverse=Counter(freq.values())
        assert reverse=={0:57,9:24}
        assert all(sum(freq[h,d] for d in P)==27*int(h!=zero) for h in P)
    print('reverse all prefixes, all 9 displacements: 57 zeros, 24 times 9/216, each nonzero prefix 27/216')

def mixed():
    W=dict(zip(P,(5,1,0,0,2,0,0,0,1)))
    V={p:1-3*int(p==(2,1)) for p in P}
    T=raw_three(W)
    # Per offset, solve five independent X/Y constraints after 4 zero-sum triples.
    # Free x1,x3, common y-sum, y1, y3. Each kept pair has nine primitive triples.
    vals=[]
    for r,s in P:
        num=0; size=0
        for a,b,e,y,t in product(F,repeat=5):
            num+=T[a,y]*T[a,(e-y)%3]*T[b,t]*T[b,(e-t)%3]*V[(a+b+r)%3,(s-e)%3]
            size+=9**4
        assert size==3**13
        vals.append(num)
    print('13 wires, 9 terminal offsets, numerator',vals,'denominator',sum(W.values())**12*sum(V.values()))
    assert vals==[333770625,333770625,331340625,331340625,333770625,333770625,333770625,-662681250,333770625]
    for T in (W,dict(zip(P,(1730,-742,-742,1215,-21,-21,2039,1421,1421)))):
        M=sum(T.values())
        S2=sum(x**2 for x in T.values()); S3=sum(x**3 for x in T.values())
        L=sum(prod(T[p] for p in U) for U in combinations(P,3) if all(sum(r)%3==0 for r in zip(*U)))
        print('cell tests',Rat(M*M-3*S2,M*M),Rat(3*L-S3,M**3),Rat(M**3-3*M*S2+2*S3-6*L,6*M**3))

def homogeneous():
    W=dict(zip(P,(5,0,0,1,1,-1,1,-1,1)))
    D=Counter()
    for (x,y),(u,v) in product(P,repeat=2):
        D[(x-u)%3,(v-y)%3]+=W[x,y]*W[u,v]
    assert sum(D.values())==49
    a,b,c=[D[1,j] for j in F]
    norm=a*a+b*b+c*c-a*b-b*c-a*c
    assert norm==256
    # Use scale factor 49 on D so that e=0 and f=2 are in numerator units.
    coeff=((1,0,norm),(2,-1,2),(2,1,2),(3,0,1))
    # For X blocks, solve y sum using the last coordinate and leave all else free.
    def row(n,x,y):
        return sum(prod(D[x,k] for k in ys)*D[x,(y-sum(ys))%3] for ys in product(F,repeat=n-1))
    vals=Counter()
    for (n,s,u),(m,t,v) in product(coeff,repeat=2):
        num=sum(row(n,x,y-s)*row(m,z,y-t)*W[(x+z)%3,(-y)%3] for x,y,z in product(F,repeat=3))
        vals[2*n+2*m+1]+=num*u*v
        print('homogeneous D',n,s,m,t,'raw',num,'denominator',7**(2*n+2*m+1),'weight in numerator units',u*v)
    print('homogeneous D by raw width',dict(vals),'sum',sum(vals.values()),'in numerator units')
    assert vals=={5:439156736,7:14528512,9:2384298688,11:-104992848,13:4440623421}

if __name__=='__main__':
    leaves()
    signs()
    prefixes()
    mixed()
    homogeneous()
    print('PASS')
