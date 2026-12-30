# predicted: wrong turn sign gives least chance factor Re(1+i eta)^n, for the question y on all n cells
src=open('g.py').read(); exec(src[:src.index('for q,c in')])
for n,eta,st in((4,.5,3000),(4,.45,3000),(5,.4,2500)):
    print(n,eta,'predicted',round(((1+1j*eta)**n).real,4),'| wrong sign laws:',[walk(n,c,q,eta,st) for q,c in((1,(1,1,1,-1)),(-1,(1,1,1,1)))],'| control right laws:',[walk(n,c,q,eta,st//3) for q,c in((1,(1,1,1,1)),(-1,(1,1,1,-1)))],flush=True)
