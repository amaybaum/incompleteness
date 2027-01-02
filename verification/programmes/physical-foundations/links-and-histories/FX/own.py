# FX, own route, exact fractions. Histories h=(a0,a1,b0,b1). D is given by numbers M[S,T]=D(chi_S,chi_T), chi_S = product of the answers in S.
import itertools as I, random, sys
from fractions import Fraction as F
H=list(I.product((1,-1),repeat=4)); N=range(16)
def chi(S,h):
    r=1
    for i in S: r*=h[i]
    return r
SUB=[S for r in range(5) for S in I.combinations(range(4),r)]
def fixed(S,T,E):
    U=set(S)|set(T)
    if len(U&{0,1})<2 and len(U&{2,3})<2:
        d=tuple(sorted(set(S)^set(T))); return 1 if d==() else E[d[0]][d[1]-2] if len(d)==2 else 0
def build(E,free):
    """free(S,T) -> (re,im) for S before T; the diagonal must be real"""
    G={}
    for i,S in enumerate(SUB):
        for T in SUB[i:]:
            f=fixed(S,T,E); r,m=(f,0) if f is not None else free(S,T)
            G[S,T]=(F(r),F(m)); G[T,S]=(F(r),F(-m))
    X=[[chi(S,h) for h in H] for S in SUB]
    L=[[[sum(X[s][h]*G[S,T][k] for s,S in enumerate(SUB)) for T in SUB] for h in N] for k in (0,1)]
    return [[[sum(L[k][h][t]*X[t][g] for t in N)/256 for g in N] for h in N] for k in (0,1)]
def check(D,E,plans=False):
    """records of every fixed context - and of every plan 'ask one side, then choose the other question by the answer' - don't interfere"""
    R,J=D; ctx=[lambda h,x=x,y=y:(h[x],h[2+y]) for x in(0,1) for y in(0,1)]
    if plans:
        for x in (0,1): ctx+= [lambda h,x=x,y=y:(h[x],h[2+(y if h[x]>0 else 1-y)]) for y in (0,1)]
        for y in (0,1): ctx+= [lambda h,x=x,y=y:(h[2+y],h[(x if h[2+y]>0 else 1-x)]) for x in (0,1)]
    for c in ctx:
        t={}
        for h in N:
            for g in N:
                k=(c(H[h]),c(H[g])); a=t.get(k,(0,0)); t[k]=(a[0]+R[h][g],a[1]+J[h][g])
        if any(v!=(0,0) for k,v in t.items() if k[0]!=k[1]): return False
    return all(sum(R[h][g]*H[h][x]*H[g][2+y] for h in N for g in N)==E[x][y] for x in(0,1) for y in(0,1))
def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in N if A[i][k]) for j in N] for i in N]
def Q(D,x,y):
    """(D x D)(x,y) for 0/1 tables x,y on pairs of histories: (re,im)"""
    R,J=D; tr=lambda M:[list(c) for c in zip(*M)]
    def q(K,L): Z=mm(mm(K,y),tr(L)); return sum(x[i][j]*Z[i][j] for i in N for j in N)
    return q(R,R)-q(J,J), q(R,J)+q(J,R)
def part1():
    random.seed(7); rn=lambda:F(random.randint(-9,9),random.randint(1,5))
    for k in range(4):
        E=[[F(1),F(1)],[F(1),F(-1)]] if k==0 else [[F(random.randint(-8,8),8) for _ in(0,1)] for _ in(0,1)]
        D=build(E,lambda S,T:(rn(),0 if S==T else rn())); assert check(D,E)
        w1,w2,j=F(random.randint(1,9)),F(random.randint(0,9)),rn(); off=-(w1+w2)/2   # ways of weight w1,w2, together 0, imaginary part j
        tot=0
        for s in (1,-1):
            C=lambda a,b:(a[0]+a[1])*b[2]+s*(a[0]-a[1])*b[3]
            T=[[C(H[h],H[g])-C(H[g],H[h]) for g in N] for h in N]; p=[[int(t==4) for t in r] for r in T]; m=[[int(t==-4) for t in r] for r in T]
            z=Q(D,p,m); assert z[1]==0   # exchange of the copies turns p into m: no imaginary part
            tot+=w1*Q(D,p,p)[0]+w2*Q(D,m,m)[0]+2*(off*z[0]-j*z[1])
        p,q=E[0][0]+E[1][0],E[0][1]-E[1][1]; assert tot==(w1+w2)/2*(4-p*p-q*q)/4
    print("two copies beside ANY pair of ways (weights w1,w2, together 0, free imaginary part): w(E)+w(E') = (w1+w2)/2 * (4-p^2-p'^2)/4, exact, 4 random cases")
    # weakened product rule: random numbers obeying only (i),(ii) between the 8 products that occur in T/4
    for _ in range(50):
        E=[[rn() for _ in(0,1)] for _ in(0,1)]; h=lambda d,x,y:(d[0],d[1] if x<y else -d[1]); al,be,al2,be2=[(rn(),rn()) for _ in range(4)]; G={}
        for t in (1,2):
            for a in I.product((0,1),repeat=2):
                for b in I.product((0,1),repeat=2):
                    A,B=(al,be) if t==1 else (al2,be2)
                    if a==b: v=(1,0)
                    elif a[1]==b[1]: v=h(A,a[0],b[0])
                    elif a[0]==b[0]: v=h(B,a[1],b[1])
                    elif a<b: v=(rn(),rn())
                    else: w=G[(t,)+b,(t,)+a]; v=(w[0],-w[1])
                    G[(t,)+a,(t,)+b]=v
        for a in I.product((0,1),repeat=2):
            for b in I.product((0,1),repeat=2): G[(1,)+a,(2,)+b]=G[(2,)+b,(1,)+a]=(E[a[0]][b[1]]*E[b[0]][a[1]],0)
        tot=0
        for s in (1,-1):
            c={(t,x,y):F((1 if t==1 else -1)*((s if y else 1)*(-1 if x and y else 1)),4) for t in (1,2) for x in(0,1) for y in(0,1)}
            tot+=sum(c[a]*c[b]*G[a,b][0] for a in c for b in c)
        p,q=E[0][0]+E[1][0],E[0][1]-E[1][1]; assert tot==(4-p*p-q*q)/4
    print("the same sum with the weakened product rule (i),(ii) only: exact in 50 random cases, entries with both settings different arbitrary")
def planD(e,lam=64):
    """obeys the plans too: D(b0,b1)=D(a_x b0,a_x b1)=0, D(a0,a1)=D(a0 b_y,a1 b_y)=0, D(a0b0,a1b1)=-1, D(a0b1,a1b0)=+1"""
    E=[[e,e],[e,-e]]
    def fr(S,T):
        if S==T: return (lam,0)
        if (S,T)==((0,2),(1,3)): return (-1,0)
        if (S,T)==((0,3),(1,2)): return (1,0)
        return (0,0)
    return E,build(E,fr)
def part2():
    # one copy, one dark pair, plans included: S<=3 and S=3 is reached
    E,D=planD(F(3,4)); assert check(D,E,True)
    lin=lambda c:[sum(c[t]*chi(t,h) for t in c) for h in H]; q=lambda v:sum(v[i]*v[j]*D[0][i][j] for i in N for j in N)
    print("one copy with plans: weight of 'chi=-1' at S=3:",q([F(1-(h[0]*h[2]+h[0]*h[3]+h[1]*h[2]-h[1]*h[3])//2,2) for h in H]),"= (2+(z'-z)/2-S)/4 ; a dark pair gives z>=-1, z'<=1, so S<=3")
    with open(sys.argv[1],"w") as f: f.write(" ".join(str(int(1024*x)) for r in D[0] for x in r)); assert all((1024*x).denominator==1 for r in D[0] for x in r)
    # two copies, NO dark pair, S=4, plans: five mutually exclusive answers of weight 1/4 each
    ev=[]
    for x in I.product((0,1),repeat=4):          # questions of a(copy1), b(copy1), a(copy2), b(copy2)
        for o in I.product((0,1),repeat=4):
            if (o[0]^o[1])==(x[0]&x[1]) and (o[2]^o[3])==(x[2]&x[3]): ev.append((x,o))
    ex=lambda e,f:any(e[0][i]==f[0][i] and e[1][i]!=f[1][i] for i in range(4))
    def grow(S,C):
        if len(S)==5: return S
        for i,e in enumerate(C):
            r=grow(S+[e],[f for f in C[i+1:] if ex(e,f)])
            if r: return r
    five=grow([],ev); E,D=planD(F(1)); assert check(D,E,True)
    bit=lambda h,i:int(h[i]<0)
    inn=lambda e,h,g:all(bit((h,g)[i//2],2*(i%2)+e[0][i])==e[1][i] for i in range(4))
    un=[[int(any(inn(e,a,b) for e in five)) for b in H] for a in H]; co=[[1-x for x in r] for r in un]
    print("S=4, two copies, no dark pair, plans allowed: five exclusive answers (questions, answers)",five,"; weight of their union",Q(D,un,un)[0],"; of 'none of them'",Q(D,co,co)[0])
    # with the four fixed contexts only the same event needn't be negative
    sg=lambda S,T:(-1 if (1,3) in (S,T) else 1)
    def f2(e): return [[e,e],[e,-e]],build([[e,e],[e,-e]],lambda S,T:(64,0) if S==T else ((e*e*sg(S,T),0) if len(S)==len(T)==2 and all(u[0]<2<=u[1] for u in (S,T)) else (0,0)))
    for e in (F(1),F(3,4)):
        E,D=f2(e); assert check(D,E)
        print("F2's own D for S =",4*e,": four fixed contexts ok; plans ok:",check(D,E,True),"; weight of 'none of them':",Q(D,co,co)[0])
def part3():
    # constants of the one-copy row, for all m
    phi=lambda M:min(F(P,q)+F(2*q,P) for P in range(1,M) for q in {max(1,min(M-P,k)) for k in (int(P/2**.5),int(P/2**.5)+1)})
    r=2*2**.5
    for m in range(2,9):
        lo,hi=phi(2**(m+1)),phi(2**(m-1)) ; d=lambda f:float((f*f-8)/(F(f)+F(r)))
        assert d(lo)>=2.**(-4*m-3) and d(hi)<=150*16.**(1-m)
    print("constants 2^(-4m-3) and 150*16^(1-m): hold for m=2..8")
if __name__=="__main__": part1(); part2(); part3()
