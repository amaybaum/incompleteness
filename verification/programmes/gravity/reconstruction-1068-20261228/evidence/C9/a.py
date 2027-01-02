import numpy as np
r=np.random.default_rng(9);L=32;V=L**3
nb=lambda x:sum(np.roll(x,o,i) for i in range(3) for o in(1,-1))
p=np.array([-1,0,1]);p9=np.array([3,-1,2,-4,0,1,-2,4,-3])
E=[];G=[]
for run in range(10):
    x,y=r.integers(0,9,(2,L,L,L));x-=4;y-=4;e=[];g=[]
    for t in range(209):
        S=nb(x);e.append((3*(x*x+y*y)-y*S).sum()/3/V)
        g.append([(x*x).mean(),(x*x*p[x%3]).mean(),(x*np.roll(x,-1,0)*p9[x%9]).mean()])
        y,x=x,(S+1)//3-y
    E.append(e);G.append(g)
E=np.array(E);G=np.array(G)
for a in(0,50,100,200):print('tick',a,'mean x2,g1,g2',G[:,a].mean(0).round(3),'scatter of mean',(G[:,a].std(0)/10**.5).round(3))
B=sum(E[:,i:E.shape[1]-7+i] for i in range(8))/8
s=2/27
for n in(1,8,100):
    f=lambda Q:(((Q[:,n:]-Q[:,:-n])-s*n)**2).mean()
    m=min(E.shape[1]-n,B.shape[1]-n)
    print('step',n,'ratio of mean squares Ebar/E',round(f(B)/f(E[:,:B.shape[1]]),3),'gain/tick',round((E[:,n:]-E[:,:-n]).mean()/n,4),round((B[:,n:]-B[:,:-n]).mean()/n,4))
