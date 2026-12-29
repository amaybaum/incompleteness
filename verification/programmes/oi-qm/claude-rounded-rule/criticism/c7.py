from c1lib import *
b={(0,0,1):2,(0,0,3):2};a={(0,0,0):1,(0,0,4):-1};a0,b0=a,b
for t in range(11):
    print(t,sorted(a.items()),"E %.2f"%E(a,b)); a,b=step(a,b)
    for s in(1,-1):
        for d in itertools.product(range(-3,4),repeat=3) if 0 else [(i,j,k) for i in range(-3,4) for j in range(-3,4) for k in range(-3,4)]:
            if a==mv(a0,d,s) and b==mv(b0,d,s): print("  = start shifted",d,"sign",s,"after",t+1)
            m=lambda q:{(p[0],p[1],4-p[2]):v for p,v in q.items()}
            if a==mv(m(a0),d,s) and b==mv(m(b0),d,s): print("  = start mirrored in z, shifted",d,"sign",s,"after",t+1)
open('n1.txt','w').write("10 0 0 0 1\n"+"".join("%d %d %d %d %d\n"%(t,*p,v) for t,q in((0,b0),(1,a0)) for p,v in q.items()))
