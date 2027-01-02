# exact pattern watch: start W3 bump k=hhh A=1 (same formula as strong.c), print cells by connected clusters
import sys
from math import *
from show import step
def start(W,A,K,sh='bump'):
    w=acos(sum(map(cos,K))/3);vg=[sin(k)/3/sin(w) if sin(w)>1e-6 else 0 for k in K];H=W//2+2;c=0 if W%2 else .5;s=[{},{}]
    for t in (0,1):
        for i in range(-H,H+1):
            for j in range(-H,H+1):
                for k in range(-H,H+1):
                    x,y,z=i-c-vg[0]*t,j-c-vg[1]*t,k-c-vg[2]*t;r=sqrt(x*x+y*y+z*z);R=W/2+.5
                    e=(cos(pi*r/2/R) if r<R else 0) if sh=='bump' else (1 if abs(r-(W-1)/2)<=.75 else 0)
                    v=floor(A*e*cos(K[0]*i+K[1]*j+K[2]*k-w*t)+.5)
                    if v:s[t][i,j,k]=v
    return s
def E(a,b):
    nb=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
    return sum(v*v for v in a.values())+sum(v*v for v in b.values())-sum(v*sum(a.get((p[0]+e[0],p[1]+e[1],p[2]+e[2]),0) for e in nb) for p,v in b.items())/3
def clusters(a,b):
    P=set(a)|set(b);out=[]
    while P:
        st=[P.pop()];c=[]
        while st:
            p=st.pop();c.append(p)
            for i in range(-1,2):
                for j in range(-1,2):
                    for k in range(-1,2):
                        q=(p[0]+i,p[1]+j,p[2]+k)
                        if q in P:P.remove(q);st.append(q)
        out.append(c)
    return out
if __name__=='__main__':
    W=int(sys.argv[1]);A=int(sys.argv[2]);K=[float(x)*pi for x in sys.argv[3].split(',')];tk=int(sys.argv[4]);ev=int(sys.argv[5]);sh=sys.argv[6] if len(sys.argv)>6 else 'bump'
    a,b=start(W,A,K,sh)
    for t in range(tk+1):
        if t%ev==0:
            cl=clusters(a,b);print(t,'E %.1f'%E(a,b),[(len(c),'E%.1f'%E({p:a[p] for p in c if p in a},{p:b[p] for p in c if p in b}),tuple(min(p[q] for p in c) for q in range(3)),tuple(max(p[q] for p in c) for q in range(3))) for c in sorted(cl,key=len)[::-1][:6]])
        a,b=step(a,b)
