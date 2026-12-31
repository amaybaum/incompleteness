# Two discs glued at one point e1 (real 3x3 states without a 23 entry). Every two-level face is a disc or a segment.
# S = sum_t max over splits s_t of the e1-weight; on each disc the best split of a 2x2 state r with question X is ||sqrt r X sqrt r||_1.
import numpy as np
def F(r1,r2,r12,a,c,b):   # r=[[r1,r12],[r12,r2]], X=[[a,b],[b,c]]
    dr=max(r1*r2-r12*r12,0); dx=a*c-b*b; tr=r1*a+r2*c+2*r12*b
    return abs(tr) if dx>=0 else np.sqrt(tr*tr-4*dr*dx)
def unpack(v):
    A=[]
    for k in(0,1):
        a=np.tanh(v[5*k]); q=[]
        for j in(0,1):            # [[a,b],[b,c]] with norm <=1:  c=-a+(1-|a|)-ish: use c=-a cos-type extreme or interior
            b=np.sqrt(1-a*a)*np.tanh(v[5*k+1+2*j]); lim=b*b
            lo=-1+lim/(1+a); hi=1-lim/(1-a); c=lo+(hi-lo)/(1+np.exp(-v[5*k+2+2*j])); q+=[b,c]
        A.append([a]+q)
    w=np.exp(v[10:13]-max(v[10:13])); w/=w.sum()
    m=np.tanh(v[13:15]); f=1/(1+np.exp(-v[15]))
    r1,r2,r3=w
    # need r12^2/r2 + r13^2/r3 <= r1
    x=np.sqrt(f*r1*r2)*m[0]; y=np.sqrt((1-f)*r1*r3)*m[1]
    lo=x*x/r2; hi=r1-y*y/r3
    s=[lo+(hi-lo)/(1+np.exp(-t)) for t in v[16:18]]
    return A,(r1,r2,r3,x,y),s
def S(v):
    A,(r1,r2,r3,x,y),s=unpack(v); A=np.array(A); X=[A[0]+A[1],A[0]-A[1]]
    return sum(F(s[t],r2,x,X[t][0],X[t][2],X[t][1])+F(r1-s[t],r3,y,X[t][0],X[t][4],X[t][3]) for t in(0,1))
def climb(rng,v,n=6000,step=1.):
    b=S(v)
    for i in range(n):
        w=v+step*rng.normal(size=18)*(rng.random(18)<.3); s=S(w)
        if s>b: v,b=w,s; step*=1.3
        else: step=max(step*.985,1e-5)
        if step<2e-5: step=.3
    return b,v
if __name__=="__main__":
    best=(0,None)
    for k in range(14):
        rng=np.random.default_rng(k); r=climb(rng,rng.normal(size=18)); print(k,round(r[0],5)); best=max(best,r,key=lambda t:t[0])
    print(best[0]); A,r,s=unpack(best[1]); print(np.round(A,4),np.round(r,4),np.round(s,4)); print(list(np.round(best[1],3)))
