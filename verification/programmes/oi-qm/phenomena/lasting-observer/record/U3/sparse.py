"""U3: second program for the raw rule, infinite lattice, only cells that differ from the stripes are stored.  Integer rule R(m)=floor((m+1)/3)."""
NB=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def bg(t,r): return (t//2+r[0]+r[1])%2
def go(old,new,T):
    old,new=set(old),set(new); hist=[new]
    for t in range(T):
        cand=set(old)|{(x+a,y+b,z+c) for x,y,z in new for a,b,c in NB}; nxt=set()
        for r in cand:
            m=sum(bg(t,s)^(s in new) for s in((r[0]+a,r[1]+b,r[2]+c) for a,b,c in NB))
            v=((m+1)//3-(bg(t-1,r)^(r in old)))%2
            if v!=bg(t+1,r): nxt.add(r)
        old,new=new,nxt; hist.append(new)
    return hist
if __name__=="__main__":
    import numpy as np, mirror
    m=(6,6,32); ob=(5,6,36)
    A=go([ob],[m],30); B=go([ob],[],30); sh=(12,12,96)
    a=mirror.run([[(1,)+m,(0,)+ob]],30,sh); b=mirror.run([[(0,)+ob]],30,sh)
    for t in range(31):
        d=sorted(A[t]^B[t]); assert d==[tuple(p) for p in np.argwhere(a[t][0]!=b[t][0]).tolist()]
        if t in(0,1,2,3,4,5,6,8,12,20,30): print(t,"difference",d,"| obstacle alone",sorted(B[t]))
    long=go([ob],[m],120)[120]^go([ob],[],120)[120]; print("t=120 difference",sorted(long))
    print("same in both programs")
