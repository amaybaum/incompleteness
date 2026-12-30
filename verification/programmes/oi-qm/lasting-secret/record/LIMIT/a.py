# checks for statements 1, 2 and 5
import random, itertools
from fractions import Fraction as F
random.seed(1)
# random finite worlds: N states, A's acts g[x], B's acts b[y] one-to-one, noting n one-to-one, answers +-1
worst=F(9); tight=0; over2=0; viol=0
def perm(N):
    p=list(range(N)); random.shuffle(p); return p
def inv(p):
    q=[0]*len(p)
    for i,j in enumerate(p): q[j]=i
    return q
def test(N,mu,g,s,b,r,note):
    # B: act 0, answer, noting (changes hidden part), undo act 0, act 1, answer
    bi=inv(b[0]); E=[[0,0],[0,0]]; d=[F(0),F(0)]; eq=[F(0),F(0)]
    for x in (0,1):
        for z in range(N):
            w=g[x][z]; r0=r[0][b[0][w]]; r1=r[1][b[1][w]]
            r1n=r[1][b[1][bi[note[b[0][w]]]]]
            E[x][0]+=mu[z]*s[x][z]*r0; E[x][1]+=mu[z]*s[x][z]*r1
            d[x]+=mu[z]*(r1!=r1n); eq[x]+=mu[z]*(r0==r1n)
    S=E[0][0]+E[0][1]+E[1][0]-E[1][1]
    return S, eq[0]-eq[1], d
for t in range(60000):
    N=random.choice([2,3,4,5]); mu=[F(random.randint(0,3)) for _ in range(N)]; m=sum(mu)
    if not m: continue
    mu=[u/m for u in mu]
    pm=lambda:[random.choice([1,-1]) for _ in range(N)]
    note=perm(N) if t%2 else list(range(N))
    S,e,d=test(N,mu,[perm(N),perm(N)],[pm(),pm()],[perm(N),perm(N)],[pm(),pm()],note)
    gap=2+2*abs(e)+2*sum(d)-S; worst=min(worst,gap); viol+=gap<0; over2+=S>2; tight+=(gap==0 and S>2)
print("S<=2+2e+2(d0+d1): violations",viol,"smallest gap",worst,"worlds with S>2",over2,"of them exactly at the limit",tight)
# control: leave out e and d
# statement 5: box world (x,y,l): a=l, b=l+xy ; acts keep the far shown digit
st=list(itertools.product((0,1),(0,1),(0,1),(0,1)))  # x,y,a,b
start=[z for z in st if (z[2]^z[3])==(z[0]&z[1])]
def ta(z): x,y,a,b=z; return (x^1,y,a^y,b)
def tb(z): x,y,a,b=z; return (x,y^1,a,b^x)
allok=all((ta(z) in start) and (tb(z) in start) for z in start) and len({ta(z) for z in start})==8==len({tb(z) for z in start})
sig=0;Smin=9
cur=[z for z in start if z[0]==z[1]==0]
seen=0
for L in range(0,13):
    for w in itertools.product((ta,tb),repeat=L):
        c=cur
        for f in w: c=[f(z) for z in c]
        seen+=1; sig+= sum(z[3] for z in c)!=1 or sum(z[2] for z in c)!=1
def Ebox(x,y): 
    c=[z for z in start if z[:2]==(x,y)]; return F(sum((-1)**(z[2]^z[3]) for z in c),len(c))
print("box world: states",len(start),"closed, one-to-one",allok,"plans",seen,"one-time signals",sig,"S =",Ebox(0,0)+Ebox(0,1)+Ebox(1,0)-Ebox(1,1))
# one clean note: B notes b at y=0, turns, compares
for x in (0,1):
    c=[z for z in start if z[0]==x and z[1]==0]; print(" A chose",x,"-> B's note and later digit equal in",sum(tb(z)[3]==z[3] for z in c),"of",len(c))
# statement 2: S<=2+4q+2e, all worlds: random no-structure distributions over answers for each (x,y) with B's chances per (x,y)
bad=0;tg=0
for t in range(40000):
    # P[x][y] on (a,b)
    P={}
    for x in (0,1):
        for y in (0,1):
            v=[random.choice([0,0,1,1,2,5]) for _ in range(4)]
            if not sum(v): v[0]=1
            P[x,y]=[F(u,sum(v)) for u in v]
    E=lambda x,y:P[x,y][0]-P[x,y][1]-P[x,y][2]+P[x,y][3]
    pb=lambda x,y:P[x,y][0]+P[x,y][2]   # b=0
    S=E(0,0)+E(0,1)+E(1,0)-E(1,1)
    q=[1-pb(0,0),1-pb(1,0)]; e1=abs(pb(0,1)-pb(1,1))
    gap=2+2*q[0]+2*q[1]+2*e1-S; bad+=gap<0; tg+=gap==0 and S>2
print("S<=2+2(q0+q1)+2e: violations",bad,"exactly at the limit with S>2:",tg)
