import itertools
PI=[[(0,0),(1,1),(0,2),(1,3)],[(1,0),(0,1),(1,2),(0,3)],[(2,2),(3,3),(2,0),(3,1)],[(3,2),(2,3),(3,0),(2,1)]]
def sg(L,r):
    q,e1,e2,u,v=L
    return e1 if r in((3,0),(3,2)) else e2 if r in((0,3),(1,3)) else u if r in((2,1),(3,3)) else v if r in((3,1),(2,3)) else 0
def back(L,w,x):
    x=list(x); s=0
    for a in w:
        if a[0]=='t':
            i=int(a[1])-1
            if x[i]==3: s^=L[0]
            x[i]=[0,2,1,3][x[i]]
        else:
            i,j=int(a[1])-1,int(a[2])-1
            r=(x[i],x[j]); s^=sg(L,r); x[i],x[j]=PI[r[0]][r[1]]
    return x,s
def avg(k,xs):
    x,s=xs
    return (1-2*s) if all(a==0 or a==b for a,b in zip(x,k)) else 0
def neg(L,w,k,i,a,j,b):
    q0=[0,0,0]
    def f(p,r):
        x=[0,0,0]; x[i]=a*p; x[j]=b*r; return avg(k,back(L,w,x))
    A,B,AB=f(1,0),f(0,1),f(1,1)
    for s in(1,-1):
        for t in(1,-1):
            if 1+s*A+t*B+s*t*AB<0: return (s,t)
C=['c12','c21','c13','c31','c23','c32']
def run(acts,Ls,maxn):
    left=set(Ls); out=[]
    for n in range(2,maxn+1):
        for w in itertools.product(acts,repeat=n):
            for k in itertools.product((1,2,3),repeat=3):
                for i,j in((0,1),(0,2),(1,2)):
                    for a in(1,2,3):
                        for b in(1,2,3):
                            hit={}
                            for L in list(left):
                                r=neg(L,w,k,i,a,j,b)
                                if r: hit.setdefault(r,[]).append(L)
                            for r,Z in hit.items():
                                out.append((w,k,(i,a,j,b),r,Z)); left-=set(Z)
                if not left: return out,left
    return out,left
# no turns: exclude everything but e1=e2=v=0
o,l=run(C,[(0,)+x for x in itertools.product((0,1),repeat=4) if (x[0],x[1],x[3])!=(0,0,0)],4)
for z in o: print(z)
print(l)
o,l=run(['c12','t1','t2','c21'],[(1,0,0,0,0),(0,0,0,1,0)],4)
for z in o: print(z)
print(l)
# survivors never excluded in words up to 3
o,l=run(C+['t1','t2','t3'],[(0,0,0,0,0),(1,0,0,1,0)],2); print(o,l)
