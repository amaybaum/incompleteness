import itertools,collections,math
# joint machine from the text, 3 runs, all starts
def machine(U,h,M0):
    M=M0;ask=M0;facts=[M0];wind=[];err=0;A=0
    for (x,p),w in zip(U,h):
        B1=B2=0
        want=(p if ask else x)
        if M: x,p=p,x
        B1^=x; p,w=w,p
        if M: x,p=p,x
        B2^=B1; A^=M&B1; M,B1=B1,M
        err+=(B2!=want)+(M!=want)+(B1!=ask); ask=want
        facts+=[B2,M,B1,A]; wind.append(w)
    return tuple(facts),tuple(wind),err
R=3;b=(0,1);post=collections.defaultdict(set);postw=collections.defaultdict(set);err=0
for u in itertools.product(itertools.product(b,b),repeat=R):
    for h in itertools.product(b,repeat=R):
        for M0 in b:
            f,w,e=machine(u,h,M0);err+=e;post[f].add(u);postw[f,w].add(u)
print('machine 3 runs: errors',err,'values of U left given all facts',{len(s) for s in post.values()},'CONTROL wind seen',{len(s) for s in postw.values()})
# Theorem L(4): K one-digit records in A; one-to-one: x_i+=x_1 for i>1; then x_1 changes places with one clean outside cell
def H(cnt):
    t=sum(cnt.values());return -sum(c/t*math.log2(c/t) for c in cnt.values())
def loss(K,mix):
    A=collections.Counter();pair=[collections.Counter() for _ in range(K)];J=collections.Counter()
    for x in itertools.product(b,repeat=K):
        a=tuple([0]+[(x[i]^x[0]) if mix else x[i] for i in range(1,K)])
        A[a]+=1;J[a,x]+=1
        for i in range(K):pair[i][a,x[i]]+=1
    return [H(pair[i])-H(A) for i in range(K)],H(J)-H(A)
for K in(2,3,6): print('K=%d single losses %s, joint loss %s, outside cells 1, Theorem L(4) demands %d'%(K,*loss(K,True),K))
print('CONTROL no mixing K=3:',loss(3,False))
# 9/16 row of D: n=2, no spare, c=1/2, THREE contacts, hand plan: read carrier 2 first, its known digit is the spare for carrier 1
from fractions import Fraction as F
c=F(1,2); print('n=2 no spare, 3 contacts, c=1/2: plan value',(1+c)/2*(1-(1-c)**2/2),'against ((1+c)/2)^2 =',((1+c)/2)**2)
