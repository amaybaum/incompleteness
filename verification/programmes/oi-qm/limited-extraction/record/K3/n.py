import numpy as np,itertools
def n2(q,deg):
    k=deg-1 # scratch cells 1..k hold b^1..b^k
    n=4+k;tot=q**n;idx=np.arange(tot);v=[(idx//q**i)%q for i in range(n)]
    b,pb,c,pc=[u.copy() for u in v[:4]];s=[np.zeros(tot,int) for _ in range(k)];ps=[u.copy() for u in v[4:]];cnt=0
    def W(sg):
        nonlocal pb;s[0][:]=(s[0]+sg*b)%q;pb=(pb-sg*ps[0])%q
    def M(i,sg): # s[i]+= b*s[i-1]
        nonlocal pb;s[i][:]=(s[i]+sg*b*s[i-1])%q;pb=(pb-sg*s[i-1]*ps[i])%q;ps[i-1][:]=(ps[i-1]-sg*b*ps[i])%q
    W(1);cnt+=1
    for i in range(1,k): M(i,1);cnt+=1
    c=(c+b*s[k-1])%q;pb=(pb-s[k-1]*pc)%q;ps[k-1][:]=(ps[k-1]-b*pc)%q;cnt+=1
    for i in range(k-1,0,-1): M(i,-1);cnt+=1
    W(-1);cnt+=1
    return tot,cnt,"c not +b:",int(((c-v[2]-b)%q!=0).sum()),"p_b kicked:",int((pb!=v[1]).sum()),"scratch x left:",int(sum(t.any() for t in s)),"scratch p kicked:",int(sum((a!=u).sum() for a,u in zip(ps,v[4:])))
for q,d in((2,2),(3,3),(5,5),(3,2),(3,4),(5,4),(4,4),(6,3)): print("N2 q",q,"power",d,n2(q,d))
# E2: vectors as 4-bit ints (x1,p1,x2,p2)=bits 0..3; matrix= images of basis
def mat(f):
    return tuple(sum(b<<i for i,b in enumerate(f(*[(1<<j)>>i&1 for i in range(4)]))) for j in range(4))
def ap(m,v): 
    r=0
    for j in range(4):
        if v>>j&1:r^=m[j]
    return r
mul=lambda a,b:tuple(ap(a,x) for x in b)
W12=mat(lambda x,p,y,r:(x,p^r,y^x,r));W21=mat(lambda x,p,y,r:(x^y,p,y,r^p));T1=mat(lambda x,p,y,r:(p,x,y,r));T2=mat(lambda x,p,y,r:(x,p,r,y));SH=mat(lambda x,p,y,r:(x,p^x,y,r));G=mat(lambda x,p,y,r:(x,p,y^x,r))
def gen(gs):
    e=(1,2,4,8);S={e};st=[e]
    while st:
        a=st.pop()
        for g in gs:
            n=mul(g,a)
            if n not in S:S.add(n);st.append(n)
    return S
O=gen([W12,W21,T1,T2]);Sp=gen([W12,W21,T1,T2,SH]);print("offered group",len(O),"with shear",len(Sp),"gentle in it",G in Sp)
GL=gen([W12,W21,T1,T2,SH,G]);left=set(GL);no=0;nc=0;res={}
Ol=list(O)
while left:
    C=next(iter(left));D={mul(mul(a,C),b) for a in Ol for b in Ol};left-=D;nc+=1;H=gen([W12,W21,T1,T2,C]);res[(len(H),G in H)]=res.get((len(H),G in H),0)+len(D)
print("GL",len(GL),"double cosets",nc,"(order of group, gentle in it): number of contacts",res)
# E3
def pp(n):
    if n<2:return False
    for p in range(2,int(n**.5)+1):
        if n%p==0:
            while n%p==0:n//=p
            return n==1
    return True
hit=[]
for p in [i for i in range(2,1800) if all(i%j for j in range(2,int(i**.5)+1))]:
    m=2
    while p**m<10**13:
        N=p**m
        for d in range(2,45):
            s=int(round(N**(1/(d-1)))) 
            for t in range(max(2,s-2),s+2):
                if (t**d-1)//(t-1)==N and pp(t) : hit.append((N,p,m,t,d))
        for e in(2,3):
            t=int(round((N-1)**(1/e)))
            for u in(t-1,t,t+1):
                if u>1 and u**e+1==N: hit.append(("s^%d+1"%e,N,p,m,u))
        m+=2
print("E3 q^(2r) equal to a projective/unitary/Suzuki size:",hit)
