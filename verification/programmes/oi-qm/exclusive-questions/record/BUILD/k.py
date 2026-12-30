# room: one outside cell, both digits known; all other cells are the record. facts = common row space of two regions (additive law)
import itertools
def rref(rows,q):
    rows=[r[:] for r in rows];rk=0
    if not rows:return []
    for c in range(len(rows[0])):
        p=next((i for i in range(rk,len(rows)) if rows[i][c]%q),None)
        if p is None:continue
        rows[rk],rows[p]=rows[p],rows[rk];i0=pow(rows[rk][c],-1,q);rows[rk]=[v*i0%q for v in rows[rk]]
        for i in range(len(rows)):
            if i!=rk and rows[i][c]%q:
                f=rows[i][c];rows[i]=[(u-f*w)%q for u,w in zip(rows[i],rows[rk])]
        rk+=1
    return rows[:rk]
def inter(A,B,q):   # Zassenhaus
    n=len(A[0]);M=[a+a for a in A]+[b+[0]*n for b in B]
    return rref([r[n:] for r in rref(M,q) if not any(r[:n])],q)
def run(nb,own,q,T):
    N=len(nb);R=N-1;e=lambda i:[int(j==i) for j in range(2*R)]
    now=[e(i) if i<R else [0]*2*R for i in range(N)];bef=[e(R+i) if i<R else [0]*2*R for i in range(N)]
    n0=(now,bef);S={}
    for t in range(1,T+1):
        now,bef=[[(own*now[i][k]+sum(now[j][k] for j in nb[i])-bef[i][k])%q for k in range(2*R)] for i in range(N)],now
        for m in range(2**(N-1)):
            Y=[rref([v[i] for v in (now,bef) for i in range(N) if (m>>i&1)==s],q) for s in (0,1)]
            if Y[0] and Y[1]:
                I=inter(Y[0],Y[1],q)
                if I:S.setdefault(tuple(map(tuple,I)),(t,m))
        if (now,bef)==n0:break
    return S,t
name=lambda v,R:'+'.join((str(c) if c>1 else '')+('x' if i<R else 'p')+str(i%R+1) for i,c in enumerate(v) if c)
for N in (3,4,5,6):
    for own in (0,1,4):
        for q in (2,3,5):
            if N<3:continue
            S,t=run([[(i+1)%N,(i-1)%N] for i in range(N)],own,q,60 if N<6 else 20)
            two=[k for k in S if len(k)==2];mx=max(map(len,S),default=0)
            print('ring',N,'own',own,'q',q,'max digits',mx,'different two-digit facts',len(two),'recurrence/steps',t)
            clean=[k for k in two if all(sum(map(bool,v))==1 for v in k)]
            for k in (clean or two)[:3]:print('    ',[name(v,N-1) for v in k],'at (time,region)',S[k])
