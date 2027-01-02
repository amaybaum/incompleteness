"""Exact law of the content of the 2x2x2 cube (one parity class), rule q=2, d=3, uniform independent surroundings.
state = (E: values of the 4 even corners on the older slice, O: values of the 4 odd corners on the newer slice).
Step 1 renews E, step 2 renews O, step 3 renews E again (first time that anything can come back)."""
import numpy as np, itertools
h=lambda S:((S+1)//3)&1
corn=list(itertools.product((0,1),repeat=3))
EV=[c for c in corn if sum(c)%2==0]; OD=[c for c in corn if sum(c)%2==1]
def nbrs(p):
    for i in range(3):
        for s in(1,-1):
            q=list(p);q[i]+=s;yield tuple(q)
insE=[[OD.index(n) for n in nbrs(p) if n in OD] for p in EV]
insO=[[EV.index(n) for n in nbrs(p) if n in EV] for p in OD]
outO=[[n for n in nbrs(p) if n not in EV] for p in OD]   # outside neighbours of odd corners: even-parity sites?
allO=[n for l in outO for n in l]; assert len(set(allO))==12
bits=lambda x,n:[(x>>i)&1 for i in range(n)]
C3=[1,3,3,1]
def new_counts(I): # number of 8 outside triples giving new parity 1
    return sum(C3[k] for k in range(4) if h(I+k))
def renew(old,inside):  # law of 4 new bits as counts /8^4
    p=[]
    for o,I in zip(old,inside):
        c=new_counts(I); p.append((8-c,c) if o==0 else (c,8-c))
    return p
# table for one even corner p at step 3:
# f[p][x_{t+1}(p)][I at t (O old)][I' at t+2][ six bits of allO adjacent ][ E old value ][ new value ] = count over 9 free bits,
# joint with the first new value E1[p], which is part of the path.
def corner_table():
    tabs=[]
    for p in EV:
        outs=[n for n in nbrs(p) if n not in OD]
        shared=[[m for m in nbrs(n) if m in allO] for n in outs]
        same=[[m for m in nbrs(n) if m!=p and sum(1 for k in outs if m in list(nbrs(k)))==2] for n in outs]
        priv=[[m for m in nbrs(n) if m!=p and m not in shared[i] and m not in same[i]] for i,n in enumerate(outs)]
        ss=sorted({m for l in same for m in l}); assert len(ss)==3 and all(len(l)==2 for l in shared) and all(len(l)==1 for l in priv)
        idx=[[allO.index(m) for m in l] for l in shared]
        T=np.zeros((2,2,4,4,3,3,3),dtype=np.int64)   # [e0][e1][... I0][I2][sums of shared bits] -> need e2 too
        T=np.zeros((2,4,4,3,3,3,2,2),dtype=np.int64) # e0,I0,I2,s1,s2,s3 -> e1,e2 counts of 2^9
        for e0 in(0,1):
          for I0 in range(4):
            for b in range(8):
              bb=bits(b,3); e1=h(I0+sum(bb))^e0
              for s in itertools.product(range(3),repeat=3):
                for c in range(64):
                  cc=bits(c,6); 
                  nb=[h(e1+s[i]+cc[i]+sum(cc[3+ss.index(m)] for m in same[i]))^bb[i] for i in range(3)]
                  for I2 in range(4):
                    T[(e0,I0,I2)+s+(e1,h(I2+sum(nb))^e1)]+=1
        tabs.append((T,idx))
    return tabs
TB=corner_table()
B12=np.array([bits(x,12) for x in range(4096)])
CO=np.array([[sum(B12[k][3*j:3*j+3]) for j in range(4)] for k in range(4096)]) # sum of outside nbrs of each odd corner at t+1
def laws(E0,O0):
    """exact counts: L1[E1] /8^4 (O0 unchanged), L2[E1,O2] /8^8, L3[E3,O2] / 2^48"""
    p=renew(E0,[sum(O0[i] for i in l) for l in insE])
    L1=np.array([np.prod([p[i][b] for i,b in enumerate(bits(e,4))]) for e in range(16)],dtype=object)
    L2=np.zeros((16,16),dtype=object); L3=np.zeros((16,16),dtype=object)
    for e1 in range(16):
        E1=bits(e1,4)
        r=renew(O0,[sum(E1[i] for i in l) for l in insO])
        for o2 in range(16):
            O2=bits(o2,4); L2[e1,o2]=L1[e1]*int(np.prod([r[i][b] for i,b in enumerate(O2)]))
            ok=np.ones(4096,dtype=bool)
            for j in range(4):
                Ij=sum(E1[i] for i in insO[j]); ok&=(((Ij+CO[:,j]+1)//3&1)^O0[j])==O2[j]
            k=np.flatnonzero(ok)
            fac=[]
            for i in range(4):
                T,idx=TB[i]; s=[B12[k][:,a].sum(1) for a in idx]
                fac.append(T[E0[i],sum(O0[m] for m in insE[i]),sum(O2[m] for m in insE[i])][s[0],s[1],s[2],E1[i]]) # (len k,2)
            for e3 in range(16):
                b=bits(e3,4)
                L3[e3,o2]+=int((fac[0][:,b[0]]*fac[1][:,b[1]]*fac[2][:,b[2]]*fac[3][:,b[3]]).sum())
    return L1,L2,L3
def tv(a,b,N): 
    from fractions import Fraction
    return Fraction(int(abs(a-b).sum()),2*N)
if __name__=="__main__":
    import time;t=time.time()
    L=[[laws(bits(e,4),bits(o,4)) for o in range(16)] for e in range(16)]
    assert all(int(x[2].sum())==2**48 for r in L for x in r)
    print('laws',time.time()-t)
    A3=np.array([[x[2].ravel().astype(float)/2**48 for x in r] for r in L]).reshape(256,256)
    A2=np.array([[x[1].ravel().astype(float)/2**24 for x in r] for r in L]).reshape(256,256)
    np.save('A3.npy',A3);np.save('A2.npy',A2)
    T3=.5*abs(A3[:,None]-A3[None]).sum(-1);T2=.5*abs(A2[:,None]-A2[None]).sum(-1)
    D=T3-T2; i=np.argsort(-D.ravel())[:12]
    for j in i:
        a,b=divmod(int(j),256); 
        x,y=L[a//16][a%16],L[b//16][b%16]
        print('E0,O0 =',bits(a//16,4),bits(a%16,4),'|',bits(b//16,4),bits(b%16,4),'TV1..3',tv(x[0],y[0],8**4) if a%16==b%16 else 1,float(tv(x[1],y[1],8**8)),float(tv(x[2],y[2],2**48)))
    print(tv(L[a//16][a%16][1],L[b//16][b%16][1],8**8),tv(L[a//16][a%16][2],L[b//16][b%16][2],2**48))
