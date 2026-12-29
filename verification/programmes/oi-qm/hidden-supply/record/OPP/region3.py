import random,sys,re
src=open("closed.py").read();exec(src[:src.index("for N in (1,2,3):\n    cnt")])
R=random.Random(11)
base=[(1,0),(0,1),(0,-1),(-1,0),(0,0)];G=[[base[(i-k)%5] for i in range(5)] for k in range(4)]
INFO=[]
def run(A,N,cyc,mode,loose,seed):
    r=random.Random(seed)
    # unknown: s_1..N, r, U.x,U.p ; block and loose cells of the insiders known (0)
    extra=4*cyc if mode=="fresh" else 0
    P0=N+3+extra;D=P0+5+loose;e=lambda i:[int(i==j) for j in range(D)];z=[0]*D
    s=[e(i) for i in range(N)];pp=e(N);U=[e(N+1),e(N+2)];F=Span();n=0;pp=z if mode=='known' else pp;INFO.clear()
    block=[[z,e(P0+i)] for i in range(5)];out=[[z,e(P0+5+i)] for i in range(loose)]+[[U[0],U[1]]]
    for t in range(1,cyc+1):
        if mode!="noswap" or t==1:
            i=r.randrange(5);j=r.randrange(len(out)) if t>1 else len(out)-1;block[i],out[j]=out[j],block[i]
        for k in range(4):
            c=z
            for (u,v),cell in zip(G[k],block):
                if u: c=add(c,cell[0],u)
                if v: c=add(c,cell[1],v)
                cell[0]=add(cell[0],pp,v);cell[1]=add(cell[1],pp,-u)
            F.add(c,n);n+=1
            if mode=="known": pp=z
            elif mode=="fresh": pp=e(N+3+n-1)
            else:
                pp,s[0]=s[0],pp
                s=[[sum(a*v[q_] for a,v in zip(row,s) if a)%q for q_ in range(D)] for row in A]
        INFO.append(len(F.b))
        if F.express(U[0]) is not None and F.express(U[1]) is not None: return t
    return None
def rnd(N):
    while True:
        A=[[R.randrange(q) for _ in range(N)] for _ in range(N)]
        if inv(A): return A

for loose in (0,2,6):
    print("known kicks, loose",loose,[run(rnd(2),2,60,"known",loose,k) for k in range(8)],"rank of facts",INFO[-1],"unknown digits",7+loose)
for loose in (0,2):
  for N in (1,2,4):
    a=run(rnd(N),N,100,"closed",loose,1);print("closed store N",N,"loose",loose,"opens",a,"| rank of facts by cycle",INFO[:12],"...",INFO[-1],"| unknown digits",N+8+loose)
def nm(N,A): return [run(A,N,100,"closed",1,k) for k in range(4)]
I1=[[1]]
for N in (1,2,3): print("store that hands the same digits round: N",N,nm(N,[[int(j==(i+1)%N) for j in range(N)] for i in range(N)]))
