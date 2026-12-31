from fan5 import *
from trace import trace
import gen
def extend(Q,H0,F,o,H1):
    g,l=o;mid=F+1;G={};L={}
    for x in range(Q):
        for y in range(Q):
            for z in range(-3,H1+2*F+3):
                zz=z if z<=mid else mid if z<=mid+(H1-H0) else z-(H1-H0);G[x,y,z]=g[x,y,zz];L[x,y,z]=l[x,y,zz]
    return G,L
def valid(Q,h,o):
    g,l=o
    for (x,y,z) in g:
        if not -2<=z<=h+1: continue
        N=[((x+a)%Q,(y+b)%Q,z+c) for a,b,c in D];u=sum(g[m]!=g[x,y,z] for m in N)
        if not 2<=u<=4: return False
        if not l[x,y,z]:
            if u+sum(l[m] and g[m]==g[x,y,z] for m in N)>4 or u-sum(l[m] and g[m]!=g[x,y,z] for m in N)<2: return False
        elif z in(-2,-1,h,h+1) and sum(l[m] for m in N)!=2: return False
    return True
if __name__=='__main__':
    import pickle
    n=0
    for (Q,bw,F,free,sd,tmo) in ((8,2,3,2,1,20),(8,2,4,3,1,30),(8,2,4,2,2,30),(8,2,5,4,1,40),(10,2,4,3,1,40),(7,2,5,4,1,20)):
        a=(Q-bw)//2;block={(a+i,a+j) for i in range(bw) for j in range(bw)}
        r,dt,o=fan(Q,Q,block,3,F,free,tmo=tmo,seed=sd);print(Q,'block',bw,'F',F,'free',free,r,'%.1fs'%dt,flush=True)
        if o:
            print(trace(Q,3,F,o),valid(Q,3+2*F,o));pickle.dump((Q,3,F,o),open('D%d_%d.pkl'%(Q,F),'wb'))
            for H1 in (8,16,32,64,128,256,384,512):
                e=extend(Q,3,F,o,H1);assert valid(Q,H1+2*F,e)
                gen.emit(Q,H1+2*F,e,open('D%d_%d_H%d.bg'%(Q,F,H1),'w'))
