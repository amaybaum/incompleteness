from observer import *
z=np.arange(-330,60)
for T in range(4):
  for opp in (0,1):
    t=-40; a,b=[dev(z,u)+signal(z,u,T,opp) for u in (t-1,t)]; occ=[]
    while t<740:
        a,b=step(a,b);t+=1
        i4=330-4
        occ.append((t-T,bool(a[i4] or b[i4]), bool(a[330] or b[330])))
    ex=EXIT[cls(T),opp]
    f=[dev(z,u)+sum(pulse(-z,u-T,e) for e in ex) for u in (t-1,t)]
    on=[u for u,o,_ in occ if o]; 
    seg=[];
    for u in on:
        if seg and u==seg[-1][1]+1: seg[-1][1]=u
        else: seg.append([u,u])
    print(T,opp,np.array_equal(a,f[0]) and np.array_equal(b,f[1]),seg,abs(b).max())
