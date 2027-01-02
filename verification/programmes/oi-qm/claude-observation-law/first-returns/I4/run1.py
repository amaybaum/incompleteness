from lin import *
rng=np.random.default_rng(int(sys.argv[1]))
def test(name,A,al,q,Ts,ts,kinds,nR=4,verbose=True):
    n=len(A); S=step(A,al,q); O=om(n)
    ctl=np.array_equal((S.T @ O @ S)%q,O%q)
    St=np.eye(2*n,dtype=np.int64); res={}
    for t in range(max(ts)+1):
        if t in ts:
            for T in Ts:
                m=len(T); OT=om(m)
                for kind,x in kinds:
                    K=supply(kind,n,T,q,rng,x)
                    f2=rank(K @ O @ K.T,q) if len(K) else 0
                    dK=len(K); g2=2*((n-m)-(dK-f2)-f2//2)
                    for r in range(nR):
                        if r==0: R=[i for i in range(n) if i in T]
                        elif r==1: R=[i for i in range(n) if A[T[0],i] or i==T[0]]
                        else: R=list(np.nonzero(rng.random(n)<.5)[0])
                        Rc=[i for i in range(n) if i not in R]
                        a=FR(St,R,K,T,q); b=FR(St,Rc,K,T,q)
                        e=len(a)+len(b)-2*m
                        com=not np.any((a @ OT @ b.T)%q)
                        # redundant part = a cap b ; commuting?
                        k=res.setdefault((kind,x),dict(N=0,e=[],com=0,viol=0,f2=f2,g2=g2))
                        k['N']+=1; k['e'].append(e); k['com']+=com
                        k['viol']+= not(-g2<=e<=f2)
        St=(S @ St)%q
    print(name,'q',q,'cells',n,'pairing preserved:',ctl)
    for k,v in res.items():
        u=sorted(set(v['e'])); print('  ',k,'2f',v['f2'],'2g',v['g2'],'N',v['N'],'excess values',{x:v['e'].count(x) for x in u},'mutually commuting',v['com'],'bound violated',v['viol'])
K0=[('c',0),('p',0),('rand',0),('rand',1),('rand',-1),('full',0),('none',0)]
part=sys.argv[2]
if part=='a':
    for q in (2,3,5): test('ring8',torus(8,1),1,q,[[0],[0,1],[0,3]],[0,1,2,3,5,8,13],K0)
if part=='b':
    test('d2L5',torus(5,2),1,3,[[0],[0,1]],[1,2,3,4,6],K0)
    test('d2L4 a=1/2',torus(4,2),2,3,[[0],[0,1]],[1,2,3,5],K0)
    test('d3L3',torus(3,3),1,5,[[0]],[1,2,3],K0)
    test('d3L3 a=1/3',torus(3,3),2,5,[[0]],[1,2,3],K0)
if part=='c':
    test('ring8 directed',torus(8,1,True),1,3,[[0],[0,1]],[0,1,2,3,5,8],K0)
    test('d2L4 directed',torus(4,2,True),1,3,[[0]],[1,2,3,5],K0)
if part=='d':
    q=3;L=5;A=torus(L,2);n=25;S=step(A,1,q);St=np.linalg.matrix_power(S,3)%q
    for j in (1,5,4):
      for kind in ('full','c','p','none'):
        K=supply(kind,n,[j],q,rng); a=FR(St,[0],K,[j],q); b=FR(St,range(1,n),K,[j],q)
        # SM statement: holder cell itself free: remove its rows from K
        K2=K[[i for i in range(len(K)) if not(K[i,0] or K[i,n])]] if len(K) else K
        a2=FR(St,[0],K2,[j],q); b2=FR(St,range(1,n),K2,[j],q)
        print('target',j,'supply',kind,'dims holder/rest',len(a),len(b),'| holder cell free:',len(a2),len(b2),a2.tolist(),b2.tolist())
