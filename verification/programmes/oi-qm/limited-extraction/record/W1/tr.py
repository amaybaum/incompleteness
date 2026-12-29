from q import *
a,w=100,30
for D,g,nb in((12,33,2),(21,31,3)):
    M0=4
    x,b=path(M0,a);x2,b2=path(nb,a,(M0-1)*a+a+g);b|={(i+M0,j+M0,t) for i,j,t in b2};x+=x2
    p=[(0,)]*len(x);p[0]=(D,)
    q=Q(x,p,[(a,)],w,None,b)
    print('D',D,'gap',g)
    for t in range(26):
        c=q.step();print(t,'chg',c,'p',[v[0]-u[0] for u,v in zip(q.x,q.y)],'e',[(k[0],k[1],q.e(q.x,*k)[0]) for k in sorted(q.b)] if t<14 else '','H',q.H,'joint e',q.y[M0][0]-q.y[M0-1][0]-a)
