import numpy as np
from d import st
from k2 import put,ok
rng=np.random.default_rng(41)
n=.002
for M,reps in((1,1),(4,4),(16,10)):
    g=int(M**.5);L=192;T=[]
    for _ in range(reps):
        u=rng.random((4,L,L));a=np.where(u<n/2,1,np.where(u<n,-1,0))
        # several far-apart arrays only for M=1,4 (spacing 48)
        arr=[(x,y) for x in range(4,L-20,48) for y in range(4,L-20,48)] if M<16 else [(80,80)]
        Q=[[(x+6*i,y+6*j) for i in range(g) for j in range(g)] for x,y in arr]
        for q in sum(Q,[]):
            a[:,q[0]:q[0]+2,q[1]:q[1]+2]=0
            for port,dx,dy,s in((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1)):a[port,q[0]+dx,q[1]+dy]=s
        end=[None]*len(Q);al=[set(q) for q in Q]
        for t in range(0,1200,2):
            for i,s in enumerate(al):
                if s:
                    s-={q for q in s if not ok(a,q)}
                    if not s:end[i]=t
            if all(e is not None for e in end):break
            a=st(st(a,2),2)
        T+=[1200 if e is None else e for e in end]
    print('W1 M',M,'samples',len(T),'mean %.0f +- %.0f'%(np.mean(T),np.std(T)/len(T)**.5),'independent %.0f'%(sum(1/i for i in range(1,M+1))/4/n))
for d in(2,3):
    L=31;v=np.zeros((L,)*d,dtype=np.int64);u=v.copy();v[(15,)*d]=1;o=[]
    for t in range(1,15):
        u,v=v,sum(np.roll(v,s,j) for j in range(d) for s in(1,-1))-u;o.append(int(abs(v).max()))
    print('W2 d',d,'first t with max>2^15:',next(i+1 for i,x in enumerate(o) if x>2**15),o)
for m1,m2,K1,K2 in((1,1,.5,.2),(1,3,.5,.2)):
    def w2(k,kap=.05):
        A=np.array([[K1*k*k+kap,-kap],[-kap,K2*k*k+kap]]);D=np.diag([m1**-.5,m2**-.5]);return np.linalg.eigvalsh(D @ A @ D)
    k=1e-3;s=(w2(k)-w2(0))/k**2;print('W3',m1,m2,s,'formula',(K1+K2)/(m1+m2),(K1*m2/m1+K2*m1/m2)/(m1+m2))
