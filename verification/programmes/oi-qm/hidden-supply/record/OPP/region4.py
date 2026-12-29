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
    block=[[z,e(P0+i)] for i in range(5)];out=[[e(P0+5+i),z] if i==0 else [z,e(P0+5+i)] for i in range(loose)]+[[U[0],U[1]]]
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

import statistics as st
for loose in (1,3):
  for N in (1,2,4,8,16,24,32):
    v=[run(rnd(N),N,3*N+40,"closed",loose,k) for k in range(12 if N<16 else 5)]
    print("loose cells",loose,"(one with p known) N",N,"cycles until both digits of the foreign pair are facts",sorted(v,key=lambda a:999 if a is None else a),flush=True)
print("control fresh digits, 60 cycles:",[run(rnd(4),4,60,"fresh",3,k) for k in range(5)])
print("control no exchange after the first:",[run(rnd(4),4,60,"noswap",3,k) for k in range(5)])
print("known kicks:",[run(rnd(4),4,60,"known",3,k) for k in range(8)])
