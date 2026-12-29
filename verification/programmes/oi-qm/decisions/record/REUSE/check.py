import numpy as np,random,sys
sys.path.insert(0,'REUSE')
from life import ring,torus
random.seed(1)
# 1: ring, a=1, odd and even: any mixture al*now+be*before of record 0 in a moving 3-cell block to the left and one to the right, for a whole period
def step(M,u,v,q):return v,(M@v-u)%q
bad=n=0;ctrl=0
for L in(9,11,12):
    M=ring(L)
    for q in(2,3,5):
        for al,be in [(1,b) for b in range(q)]+[(0,1)]:
            for _ in range(4):
                u=np.random.default_rng(random.randrange(10**9)).integers(0,q,L);v=np.random.default_rng(random.randrange(10**9)).integers(0,q,L)
                f=(al*v[0]+be*u[0])%q
                kl=(al*u[-1]+be*v[1])%q;kr=(al*u[1]+be*v[-1])%q      # the only two known numbers
                for t in range(q*L):
                    # R_i=now(i+1)-before(i), moves left by one per tick; S_i=now(i-1)-before(i), moves right
                    R=lambda i:v[(i+1-t)%L]-u[(i-t)%L]
                    S=lambda i:v[(i-1+t)%L]-u[(i+t)%L]
                    a=(al*R(-1)-be*R(0)+kl)%q;b=(al*S(1)-be*S(0)+kr)%q
                    n+=2;bad+=(a!=f)+(b!=f);ctrl+=((al*R(-1)-be*R(0))%q!=f)
                    u,v=step(M,u,v,q)
print('1 moving blocks ring 9,11,12 q 2,3,5 all mixtures: checks',n,'wrong',bad,'control without the known number wrong',ctrl)
# 2: non-linear neighbour rule on an even ring: change every digit of one half-world, other half-world must not notice
for L in(12,11):
    ch=0
    for _ in range(200):
        q=5;tab=np.array([[random.randrange(q) for _ in range(q)] for _ in range(q)])
        g=np.random.default_rng(random.randrange(10**9));u=g.integers(0,q,L);v=g.integers(0,q,L);U,V=u.copy(),v.copy()
        for i in range(L):
            if i%2:V[i]=g.integers(0,q)
            else:U[i]=g.integers(0,q)
        for t in range(60):
            for i in range(L):
                if (i+t)%2==0:ch+=v[i]!=V[i]
            u,v=v,(tab[np.roll(v,1),np.roll(v,-1)]-u)%q
            U,V=V,(tab[np.roll(V,1),np.roll(V,-1)]-U)%q
    print('2 any neighbour rule, ring',L,'traces of the unknown half in the known half:',ch)
# 3: product start (now of even cells, before of odd cells known): ticks until the record's now digit is no longer in 2 cells
def life(M,par,q,T):
    n=len(M);F=M.astype(float);U0=np.zeros((n,n));U1=np.eye(n);k=0 # value t = U1 x0 - U0 x-1
    kn0=par==0;out=[]
    for t in range(1,T+1):
        U2=(F@U1-U0)%q;U0,U1=U1,U2
        a=U1;b=-U0%q
        un0=~kn0;un1=kn0.copy()            # unknown columns
        ok=(a[:,un0]==0).all(1)&(b[:,un1]==0).all(1)&(a[:,0]!=0)
        out.append(int(ok.sum()))
    return out
import itertools
for L in(4,5,6,7):
    M,I=torus(L,3);par=np.array([sum(v)%2 for v in I]);print('3 torus',L,'^3 q 5, cells whose value now shows the digit, ticks 1..12:',life(M,par,5,12))
M=ring(11);print('3 ring 11 q 5:',life(M,np.arange(11)%2,5,14))
