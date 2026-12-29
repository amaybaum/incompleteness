# Facts from two DIFFERENT splittings into places. 4 cells, pairing over F_q. Digits = vectors (x1..x4,p1..p4).
import itertools,sys
def run(q):
    n=4
    def w(a,b): return sum(a[i]*b[i+n]-a[i+n]*b[i] for i in range(n))%q
    X=lambda *c:[c[i]%q for i in range(4)]+[0]*4
    P=lambda *c:[0]*4+[c[i]%q for i in range(4)]
    # later digits that carry: record x, record p; the three known start digits (one per helper)
    x=X(1,1,0,0); p=P(1,0,1,0)                # row 1 ; column 1
    k=[X(1,1,-1,-1),P(1,-1,1,-1),X(1,-1,-1,1)] # known: x row1 = x row2 ; p column1 = p column2 ; third
    if q==2: k[2]=X(1,0,1,0)
    if q!=2: k[2]=None
    ks=[v for v in k if v]
    if q!=2:
        # search a third known digit unpaired with everything and independent
        for v in itertools.product(range(q),repeat=8):
            if any(v) and all(w(v,u)==0 for u in [x,p]+ks) and rank(ks+[list(v)],q)==3: ks.append(list(v)); break
    ok=[w(x,p)%q!=0]+[w(u,v)==0 for u in ks for v in ks+[x,p]]+[rank(ks+[x,p],q)==5]
    def fixes(cells,t): # some digit living on `cells` equals t plus known digits
        E=[[int(j==i) for j in range(8)] for i in range(8) if i%4 in cells]
        # intersection test: t in span(E)+span(ks)
        return rank(E+ks+[t],q)==rank(E+ks,q)
    print('q',q,'premises',all(ok),'| x fixed by row1,row2:',fixes({0,1},x),fixes({2,3},x),'| p by col1,col2:',fixes({0,2},p),fixes({1,3},p),
      '| one split row1/row2 fixes p:',fixes({0,1},p),fixes({2,3},p),'| single cells fix x:',[fixes({i},x) for i in range(4)])
def rank(M,q):
    M=[r[:] for r in M]; r=0
    for c in range(8):
        i=next((i for i in range(r,len(M)) if M[i][c]%q),None)
        if i is None: continue
        M[r],M[i]=M[i],M[r]; inv=pow(M[r][c],-1,q); M[r]=[a*inv%q for a in M[r]]
        for j in range(len(M)):
            if j!=r: f=M[j][c]; M[j]=[(a-f*b)%q for a,b in zip(M[j],M[r])]
        r+=1
    return r
run(2); run(3)
