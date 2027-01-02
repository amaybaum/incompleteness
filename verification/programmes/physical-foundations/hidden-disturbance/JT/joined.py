"""World J (= A1's hand-over world while joined) and world P: C1's eight rules; B1's conditional contact against exclusion.  Samples."""
import sys; sys.dont_write_bytecode=True
from battery import *
def flat(k): return sum((flat(x) for x in k),()) if isinstance(k,tuple) else (k,)
def prods(D):                                               # averages of all products of the recorded answers; equal exactly if the laws are equal
    K=[(flat(k),v) for k,v in D.items()]; n=len(K[0][0]); return [sum(v*np.prod([k[i] for i in range(n) if m>>i&1]) for k,v in K) for m in range(1,2**n)]
def same(w,A,B): return A=={k:v for k,v in B.items()} if w.exact else max(abs(x-y) for x,y in zip(prods(A),prods(B)))<.16
def c1(w,name):
    PA=[(0,1),(0,2),(1,2)]; bad={}; st=((X,1),)*3; pi=lambda r:r
    pre=[]
    for rd in ([],[0],[1],[0,1],[1,0]):
        for tu in range(4): pre.append(([c(0,1,Z) if k==0 else c(1,2,Z) for k in rd]+[t(0)]*tu,rd))
    def L(pl,rd,q,f):                                       # law of (f(answers), note n, note m), averages of products = whole law
        k=len(rd); return law(w,st,pl+q,lambda r:(f(r[k:]),)+tuple(r[rd.index(a)] if a in rd else 1 for a in (0,1)))
    mark=lambda n,e:bad.setdefault(n,set()).add(e) if e else bad.setdefault(n,set())
    full=lambda p:[c(p[0],p[1],k) for k in range(3)]
    ok=lambda A,B:same(w,A,B)
    for pl,rd in pre:
        nm=''.join('ZZ12 ' if a==0 else 'ZZ23 ' for a in rd)+'t'*sum(a[0]=='t' for a in pl)
        for p in PA:
            o=3-sum(p); base=None
            for q in range(3):
                F_=full(p)+[s(o,q)]; A=L(pl,rd,F_,pi); mark('constant product',None if all(r[0][0]*r[0][1]*r[0][2]==-1 for r,x in A.items() if x>.002) else nm)
                B={}; 
                for r,x in A.items(): k=(r[0][:3],)+r[1:]; B[k]=B.get(k,0)+x
                if base is None: base=B
                mark('silent',None if ok(B,base) else nm)
                for k in range(3):
                    U={}
                    for r,x in A.items(): z=((r[0][k],r[0][3]),)+r[1:]; U[z]=U.get(z,0)+x
                    V=L(pl,rd,[s(p[0],k),s(p[1],k),s(o,q)],lambda r:(r[0]*r[1],r[2])); mark('sum rule',None if ok(U,V) else nm+':'+'XYZ'[k]*2+str(p))
        if sum(a[0]=='t' for a in pl)==0 and len(rd)<2:     # a further reading
            for a,p in ((0,(0,1)),(1,(1,2))):
                if a in rd: continue
                o=3-sum(p); n2=rd+[a]; p2=pl+[c(p[0],p[1],Z)]; un=lambda D:{k:v for k,v in D.items()}
                for q in range(3):
                    drop=lambda D,i:{kk:sum(v for k,v in D.items() if (k[0],k[2-i])==kk) for kk in {(k[0],k[2-i]) for k in D}}
                    A=L(p2,n2,full(p)+[s(o,q)],pi); B=L(pl,rd,full(p)+[s(o,q)],pi)
                    mark('gentle, same pair',None if ok(drop(A,a),drop(B,a)) else nm+'+'+str(p)+'XYZ'[q])
                    mark('repeatable',None if all(k[0][2]==k[1+a] for k,x in A.items() if x>.002) else nm)
                    A=L(p2,n2,[s(p[0],Z),s(p[1],Z),s(o,q)],pi); B=L(pl,rd,[s(p[0],Z),s(p[1],Z),s(o,q)],pi)
                    mark('gentle, overlapping',None if ok(drop(A,a),drop(B,a)) else nm+'+'+str(p)+'XYZ'[q])
        if sum(a[0]=='t' for a in pl)<3:
            for q in I.product(range(3),repeat=3):
                o,g=({X:Y,Y:X,Z:Z}[q[0]],-1 if q[0]==Y else 1)
                A=L(pl+[t(0)],rd,[s(0,q[0]),s(1,q[1]),s(2,q[2])],pi); B=L(pl,rd,[s(0,o),s(1,q[1]),s(2,q[2])],lambda r:(g*r[0],r[1],r[2])); mark('quarter turn',None if ok(A,B) else nm)
    print('==',name,": C1's rules on",len(pre),'preparations; start: yes;','; '.join('%s: %s'%(k,'yes' if not v else 'NO '+str(len(v))+' e.g. '+sorted(v)[0]) for k,v in bad.items()))
def cond(form,R,turns,conditional,plans,M=500,L=4):
    sys.path.insert(0,sys.path[0]+'/../A1')
    """search for records that fix two different letters of one body.  form 'recoil': kicks are the slopes of f=(1+z_c)z_a/2; 'exchange': opposite twists round own poles"""
    import poles as P, remainder as Rm
    A=P.AX; rng=np.random.default_rng(3); best=(0,None); hit=0; h=1 if form=='recoil' else -1
    acts=[s(i,k) for i in (0,1) for k in range(3)]+[c(0,1,k,l) for k in range(3) for l in range(3)]; K=[('d',i,1-i,k,l) for i in (0,1) for k in range(3) for l in range(3)]
    if conditional: acts=acts+K
    for n in range(plans):
        if conditional and n<36: pl=[K[n%18]]; st=[((X,Y,Z)[n//18],1),(X,1)]
        else: pl=[acts[j] for j in rng.integers(0,len(acts),rng.integers(2,L+1))]; st=[(int(a),1) for a in rng.integers(0,3,2)]
        w=Rm.W(M,[A[k] for k,_ in st],R); code=np.zeros(M,int)
        for a in pl:
            tt=rng.uniform(0,2*np.pi*turns,M); q=((a[1],A[a[2]]),) if a[0]=='s' else ((a[1],A[a[3]]),(a[2],A[a[4]])); sd=[w.move(i,m) for i,m in q]
            if a[0]=='s': r=sd[0]; P.turn(w.S,a[1],q[0][1],tt)
            else:
                i,j=a[1],a[2]; u=w.g[i]|w.g[j]
                for k in u: w.g[k]=u
                if a[0]=='c': r=sd[0]*sd[1]; P.turn(w.S,i,q[0][1],tt*sd[1]); P.turn(w.S,j,q[1][1],h*tt*sd[0])
                else:
                    r=(1+sd[0])/2*sd[1]; P.turn(w.S,j,q[1][1],tt*(1+sd[0])/2); P.turn(w.S,i,q[0][1],tt*sd[1]/2 if h==1 else -tt*(1+sd[0])/2*sd[1])
            code=3*code+r.astype(int)+1
        top=0
        for v in np.unique(code):
            m=code==v
            if m.mean()<.08: continue
            for b in (0,1):
                g=sorted(abs(np.where(abs(x:=w.S[0][m,b] @ A[k])>P.E,np.sign(x),np.where(abs(y:=w.S[1][m,b] @ A[k])>1e-6,np.sign(y),0)).mean()) for k in range(3)); top=max(top,g[1])
        hit+=top>.97
        if top>best[0]+.02: best=(top,(st,pl))
    print('exclusion, %s, remainder %s, device unknown over %d turn(s), %s: %d plans; plans after which a record fixes two letters of one body: %d; largest second average %.2f%s'%(form,'handed over' if R else 'lost',turns,'with conditional contact' if conditional else 'without',plans,hit,best[0],', e.g. %s'%(best[1],) if hit else ''))
if __name__=='__main__':
    if sys.argv[1]=='rules': c1(worldP(-1,1,1500),'world J'); c1(Ledger(),'ledger (control)')
    else:
        N=int(sys.argv[2])
        for f,R in (('recoil',0),('exchange',1)):
            cond(f,R,1,False,N); cond(f,R,1,True,N)
        cond('recoil',0,8,True,N)
