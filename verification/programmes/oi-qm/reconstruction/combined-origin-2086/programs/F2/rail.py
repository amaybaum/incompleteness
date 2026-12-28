# One uniform law on a ring; two kinds of observer. Exact enumeration + independent integer state-vector check.
from fractions import Fraction as Fr
from itertools import product
from collections import Counter
L=6
# site: carrier (n,q,p) moves right each tick; station (c,r,s): c=0 none,1 Q-contact,2 P-contact
def step(w):
    car,st=w; car=list(map(tuple,car)); st=list(map(tuple,st))
    for i in range(L):
        n,q,p=car[i]; c,r,s=st[i]
        if n and c==1: r^=q; p^=s        # Q-contact: recorder r copies q, hidden s kicks p
        elif n and c==2: r^=p; q^=s      # P-contact: recorder copies p, hidden s kicks q
        car[i]=(n,q,p); st[i]=(c,r,s)
    return tuple(car[-1:]+car[:-1]),tuple(st)
def back(w):
    car,st=w; car=list(car[1:]+car[:1]); st=list(st)
    for i in range(L):
        n,q,p=car[i]; c,r,s=st[i]
        if n and c==1: r^=q; p^=s
        elif n and c==2: r^=p; q^=s
        car[i]=(n,q,p); st[i]=(c,r,s)
    return tuple(car),tuple(st)
E=(0,0,0)
def run(b,a,mode):
    """S at 0 passes stations 0,1 (observer F) and 2 (O, choice b); A at 3 read there (O', choice a).
    linked start q_A=q_S=u, p_A=p_S=v; O's hidden bits fair. mode: 'none' F absent,'fair' F ordinary,'known' F hidden bits 0"""
    T=Counter()
    for u,v,k2,k3,k0,k1 in product((0,1),repeat=6):
        if mode!='fair' and (k0 or k1): continue
        f=mode!='none'
        car=((1,u,v),E,E,(1,u,v),E,E)
        st=((1 if f else 0,0,k0),(2 if f else 0,0,k1),(b,0,k2),(a,0,k3),(0,0,0),(0,0,0))
        w=w0=(car,st)
        for _ in range(3): w=step(w)
        x=w
        for _ in range(3): x=back(x)
        assert x==w0
        s=w[1]; T[(s[0][1],s[1][1],s[2][1],s[3][1])]+=1
    n=sum(T.values()); return {k:Fr(v,n) for k,v in T.items()}
# independent quantum calculation: qubits A,S,R0,R1,R2,R3, integer unnormalised amplitudes
def quantum(b,a,f):
    N=6; amp=[0]*64
    amp[0]=1; amp[0b11]=1             # A=bit0,S=bit1 : |00>+|11>
    def H(j):
        nonlocal amp
        new=[0]*64
        for x in range(64):
            if amp[x]:
                y=x&~(1<<j); sgn=-1 if x>>j&1 else 1
                new[y]+=amp[x]; new[y|1<<j]+=sgn*amp[x]
        amp=new
    def CN(c,t):
        nonlocal amp
        new=[0]*64
        for x in range(64): new[x^((x>>c&1)<<t)]=amp[x]
        amp=new
    def read(cell,rec,kind):
        if kind==2: H(cell)
        CN(cell,rec)
        if kind==2: H(cell)
    if f: read(1,2,1); read(1,3,2)
    read(1,4,b); read(0,5,a)
    T=Counter(); 
    for x in range(64):
        if amp[x]: T[(x>>2&1,x>>3&1,x>>4&1,x>>5&1)]+=amp[x]**2
    n=sum(T.values()); return {k:Fr(v,n) for k,v in T.items()}
for f in (0,1):
    for b,a in product((1,2),repeat=2):
        assert run(b,a,'fair' if f else 'none')==quantum(b,a,f); 
print("law one-to-one along runs; tables for ordinary observers = quantum tables (8 cases): ok")
name={1:'Q',2:'P'}
for mode in('none','fair','known'):
    print(mode)
    for b,a in product((1,2),repeat=2):
        T=run(b,a,mode)
        agree=sum(v for k,v in T.items() if k[2]==k[3])
        # F predicts O' answer: station0 record for Q, station1 for P
        g=sum(v for k,v in T.items() if k[a-1]==k[3])
        print('  O reads',name[b],"O' reads",name[a],'P(agree)=',agree,' P(F right about O\')=',g if mode!='none' else '-')
assert run(1,1,'known')!=quantum(1,1,1)
