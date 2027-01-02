# Checks for the paper statements. A cell is a site with x = value now (v), p = value before (u).
import itertools, random
import numpy as np
random.seed(2)
def law(A,q,z,n):                       # one step (u,v) -> (v, A v - u)
    u,v=z[:n],z[n:]; return np.concatenate([v,(A @ v-u)%q])
def give_take(A,q,n):                   # x-part and p-part of the contact i<->j split off: u -= A v
    # contact matrix K on (u,v); chain of now-values onto before-values and the way back
    I=np.eye(n,dtype=int); K=np.block([[I,-A],[0*A,I]])%q
    J=np.block([[0*I,I],[-I,0*I]])
    return bool((((K.T @ J @ K)-J)%q==0).all())
def onto(A,q,n):
    return len({tuple(law(A,q,np.array(z),n)) for z in itertools.product(range(q),repeat=2*n)})==q**(2*n)
for q,n in((2,4),(3,3),(5,2)):
    sym=np.zeros((n,n),int)
    for i in range(n): sym[i,(i+1)%n]+=1; sym[i,(i-1)%n]+=1
    one=np.zeros((n,n),int); 
    for i in range(n): one[i,(i+1)%n]=1
    if n==2: one=np.array([[0,1],[0,0]])
    if n==4 or n==3: one[n-1,0]=0
    print("q",q,"n",n,"symmetric links: one-to-one",onto(sym,q,n),"give and take",give_take(sym,q,n),
          "| one-way links: one-to-one",onto(one,q,n),"give and take",give_take(one,q,n))
# all 0/1 link tables on 3 sites
c=[0,0,0]
for b in itertools.product((0,1),repeat=9):
    A=np.array(b).reshape(3,3); s=bool((A==A.T).all()); g=give_take(A,3,3); c[0]+=1; c[1]+=s; c[2]+=(s==g)
print("3 sites, q=3: tables",c[0],"symmetric",c[1],"give-and-take exactly when symmetric in",c[2])
# switched link: site c decides whether a and b touch; take for a,b but none for c
def sw(z,back):
    ua,va,ub,vb,uc,vc=z; return ((ua-vc*vb)%2,va,(ub-vc*va)%2,vb,(uc-back*va*vb)%2,vc)
def local_form(f):                      # does the map keep the pairing of small changes (all pairs of single changes)?
    J=lambda d,e: sum(d[2*i]*e[2*i+1]-d[2*i+1]*e[2*i] for i in range(3))%2
    for z in itertools.product((0,1),repeat=6):
        D=[]
        for k in range(6):
            w=list(z); w[k]^=1; D.append([(a-b)%2 for a,b in zip(f(tuple(w)),f(z))])
        E=np.eye(6,dtype=int)
        if any(J(D[k],D[l])!=J(E[k],E[l]) for k in range(6) for l in range(6)): return False
    return True
for back in(0,1):
    f=lambda z:sw(z,back)
    print("switched link, kick on switch",back,": one-to-one",len({f(z) for z in itertools.product((0,1),repeat=6)})==64,"gives and takes for all three",local_form(f))
# averages reachable by linear maps from blank or even digits, two-valued
vals=set()
for _ in range(3000):
    k=random.randint(0,4); G=np.array([[random.randint(0,1) for _ in range(k)] for _ in range(2)]).reshape(2,k); o=np.array([random.randint(0,1) for _ in range(2)])
    P=[tuple((G @ np.array(s,dtype=int).reshape(k)+o)%2) for s in itertools.product((0,1),repeat=k)]
    vals.add(tuple(sum(1-2*((a*x+b*p)%2) for x,p in P)/len(P) for a,b in((1,0),(0,1),(1,1))))
print("linear from blank/even: (x,p,y) averages",sorted(vals))
# definite digits with y = x+p, counts out of N: largest r with averages (r,r,0)
for N in(4,8,12,16):
    print("N",N,"largest r, y = x+p:",max((n00+n01-n10-n11)/N for n00 in range(N+1) for n01 in range(N+1-n00) for n10 in range(N+1-n00-n01) for n11 in [N-n00-n01-n10] if n00+n01-n10-n11==n00+n10-n01-n11 and n00+n11==n01+n10),
      "| y a digit of its own:",1.0)
