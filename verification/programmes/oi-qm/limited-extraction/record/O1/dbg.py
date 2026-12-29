import sys; sys.argv=['x','none']
exec(open('j2.py').read())
c=Fr(1,10)
for L in (1,2,3): go('dbg',1,L,1,c=c)
T,f=start(1,1); A=group_actions(f); S=np.arange(16)
for (a,b),P in list(A.items()):
    # best first step by value with 1 more contact when uncaught/caught
    Q=np.zeros_like(T);Q[:,P]=T
    # pre-gate combos in old coordinates: a = mask of old bits read
    r=[]
    for y in(0,1):
        R=np.where((S&1)==y,Q,0); 
        if R.any(): r.append((y,R.sum(1).tolist()))
    # caught split info on U
    ci=[]
    for y in(0,1):
        for z in(0,1):
            R=np.where(((S&1)==y)&(((S>>1)&1)==z),Q,0)
            if R.any(): ci.append(R.sum(1).tolist())
    if len(r)==1: print(bin(a),bin(b),'read',r,'caught',ci)
