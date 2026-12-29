import sys; sys.argv=[sys.argv[0],'none']+sys.argv[1:]
from store import *
w=sys.argv[2]; allg=[np.array(g) for g in itertools.permutations(range(4))]
if w=='all':       # ALL PLANS, memory 1 bit, T=1..4 steps
    for kind in ('shift','lin','rand','fix'):
        for N in (3,4,5,6,7,8):
            res=[]
            for rep in range(3):
                S=2**N; D=np.zeros((1,S,2),np.float32); D[0,0::2,0]=1; D[0,1::2,0]=-1; pf={'shift':lambda:shiftreg(N),'lin':lambda:linear(N),'fix':lambda:rg.permutation(S),'rand':lambda:None}[kind](); o=[]
                for t in range(1,5):
                    pi=rg.permutation(S) if kind=='rand' else pf; E=np.empty_like(D); E[:,pi]=D; E=E.reshape(len(D),S//2,4); q=E.sum(1)
                    o.append(round(float(max(np.abs(q[:,list(a)].sum(1)).max()*0+ (np.abs(q[:,a[0]]+q[:,a[1]])+np.abs(q[:,a[2]]+q[:,a[3]])).max()/S for a in ((0,1,2,3),(0,2,1,3),(0,3,1,2)))),3))
                    if t<4: D=np.unique(np.concatenate([E[:,:,np.argsort(g)] for g in allg]).reshape(-1,2*S),axis=0).reshape(-1,S,2)
                res.append(o)
            print('ALL PLANS memory 1 bit, mixing',kind,'N',N,'best advantage after 1,2,3,4 steps (3 draws):',res,flush=True)
if w=='lin':       # the attack with one memory digit on linear mixings, q=2, solved exactly
    for N in (8,16,32,64,128):
        ok=0;ts=[]
        for rep in range(5):
            while True:
                M=rg.integers(0,2,(N,N)).astype(np.uint8)
                rows=[int(''.join(map(str,r)),2) for r in M]; basis={}; r=0
                for v in rows:
                    while v:
                        h=v.bit_length()
                        if h in basis: v^=basis[h]
                        else: basis[h]=v; r+=1; break
                if r==N: break
            e=np.zeros(N,np.uint8); e[0]=1; f=e.copy(); outs=[]
            basis={}; target=int(''.join(map(str,e)),2); found=None
            for t in range(1,N+1):
                f=(f@M)%2; v=int(''.join(map(str,f)),2); c=1<<t
                while v:
                    h=v.bit_length()
                    if h in basis: v^=basis[h][0]; c^=basis[h][1]
                    else: basis[h]=(v,c); break
                v=target;c=0
                while v and v.bit_length() in basis: b=basis[v.bit_length()]; v^=b[0]; c^=b[1]
                if v==0: found=(t,c); break
            t,c=found; good=0                      # run it: gentle looks, accumulator += output when bit t of c is set
            for _ in range(50):
                s=rg.integers(0,2,N).astype(np.uint8); p=s[0]; acc=0
                for k in range(1,t+1): s=(M@s)%2; acc^=int(s[0])*((c>>k)&1)
                good+=acc==p
            ok+=good; ts.append(t)
        print('linear mixing N',N,': one memory digit gives p after',ts,'steps; right',ok,'of 250',flush=True)
if w=='coll':      # collision number of the store when clean digits are poured in for ever: theorem says mean <= 1 + t (in units of 2^-N)
    for N in (8,10,12):
        S=2**N; res=[]
        for rep in range(20):
            P=np.ones(S)/S; o=[]
            for t in range(1,2*S+1 if N<12 else S+1):
                Q=np.empty(S); Q[rg.permutation(S)]=P; P=np.zeros(S); P[0::2]=Q[0::2]+Q[1::2]
                if t in (1,16,64,256,1024): o.append(round(float((P**2).sum()*S),1))
            res.append(o)
        print('clean digits poured in for ever, N',N,': mean collision number x 2^N after 1,16,64,256,1024 steps:',np.mean(res,0).round(1).tolist(),'(bound 2,17,65,257,1025)',flush=True)
if w=='size':
    for R in (20,40,80):
        for T in (1e3,1e6,1e9):
            A=(R+1)*math.log(2); need=2*(1.5*A+1.5*math.log(T)+.5*math.log(A)-math.log(2*.01))/math.log(2)-1
            print('q=2, outside',R,'digits, steps %g'%T,'error .01: hidden digits enough:',math.ceil(need))
