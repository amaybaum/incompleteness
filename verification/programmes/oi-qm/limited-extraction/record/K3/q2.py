# W1 rule Q from the text; one-to-one, energy, and: does M1's process (hit on a cold body) exist in Q?
import random
from collections import defaultdict
def T(x,p,H,B,a,w):
    n=len(x);c=[]
    for i in range(n):
        for j in range(n):
            if i==j: continue
            for t in range(len(a)):
                e=[x[j][d]-x[i][d]-a[t][d] for d in(0,1)];f=[e[d]+p[j][d]-p[i][d] for d in(0,1)]
                if (max(map(abs,e))<=w)!=(max(map(abs,f))<=w): c.append((i,j,t,e[0]*f[0]+e[1]*f[1]-w*w))
    cnt=[sum(i in q[:2] for q in c) for i in range(n)];deg=[sum(i in q[:2] for q in B) for i in range(n)]
    B=set(B);H=H[:];ch=0
    for i,j,t,V in c:
        if cnt[i]>1 or cnt[j]>1: continue
        if (i,j,t) in B:
            if H[i]+V>=0: B.remove((i,j,t));H[i]+=V;ch+=1
        elif deg[i]<2 and deg[j]<2 and H[i]-V>=0: B.add((i,j,t));H[i]-=V;ch+=1
    return x,p,H,frozenset(B),ch
def pull(x,B,a):
    F=[[0,0] for _ in x]
    for i,j,t in B:
        for d in(0,1): e=x[j][d]-x[i][d]-a[t][d];F[i][d]+=e;F[j][d]-=e
    return F
def M(x,p,B,a):
    x=[[u[d]+v[d] for d in(0,1)] for u,v in zip(x,p)];F=pull(x,B,a)
    return x,[[p[i][d]+F[i][d] for d in(0,1)] for i in range(len(p))]
def Mi(x,p,B,a):
    F=pull(x,B,a);p=[[p[i][d]-F[i][d] for d in(0,1)] for i in range(len(p))]
    return [[u[d]-v[d] for d in(0,1)] for u,v in zip(x,p)],p
def E(x,p,H,B,a,w):
    s=sum(q*q for u in p for q in u)+sum(H)
    for i,j,t in B: s+=sum((x[j][d]-x[i][d]-a[t][d])*(x[j][d]+p[j][d]-x[i][d]-p[i][d]-a[t][d]) for d in(0,1))-w*w
    return s

def shots(a,w,L,vs,offs,line):
    t=gone=0;ex=None
    for v in vs:
        for off in offs(v):
            for row in ([0] if line else range(-w-2,w+3)):
                x=[[0,0],[L,0],[-L-w-1-off,row]];p=[[0,0],[0,0],[v,0]];H=[0]*3;B=frozenset([(0,1,0)])
                for _ in range(60):
                    x,p,H,B,c=T(x,p,H,B,a,w);x,p=M(x,p,B,a)
                t+=1
                if not B:
                    gone+=1
                    if ex is None: ex=(v,off,row,x,p,H)
    return t,gone,ex
print("plane a=5 w=2:",shots([(5,0),(0,5)],2,5,range(1,13),range,False))
print("line a=5 w=2:",shots([(5,0)],2,5,range(1,40),range,True))
print("line a=100 w=30:",shots([(100,0)],30,100,range(20,240,3),lambda v:range(0,v,5),True))
