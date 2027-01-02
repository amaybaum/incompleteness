# the contacts of KICK, attack with one probe and one clean fact digit; all contents, all store starts
from itertools import product
import random
q=3
def gate(a,b,al,be): a[1]=(a[1]+al*b[1]+be*b[2])%q;b[1]=(b[1]+be*a[2])%q;b[2]=(b[2]-al*a[2])%q   # pairs [c,x,p]
def turn(a): a[1],a[2]=a[2],-a[1]%q
def ask(a,d): a[0]=(a[0]+a[1])%q;o=a[2];a[2]=d;return o
def run(N,coef,fresh=False,early=0,seed=0):
    R=random.Random(seed);ok1=ok2=n=0
    for st in product(range(q),repeat=N):
        for x,p in product(range(q),repeat=2):
            reg=list(st);count=0
            def token(ret):
                nonlocal count
                d=reg.pop(0);reg.append((coef[0]*d+sum(a*b for a,b in zip(coef[1:],reg)))%q);count+=1
                return R.randrange(q) if fresh else d
            # step 1: probe (x=0 known,p unknown); ask it with token 1: token 1's digit is now its p
            h=[0,0,R.randrange(q)];ask(h,token(0));acc=0;run_=0
            for i in range(N-early):  # turn, scale by the facts' choice: here the fact copy c is added with weight coef[i] to acc, c itself is set back by the same digit
                turn(h);b=h[0];ask(h,token(0));d=(h[0]-b)%q;h[0]=b;acc=(acc+coef[i]*d)%q;h[1]=0
            # now h=(0,d_{N+1}) and acc = prediction of d_{N+1}
            rec=[0,x,p];gate(h,rec,1,0);f0=h[0];ask(h,token(0));gx=(h[0]-f0)%q
            turn(rec);ask(rec,token(0));gp=(rec[0]+acc)%q
            ok1+=gx==x;ok2+=gp==p;n+=1
    return n,"x right",ok1/n,"p right",round(ok2/n,3),"tokens",count
for N in range(1,6):
    R=random.Random(N);c=[R.randrange(1,3)]+[R.randrange(3) for _ in range(N-1)]
    print("N",N,"coef",c,"attack",run(N,c),"| control fresh",run(N,c,True)[3:5],"| control one reading less",run(N,c,False,1)[3:5])
# ---- honest use with ONE hidden digit for all four checks, for ever
base=[(1,0),(0,1),(0,-1),(-1,0),(0,0)];G=[[base[(i-k)%5] for i in range(5)] for k in range(4)]
val=lambda g,c:sum(u*x+v*p for (u,v),(x,p) in zip(g,c))%q
T={}
for i in range(5):
    for e in product(range(q),repeat=2):
        c=[(0,0)]*5;c[i]=e;T[tuple(val(g,c) for g in G)]=(i,e)
words=[c for v in product(range(3),repeat=10) for c in [tuple(zip(v[::2],v[1::2]))] if all(val(g,c)==0 for g in G)]
R=random.Random(9);shifts=[(R.randrange(5),R.randrange(3),R.randrange(3)) for _ in range(30)];hist=set();bad=0
for w in words:
    for k in range(3):
        c=[list(z) for z in w];H=[]
        for j,a,b in shifts:
            c[j][0]=(c[j][0]+a)%3;c[j][1]=(c[j][1]+b)%3;s=[]
            for g in G:
                t=0
                for (u,v),z in zip(g,c): t+=u*z[0]+v*z[1];z[0]=(z[0]+v*k)%3;z[1]=(z[1]-u*k)%3
                s.append(t%3)
            i,e=T[tuple(s)];c[i][0]=(c[i][0]-e[0])%3;c[i][1]=(c[i][1]-e[1])%3;H.append(tuple(s))
        hist.add(tuple(H));bad+=(sum(z[0] for z in c)-sum(z[0] for z in w))%3!=0 or (sum(z[1] for z in c)-sum(z[1] for z in w))%3!=0
print("honest, one hidden digit used 120 times, 729 contents x 3: different fact histories",len(hist),"(1 = nothing about the record), record wrong",bad)
# ---- two checks that notice every single shift
S=[[tuple(sum(a*g[i][m] for a,g in zip(co,G))%q for m in(0,1)) for i in range(5)] for co in product(range(3),repeat=4) if any(co)]
w1=lambda a,b:(a[0]*b[1]-a[1]*b[0])%q
good=[(i,j) for i in range(80) for j in range(i) if all(w1(S[i][k],S[j][k]) for k in range(5))]
one=[s for s in S if all(all((s[k][0]*a+s[k][1]*b)%3 for a,b in product(range(3),repeat=2) if (a,b)!=(0,0)) for k in range(5))]
print("pairs of checks that notice all 40 shifts:",len(good),"of",80*79//2,"example",S[good[0][0]] if good else None,S[good[0][1]] if good else None,"| single checks that do:",len(one))
# ---- count mod T: spent token met again
def modT(Tm):
    # record asked once (token count 0 -> 1); then a rider probe known in both digits meets the same token again and again; which meeting shows p?
    for m in range(1,3*Tm+3):
        seen=set()
        for x,p,d in product(range(3),repeat=3):
            rec=[0,x,p];t=1%Tm;D=p;rec[2]=d;h=[0,0,0];hist=[]
            for k in range(m):
                turn(h)
                if t==0: h[0]=(h[0]+h[1])%q;h[2],D=D,h[2]
                t=(t+1)%Tm;hist.append(h[0])
            seen.add((x,p,tuple(hist)))
        by={}
        for x,p,H in seen: by.setdefault((x,H),set()).add(p)
        if max(map(len,by.values()))==1: return m
    return None
print("count mod T, meetings of one rider with the spent token until the partner digit is a fact:",{T_:modT(T_) for T_ in(1,2,3,4,5,8)})
