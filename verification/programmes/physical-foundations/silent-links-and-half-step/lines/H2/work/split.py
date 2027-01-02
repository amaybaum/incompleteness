# Can the exchanges of tests be realised so that composition is respected (no left-over kick)?  Affine equations over F2 for the lifts of transvections.
import itertools, random, sys
def mk(n,e):
    N=4**n;m=(1<<n)-1;pc=[bin(i).count('1') for i in range(N)]
    om=[[(pc[(p&m)&(q>>n)]+pc[(p>>n)&(q&m)])&1 for q in range(N)] for p in range(N)]
    def ph(p,q):
        if not e:return 0
        r=p^q
        return (pc[(p&m)&(p>>n)]+pc[(q&m)&(q>>n)]+2*pc[(p>>n)&(q&m)]-pc[(r&m)&(r>>n)])%4
    # step about t: q -> q if compatible, else q -> +-(q+t) ; Pauli: i P_t P_q (a real label), toy: no sign
    def step(t,a):
        tab=[]
        for q in range(N):
            if not om[t][q]: r,s=q,0
            else:
                r=q^t; c=(ph(t,q)+1)%4 if e else 0
                assert c%2==0; s=c//2
            tab.append((r,s^om[a][q]))
        return tab
    return N,om,step
def comp(A,B): return [(B[r][0],s^B[r][1]) for r,s in A]      # first A then B
def word(ts,w):
    R=[(q,0) for q in range(len(ts[0]))]
    for i in w: R=comp(R,ts[i])
    return R
def leftover(N,om,tab,n):                                    # tab must be a pure kick: return it as vector
    assert all(r==q for q,(r,_) in enumerate(tab)), 'not a relation'
    v=[tab[1<<k][1] for k in range(2*n)]
    return v
def solve(rows):                                             # rows: (mask, rhs)
    piv={}
    for m,r in rows:
        for b,(pm,pr) in piv.items():
            if m>>b&1: m^=pm;r^=pr
        if m==0:
            if r: return False
            continue
        b=m.bit_length()-1
        for c in list(piv):
            pm,pr=piv[c]
            if pm>>b&1: piv[c]=(pm^m,pr^r)
        piv[b]=(m,r)
    return True
def test(n,e,vecs,rels):
    N,om,step=mk(n,e); k=len(vecs); d=2*n; rows=[]
    base=[step(t,0) for t in vecs]
    for w in rels:
        c=leftover(N,om,word(base,w),n); cols=[]
        for i in range(k):
            for j in range(d):
                if i not in w: cols.append([0]*d); continue
                ts=base[:]; ts[i]=step(vecs[i],1<<j)
                cols.append([x^y for x,y in zip(leftover(N,om,word(ts,w),n),c)])
        for r in range(d): rows.append((sum(cols[i][r]<<i for i in range(k*d)),c[r]))
    return solve(rows)
def coxrel(vecs,om):
    k=len(vecs)
    return [[i,i] for i in range(k)]+[[i,j]*(3 if om[vecs[i]][vecs[j]] else 2) for i in range(k) for j in range(i)]
def find(n,edges,k):
    N,om,_=mk(n,0); random.seed(3)
    E={frozenset(x) for x in edges}
    def rec(v):
        if len(v)==k: return v
        c=list(range(1,N)); random.shuffle(c)
        for t in c:
            if t in v: continue
            if all(om[t][v[i]]==(frozenset((i,len(v))) in E) for i in range(len(v))):
                r=rec(v+[t])
                if r: return r
    return rec([])
if __name__=='__main__':
    # n=1: A2 ; n=2: A5 (S6=Sp(4,2)) ; n=3: E7 with the extra relation (Coxeter element)^9 = 1
    A=lambda k:[(i,i+1) for i in range(k-1)]
    E7=[(0,1),(1,2),(2,3),(3,4),(4,5),(2,6)]
    for n,ed,k,extra in ((1,A(2),2,[]),(2,A(5),5,[]),(3,E7,7,[[0,1,2,3,4,5,6]*9])):
        v=find(n,ed,k)
        for e in (0,1):
            _,om,_=mk(n,e)
            print('n',n,'rule',e,'Coxeter relations solvable',test(n,e,v,coxrel(v,om)),' with extra',test(n,e,v,coxrel(v,om)+extra))
        # sub-diagrams
        if n==3:
            for r in range(2,8):
                for S in itertools.combinations(range(7),r):
                    vs=[v[i] for i in S]
                    if not test(n,1,vs,coxrel(vs,om)): print('  unsolvable sub-diagram',S)
    # commuting steps: smallest obstruction inside sets of pairwise compatible labels / general small sets for n=2,3
    for n in (2,3):
        N,om,_=mk(n,1); found=None
        random.seed(5)
        for r in (2,3,4,5,6,7):
            fails=0;tot=0
            for _ in range(400 if n==3 else 300):
                vs=random.sample(range(1,N),r); tot+=1
                if not test(n,1,vs,coxrel(vs,om)): fails+=1; found=found or vs
            print('n',n,'random sets of',r,'steps: braid/commute relations unsolvable in',fails,'of',tot)
        print('  example',found)
