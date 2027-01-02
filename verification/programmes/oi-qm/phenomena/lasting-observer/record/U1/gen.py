# random coupled wire networks with isolated outlets. all live cells are wire cells (type 4/2) with a way out of length <= R both...
import sys,random,itertools,subprocess,time
from fan4 import D,CAD
from trace import trace
def net(Q,h,forced,seed,R=10,tmo=10):
    n=[0];cl=[];rnd=random.Random(seed)
    def nv(): n[0]+=1;return n[0]
    g={};l={}
    for x in range(Q):
        for y in range(Q):
            a,b,la,lb=nv(),nv(),nv(),nv()
            for z in range(-2,h+2):
                g[x,y,z]=a if z<0 else b if z>=h else nv();l[x,y,z]=la if z<0 else lb if z>=h else nv()
    nb=lambda c,k:((c[0]+D[k][0])%Q,(c[1]+D[k][1])%Q,c[2]+D[k][2]);like={}
    def lk(a,b):
        k=(min(a,b),max(a,b))
        if k not in like:
            v=nv();like[k]=v;A,B=g[a],g[b]
            if A==B: cl.append([v])
            else: cl.extend([[-v,-A,B],[-v,A,-B],[v,A,B],[v,-A,-B]])
        return like[k]
    ins=[c for c in g if -1<=c[2]<=h];ty={c:nv() for c in ins};mn={}
    rk={c:[nv() for _ in range(R)] for c in ins if 0<=c[2]<h}
    for c in ins:
        N=[nb(c,k) for k in range(6)];K=[lk(c,m) for m in N];L=l[c];LL=[l[m] for m in N];T4=ty[c];out=c[2]<0 or c[2]>=h
        for S in itertools.combinations(range(6),5): cl.append([K[i] for i in S]);cl.append([-K[i] for i in S])
        for S in itertools.combinations(range(6),3): cl.append([-L,-T4]+[-K[i] for i in S]);cl.append([-L,T4]+[K[i] for i in S])
        for k in range(6):
            cl.append([-L,-T4,-K[k],LL[k]]);cl.append([-L,T4,K[k],LL[k]])
            if N[k] in ty: cl.append([-L,-T4,-K[k],ty[N[k]]]);cl.append([-L,T4,K[k],-ty[N[k]]])
            if out: cl.append([-L,-T4,K[k],-LL[k]]);cl.append([-L,T4,-K[k],-LL[k]])
        if out: cl.append([-L,T4])
        E=[];F=[]
        for i in range(6):
            e=nv();cl.extend([[-e,K[i]],[-e,-LL[i]]]);E.append(e);f=nv();cl.extend([[-f,-K[i]],[-f,-LL[i]]]);F.append(f)
        for S in itertools.combinations(range(6),5): cl.append([L]+[E[i] for i in S]);cl.append([L]+[F[i] for i in S])
        if not out:
            cl.append([-L,rk[c][R-1]])
            for i in range(R):
                big=[-rk[c][i],-L]
                for k in range(6):
                    # minor(c,k) and rank(N_k) <= i-1 ; lanes rank 0
                    o2=not(0<=N[k][2]<h)
                    if i==0 and not o2: continue
                    w=nv();big.append(w);cl.append([-w,-T4,K[k]]);cl.append([-w,T4,-K[k]])
                    if not o2: cl.append([-w,rk[N[k]][i-1]])
                cl.append(big)
    for c in forced: cl.append([l[c]])
    s='p cnf %d %d\n'%(n[0],len(cl))+'\n'.join(' '.join(map(str,c))+' 0' for c in cl)+'\n'
    o=subprocess.run(['nice',CAD,'-q','--seed=%d'%seed,'-t',str(tmo)],input=s,capture_output=True,text=True).stdout
    if 's SAT' not in o: return 'UNSAT' if 'UNSAT' in o else 'TIME'
    m=set(int(t) for L_ in o.splitlines() if L_.startswith('v') for t in L_[1:].split())
    return {c:int(g[c] in m) for c in g},{c:int(l[c] in m) for c in g}
def emit(Q,h,o,f):
    g,l=o;f.write('BG %d %d '%(Q,h)+'/'.join(''.join(str(g[x,y,z]) for x in range(Q) for y in range(Q)) for z in range(-1,h+1))+' '+'/'.join(''.join(str(l[x,y,z]) for x in range(Q) for y in range(Q)) for z in range(-1,h+1))+'\n');f.flush()
if __name__=='__main__':
    Q,h,k0,secs,sd=map(int,sys.argv[1:6]);t0=time.time();R=random.Random(sd);cnt={};f=open('nets.txt','a')
    while time.time()-t0<secs:
        sd+=1;forced=[];best=None
        # greedy: add forced cells while satisfiable
        fails=0
        while fails<4:
            c=[(R.randrange(Q),R.randrange(Q),R.randrange(h)) for _ in range(k0)]
            o=net(Q,h,forced+c,sd,tmo=5)
            if isinstance(o,str): fails+=1;cnt[o]=cnt.get(o,0)+1
            else: forced+=c;best=o;forced=[q for q in o[1] if o[1][q] and 0<=q[2]<h] if 0 else forced
            if time.time()-t0>secs: break
        if best:
            g,l=best;lv=sum(l[c] for c in l if 0<=c[2]<h);adj=sum(l[c] and l[((c[0]+1)%Q,c[1],c[2])] and g[c]!=g[((c[0]+1)%Q,c[1],c[2])] for c in l if 0<=c[2]<h)+sum(l[c] and l[(c[0],(c[1]+1)%Q,c[2])] and g[c]!=g[(c[0],(c[1]+1)%Q,c[2])] for c in l if 0<=c[2]<h)
            print(Q,h,'live %d/%d'%(lv,Q*Q*h),'adj',adj,'lanes',sum(l[x,y,z] for x in range(Q) for y in range(Q) for z in (-1,h)),trace(Q,h,0,best),flush=True);emit(Q,h,best,f)
    print(cnt)
