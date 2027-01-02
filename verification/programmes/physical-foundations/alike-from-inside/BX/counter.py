"""A simpler own-contents law: every ball counts how often it has served.  No names, no keys, no memory of partners.
Contact (i read by j along t): if j has served 0 times and i hasn't served (count <= 0), marks are exchanged as in the one-to-one mark world and the pointer of j shows the answer; the count of j ALWAYS goes up by one.
Looks are free here: every pointer may be seen at any time without touching anything.  And the 17/8 numbers by an own calculation."""
from fractions import Fraction as F
from itertools import product
import numpy as np
yes=lambda x,t:(x-t+1)%6<3
def con(s,i,j,t,M=None):
    (x,a,p),(d,c,q)=s[i],s[j]; l=list(s)
    if c==0 and a<=0: no=0 if yes(x,t) else 1; l[i]=((d+3*no)%6,a,p); d,q=x,q^no
    c+=1
    if M and c>M//2: c-=M
    l[j]=(d,c,q); return tuple(l)
for M in(4,6):
    rg=[c for c in range(-M,M+1) if -M//2<c<=M//2]; A=list(product(product(range(6),rg,(0,1)),repeat=2)); im={con(s,0,1,1,M) for s in A}
    s0=((2,0,0),(1,0,0)); n,s=1,con(s0,0,1,1,M)
    while s!=s0: s=con(s,0,1,1,M); n+=1
    print(f"counts on a dial of {M}: one-to-one on all {len(A)} contents of two balls: {len(im)==len(A)}; the same contact returns to the start after {n}")
ev=lambda k:{(k+u+h)%6:F(1,8)*(2 if u==0 else 1) for u in(-1,0,1) for h in(0,3)}
cl=lambda k:{(k-1)%6:F(1,4),k%6:F(1,2),(k+1)%6:F(1,4)}
def start(k,hs): return {((x,0,0),)+tuple((y,0,0) for y in ys):p*np.prod([h[y] for h,y in zip(hs,ys)]) for x,p in ev(k).items() for ys in product(*hs)}
def best(mu,nu,acts,n,memo):        # adaptive, all pointers and counts seen after every contact
    if mu==nu: return F(0)
    k=(n,frozenset(mu.items()),frozenset(nu.items()))
    if k in memo: return memo[k]
    sp=lambda m:{o:{s:p for s,p in m.items() if tuple(b[1:] for b in s)==o} for o in {tuple(b[1:] for b in s) for s in m}}
    a,b=sp(mu),sp(nu); now=sum(abs(sum(a.get(o,{}).values())-sum(b.get(o,{}).values())) for o in set(a)|set(b))/2
    if n:
        r=F(0)
        for o in set(a)|set(b):
            x,y=a.get(o,{}),b.get(o,{}); m=abs(sum(x.values())-sum(y.values()))/2
            for g in acts:
                f=lambda d:{con(s,*g):0 for s in d}
                u={};v={}
                for s,p in x.items(): z=con(s,*g); u[z]=u.get(z,0)+p
                for s,p in y.items(): z=con(s,*g); v[z]=v.get(z,0)+p
                m=max(m,best(u,v,acts,n-1,memo))
            r+=m
        now=max(now,r)
    memo[k]=now; return now
G=[(i,j,t) for i in range(3) for j in range(3) if i!=j for t in range(3)]
for nm,hs in(("aligned helpers",[cl(1),cl(2)]),("exactly known helpers",[{1:F(1)},{5:F(1)}])):
    for L in(1,2,3): print(f"counter law, 3 balls, {nm}, every adaptive plan of {L} contacts, free looks: even-0 against even-60: {best(start(0,hs),start(1,hs),G,L,{})}")
# 17/8: plain 8-dimensional calculation
v=lambda a:np.array([np.cos(np.radians(a)/2),np.sin(np.radians(a)/2)]); P=lambda a:np.outer(v(a),v(a)); I=np.eye(2); X=np.array([[0,1],[1,0]])
k3=lambda a,b,c:np.kron(np.kron(a,b),c)                      # body, device, second body
psi=k3(v(0),[1,0],v(0)).ravel(); U=k3(P(60),I,I)+k3(I-P(60),X,I); V=k3(I,I,P(60))+k3(I,X,I-P(60)); psi=U @ psi
S=lambda a:2*P(a)-I; Zd=np.diag([1,-1]); E=lambda w,O:w @ O @ w
r=[E(psi,k3(S(0),Zd,I)),E(psi,k3(S(120),Zd,I)),E(V @ psi,k3(S(0),I,S(0))),E(V @ psi,k3(S(120),I,S(0)))]
print("quantum averages",np.round(r,6),"combination",round(r[0]+r[1]+r[2]-r[3],6),"; the same state with the best questions allows",round(2*(1+4*.75*.25)**.5,4))
# lock world (and every world in which a used device does nothing to a second body), exact
tot=[F(0)]*4; A=lambda m,t:1 if yes(m,t) else -1
for x,p in cl(0).items():
    for y,w in cl(1).items():
        z=1 if yes(x,1) else -1; b=y if z==1 else (y+3)%6
        for i,val in enumerate((A(b,0)*z,A(b,2)*z,A(b,0),A(b,2))): tot[i]+=p*w*val
print("lock world: averages",[str(t) for t in tot],"combination",tot[0]+tot[1]+tot[2]-tot[3])
