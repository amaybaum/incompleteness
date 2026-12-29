import io,contextlib,re
src=open('a1.py').read().split('print("pairs"')[0]; exec(src)
T={}
for l in open('../A/table.txt'):
    r=l.split()
    if r and r[0]=='3': T.setdefault((tuple((int(r[1+2*i]),int(r[2+2*i])) for i in range(3)),int(r[7])),set()).add(r[8])
# moves absent from the table though G1 allows them
F=co.defaultdict(set); g1=co.Counter(); g0=co.Counter()
E_=co.defaultdict(list)
for x in TR:
    for w in W[3]:
        y=go(x,w,-1)
        if not ok(y): continue
        th=ke(w)-2*min(nb(x),nb(y))
        if len(groups(y))==1: E_[mom(w)].append((th,canon(y),x))
        for E in range(-4,4):
            g0[E]+=E>=ke(w)-2*nb(x)
            if E>=th:
                g1[E]+=1
                if w not in T.get((x,E),()): F[E].add((x,w))
print("states E: as stated, G1, extra forbidden",[(E,g0[E],g1[E],len(F[E])) for E in range(-4,4)])
for E in range(-4,3): print("forbidden at",E,"but allowed again at",E+1,len(F[E]-F[E+1]),"newly forbidden",sum((x,w) not in F[E] and E>=ke(w)-2*min(nb(x),nb(go(x,w,-1))) for x,w in F[E+1]))
rot=lambda x:canon([(-p[1],p[0]) for p in x]); rw=dict(zip('01234','03421'))
def turn(x,w):
    z=sorted(((-p[1],p[0]),rw[c]) for p,c in zip(x,w)); return canon([a for a,_ in z]),''.join(c for _,c in z)
def mir(x,w):
    m=dict(zip('01234','01243')); z=sorted(((p[0],-p[1]),m[c]) for p,c in zip(x,w)); return canon([a for a,_ in z]),''.join(c for _,c in z)
print("forbidden set at E=3: quarter turn also forbidden",sum(turn(*q) in F[3] for q in F[3]),"mirror",sum(mir(*q) in F[3] for q in F[3]),"of",len(F[3]))
# minimum by linear programming (flow matrix, so whole-number optimum)
try:
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    tot=0;nr=0
    for P in((1,0),(1,1),(2,0),(2,1),(3,0)):
        row=[]
        for E in sorted({t for t,_,_ in E_[P]}):
            d=co.Counter()
            for x in TR:
                for w in W[3]:
                    if mom(w)!=P: continue
                    for s in(-1,1):
                        y=go(x,w,s)
                        if ok(y) and E>=ke(w)-2*min(nb(x),nb(y)): d[x]-=s
            e=[q for q in E_[P] if q[0]<=E]; ix={x:i for i,x in enumerate(TR)}; m=len(e)
            A=coo_matrix((np.r_[np.ones(m),-np.ones(m)],(np.r_[[ix[q[2]] for q in e],[ix[q[1]] for q in e]],np.r_[np.arange(m),np.arange(m)])),shape=(len(TR),m))
            r=linprog(np.ones(m),A_eq=A,b_eq=[d[x] for x in TR],bounds=(0,1),method='highs'); row.append((E,r.status,r.fun)); tot+=r.fun or 0
            nr+=sum(mom(w)==P for x,w in F[min(E,3)])
        print(P,row)
    print("LP minimum total",tot,"forbidden in table same P,E",nr)
except ImportError as q: print(q)
# one or two particles beside a frozen cell, G1
for S_ in([((0,0),)],PR):
    n=v=0
    for x in S_:
        for f in {(p[0]+i,p[1]+j) for p in x for i in range(-2,3) for j in range(-2,3) if 0<abs(i)+abs(j)<=2}-set(x):
            n+=1; C=co.defaultdict(lambda:([],[]))
            for w in W[len(x)]:
                for s in(0,1):
                    y=go(x,w,2*s-1)
                    if ok(y+(f,)): C[mom(w)][s].append(ke(w)-2*min(nb(x+(f,)),nb(y+(f,))))
            v+=any(sorted(a)!=sorted(c) for a,c in C.values())
    print("frozen cases",n,"violated",v)
