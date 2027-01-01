from model import *
for k,p in product((4,1),range(4)):
    A={s:run(*s,k,p,end=1810) for s in L}
    print('kind',k,'phase',p)
    for (T,m),R in A.items():
        assert all(R[t]==add(out(t,T,m),dev(t),mirror(t,k,p)) for t in (740,741))
        print('Tm',T,m,'end',max(R),'base',read(R,T,-4,430),'last near',near(R[max(R)]),'reset',next((t-T-900 for t in range(T+900+630,max(R)) if idle(R,t,k,p)),None))
    possible=[]
    for j,u in product(range(300,901),range(-12,41)):
        r=[read(A[(T,m)],T,u,j) for T,m in L]
        if None not in r and r[0]!=r[1] and r[:2]*4==r: possible.append((j,u,*r[:2]))
    print(len(possible),possible[:4],possible[-4:])
