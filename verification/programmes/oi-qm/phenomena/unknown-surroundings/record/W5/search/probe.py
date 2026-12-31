import sys
sys.path.insert(0,'../W2')
from lang import *
L=700;c=350
def hist(up,dn,T,src=True):
    o,n=start(L,c,up,dn,src);H=[o,n]
    for t in range(T):
        o,n=step(o,n);H.append(n)
    return H
def show(H,G,v,T,W=40):
    dt,dz=v
    for t in range(T):
        s=''
        for z in range(c-W,c+W):
            a=H[t][z]; b=G[t-dt+12][z-dz]
            g=G[t+12][z]
            s+= ('.#'[a] if a==g and a==b else ('o' if a else '-') if a==g else ('X' if a else ',') if a==b else ('W' if a else 'w'))
        print('%3d '%t+s)
import numpy as np
if __name__=='__main__':
    T=140
    G=hist([],[],T+30)
    # extend back in time
    o,n=G[0],G[1]
    back=[]
    a,b=o,n
    for k in range(12):
        p=[b[z]^((a[z-1]+a[(z+1)%L])>a[z]) for z in range(L)]
        back.insert(0,p); a,b=p,a
    G=back+G
    for nm,args in (('up',([9],[])),('up',([11],[])),('dn',([],[8])),('dn',([],[10]))):
        H=hist(*args,T)
        res=[]
        for dz in range(-6,7):
            for dt in range(-12,13):
                # compare inside whole cone behind signal at T
                t=T
                m=sum(H[t][z]!=G[t-dt+12][z-dz] for z in range(c-t+20,c+t-20)); 
                res.append((m,dt,dz))
        res.sort(); print(nm,args,res[:5])
        show(H,G,res[0][1:],30)
