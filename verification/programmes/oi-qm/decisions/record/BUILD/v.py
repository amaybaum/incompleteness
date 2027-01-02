import numpy as np,itertools
q=3
def run(L,ring,T,init):
    # each digit = vector over 2L start digits: index i now, L+i before
    N=np.zeros((L,2*L),int);P=N.copy()
    for i in range(L):N[i,i]=1;P[i,L+i]=1
    out=[(N.copy(),P.copy())]
    for t in range(T):
        M=np.zeros_like(N)
        for i in range(L):
            for j in((i-1),(i+1)):
                if ring: M[i]+=N[j%L]
                elif 0<=j<L: M[i]+=N[j]
        M=(M-P)%q;P=N;N=M;out.append((N.copy(),P.copy()))
    return out
for L in range(3,12):
    h=run(L,True,40,None);first=None
    for t,(N,P) in enumerate(h):
        ev=[i+1 for i in range(L) for V in(N,) if any(V[i][j] for j in range(2*L) if (j%L+(j>=L)+0)%2==0) and any(V[i][j] for j in range(2*L) if (j%L+(j>=L))%2==1)]
        if ev and first is None:first=t
    print("ring",L,"even" if L%2==0 else "odd",": first tick a digit mixes both worlds:",first)
L=61;h=run(L,False,14,None);r1,r2=15,45
E=lambda j:(j%L+(j>=L))%2==1   # world of now_odd, before_even  (record 15: now is in E)
known=[j for j in range(2*L) if j%L not in(r1,r2) and (E(j)==(j%L<30))]
unk=[j for j in range(2*L) if j%L not in(r1,r2) and j not in set(known)]
names={r1:"now15",L+r1:"before15",r2:"now45",L+r2:"before45"}
for t in(1,5,10,14):
    N,P=h[t];cnt={}
    for i in range(L):
        S=set()
        for a,b in((1,0),(0,1),(1,1),(1,2)):   # any digit of the cell
            v=(a*N[i]+b*P[i])%q
            if not any(v[unk]):
                r=tuple(int(v[k]) for k in names)
                if any(r): S.add(tuple((x*(1 if next(y for y in r if y)==1 else 2))%q for x in r))
        for s in S:cnt[s]=cnt.get(s,0)+1
    print("line, left half knows world E, right half world O, tick",t,": record digits (now15,before15,now45,before45) fixed by number of cells:",cnt)
# CRIT section 3, q=3: h: x1->-x1
def K(s,m):x1,p1,x2,p2=s;return(x1,(p1-m*p2)%3,(x2+m*x1)%3,p2)
hh=lambda s:((-s[0])%3,)+s[1:]
bad=ctl=0
for s in itertools.product(range(3),repeat=4):
    u=K(hh(K(hh(s),1)),-1);bad+=u!=(s[0],s[1],(s[2]+s[0])%3,s[3]);w=K(K(s,1),-1+2);ctl+=w[1]!=s[1]
print("CRIT 3: h K h K^-1 = plain copy without kick, wrong states of 81:",bad,"; CONTROL without h, kicked states:",ctl)
for q2 in(3,5,7):
    n=ok=0
    for x1,x2,p2 in itertools.product(range(q2),repeat=3):
        n+=1;d=x2*x2%q2;ok+=d==0 and (p2+2*x1*x2)%q2==p2
    print("CRIT 4: S=x1x2^2 q",q2,"opened share",ok,"/",n)
