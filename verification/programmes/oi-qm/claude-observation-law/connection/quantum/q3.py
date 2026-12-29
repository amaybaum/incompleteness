import math,random
exec(open('q1.py').read().split("print('(a)")[0])
print('source value v (c of cell 0), detector = one cell; d=2, L=11')
L=11;d=2;N=L*L;A=adj(L,d)
for q in(2,3):
  fl=flow(A,q,4)
  for name,det in(('(1,1)',1+L),('(2,0)',2),('(1,0)',1)):
    for t in(1,2,3,4):
      p,c=fl[t]; G=np.array([p[det],c[det]]); v=G[:,N]%q; o=[]
      for sup in('fully known','c known'):
        Q=unk(N,'c',q)
        if sup=='fully known': Q[:]=0
        Q[N,:]=0
        vis=any((a or b) and not ((a*G[0]+b*G[1])@Q%q).any() and (a*v[0]+b*v[1])%q for a in range(q) for b in range(q))
        o.append((sup,'visible' if vis else 'nothing'))
      print('q',q,'det',name,'t',t,'coeff(prev,cur)',v.tolist(),o)
f=lambda J:J*(2*math.exp(-2*J)-math.exp(-J)); J=max((i/1e4 for i in range(1,7000)),key=f)
print('one-quantum test: max gap %.4f at J=%.3f; S(ab)=%.4f, bound=%.4f'%(f(J),J,2*J*math.exp(-2*J),J*math.exp(-J)))
print('q=2 linked pair (x1+x2,p1+p2,third):',{((x+X)%2,(p+P)%2,(x+p+X+P)%2) for x in(0,1) for X in(0,1) for p in(0,1) for P in(0,1) if (x+X)%2==0 and (p+P)%2==0},'quantum third: 1')
