from g2 import *
import random,sys
D=[(1,0),(-1,0),(0,1),(0,-1)]
add=lambda a,b,k=1:(a[0]+k*b[0],a[1]+k*b[1])
def cyc(c,r,t0,d,e,g,h):
    m2=t0+g;m3=m2+h;M=add(c,d)
    f=[at(add(M,e),m2,r+m2,-1),at(add(M,e,-1),m2,r+m2,-1),at(add(add(c,d,-1),e),m3,r+m3,-1),at(add(c,d,-2),m3,r+m3,-1),at(add(c,d,2),m3+2,r+m3,-1)]
    return f,add(c,d,2),r-4,m3+2
def test(fresh,c,r,T):
    n=[]
    for msg in(0,1):
        P,C=evolve(*place([((0,0),0,1)]*msg+fresh),T);R,L=rl(P,C,T)
        if not(len(P)==len(C)==len(R)+len(L)): return None
        if ((c,r) in R)!=bool(msg): return None
        if len(C)>40*len(fresh)//5+30: return None
        n.append(len(C))
    return n
def dfs(fresh,c,r,t,k,path,N,rng):
    if k==N: return path
    opts=[(d,e,g,h) for d in D for e in D if d[0]*e[0]+d[1]*e[1]==0 for g in(4,8,12) for h in(8,12,16)]
    rng.shuffle(opts)
    for d,e,g,h in opts[:40]:
        f,c2,r2,t2=cyc(c,r,t,d,e,g,h)
        n=test(fresh+f,c2,r2,t2+50)
        if n:
            print('  '*k,k+1,(d,e,g,h),c2,r2,t2,n,flush=True)
            q=dfs(fresh+f,c2,r2,t2,k+1,path+[(d,e,g,h)],N,rng)
            if q: return q
    return None
if __name__=='__main__':
    print(dfs([],(0,0),0,0,0,[],4,random.Random(int(sys.argv[1]))))
