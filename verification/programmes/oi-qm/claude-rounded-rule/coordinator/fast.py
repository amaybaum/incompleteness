import sys; exec(open('MAIN/g3.py').read().split("for name")[0])
a={(2,0,2):1,(0,2,2):1,(2,2,0):1,(2,2,2):-1,(1,2,1):2,(1,1,2):2,(2,1,1):2}
b={(1,2,2):2,(2,1,2):2,(2,2,1):2,(1,1,3):1,(1,3,1):1,(3,1,1):1}
A,B=a,b
for sg in(1,-1):
    a,b=A,B; ok=True
    for t in range(1,801):
        a,b=step(a,b)
        if len(b)>200: ok=False;break
        if t%8==0:
            m=t//8*2*sg; s=(-1)**(t//8); sh=lambda p:{(x+m,y+m,z+m):s*v for (x,y,z),v in p.items()}
            if not(a==sh(A) and b==sh(B)): ok=False;break
    print("direction",sg,"exact for 800 ticks" if ok else "no")
