import numpy as np
exec(open('j2.py').read().split("if sys.argv[1]=='a'")[0])
c=Fr(1,10); T,f=start(1,1); A=group_actions(f); S=np.arange(16)
def after(T,P):
    Q=np.zeros_like(T);Q[:,P]=T; out=[]
    for y in(0,1):
        R=np.where((S&1)==y,Q,0)
        for z in(-1,0,1):
            q=R if z<0 else np.where(((S>>1)&1)==z,R,0)
            if q.any():
                N=np.zeros_like(q); m=S&~2; np.add.at(N.T,m,q.T); N[:,m|2]=N[:,m]; out.append((y,z,N))
    return out
res=[]
for (a,b),P in A.items():
    o=after(T,P); tot=0; d=[]
    for y,z,N in o:
        v=solve(1,N,2,1,c=c)[0]*int(N.sum()) if 0 else None
        w=(1-c) if z<0 else c
        import io
        v1,_,_=solve(1,N,2,1,c=c); v1*=int(N.sum())/2
        d.append((y,z,float(v1))); tot+=float(w)*float(v1)
    res.append((tot/int(T.sum()),bin(a),bin(b),d))
    if len(res)%20==0: pass
res.sort(reverse=True); 
for r in res[:4]: print(r)
