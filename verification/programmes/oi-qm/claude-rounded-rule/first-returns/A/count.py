import itertools,sys,pickle,time
from collections import Counter,defaultdict
V=[(0,0),(1,0),(-1,0),(0,1),(0,-1)]
def d1(a,b): return abs(a[0]-b[0])+abs(a[1]-b[1])
def bonds(c): return sum(d1(a,b)==1 for a,b in itertools.combinations(c,2))
def canon(c):
    s=sorted(c); o=s[0]; return tuple((a-o[0],b-o[1]) for a,b in s)
def linked(c):
    n=len(c); seen={0}; st=[0]
    while st:
        i=st.pop()
        for j in range(n):
            if j not in seen and d1(c[i],c[j])<=3: seen.add(j); st.append(j)
    return len(seen)==n
OFF=[(i,j) for i in range(-3,4) for j in range(-3,4) if 0<abs(i)+abs(j)<=3]
PAIRS=sorted({canon([(0,0),o]) for o in OFF})
TR=sorted({canon(p+((q[0]+o[0],q[1]+o[1]),)) for p in PAIRS for q in p for o in OFF if (q[0]+o[0],q[1]+o[1]) not in p})
def psym(c):
    r=canon([(-a,-b) for a,b in c]); return r==c
def moves(x,s,excl=True):
    """moves with sign s: other end = x+s*v ; returns P,K,n_other,v,other"""
    for v in itertools.product(V,repeat=len(x)):
        y=[(a[0]+s*w[0],a[1]+s*w[1]) for a,w in zip(x,v)]
        if excl and len(set(y))<len(y): continue
        yield (sum(w[0] for w in v),sum(w[1] for w in v)),sum(w!=(0,0) for w in v),bonds(y),v,y
def spectra(x,k,b,mode,excl=True):
    n=bonds(x); I=defaultdict(Counter);O=defaultdict(Counter)
    for P,K,m,v,y in moves(x,-1,excl): I[P][K*k-b*(n if mode==0 else min(n,m))]+=1
    for P,K,m,v,y in moves(x,+1,excl): O[P][K*k-b*(m if mode==0 else min(n,m))]+=1
    return I,O
def viol(x,k,b,mode,excl=True):
    I,O=spectra(x,k,b,mode,excl); r=[]
    for P in set(I)|set(O):
        ls=sorted(set(I[P])|set(O[P])); ci=co=0
        for e in ls:
            ci+=I[P][e];co+=O[P][e]
            if ci!=co: r.append((P,e,ci,co))
    return r
if __name__=="__main__":
    t=time.process_time()
    print("linked pairs",len(PAIRS),"linked triples",len(TR),"point-symmetric",sum(map(psym,TR)))
    print("c1 b=0,no excl: bad x",sum(bool(viol(x,1,0,0,False)) for x in PAIRS+TR))
    for S,name in((PAIRS,"pairs"),(TR,"triples")):
        w=[(x,viol(x,1,0,0)) for x in S]; w=[z for z in w if z[1]]
        print("c2 b=0 excl",name,"bad x",len(w),"counts",sum(len(z[1]) for z in w),w[:2])
        for k,b in((1,1),(1,2),(2,1),(1,3)):
            for mode in(0,1):
                w=[(x,viol(x,k,b,mode)) for x in S]; w=[z for z in w if z[1]]
                p0=sum(1 for z in w for q in z[1] if q[0]==(0,0))
                print(name,"k,b",k,b,"G%d"%mode,"bad x",len(w),"of which point-sym",sum(psym(z[0]) for z in w),"violated counts",sum(len(z[1]) for z in w),"at P=0:",p0,"max bonds only:",sum(bonds(z[0])==len(z[0])-1 for z in w))
                if (k,b)==(1,2):
                    for z in w[:3]: print("   ",z[0],sorted(z[1])[:6])
    print("time",time.process_time()-t)
