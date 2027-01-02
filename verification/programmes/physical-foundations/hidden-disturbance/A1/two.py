"""All plans of two or three contacts on two bodies prepared along X,Y,Z (+), up to relabelling: which ones leave the (mirror) quantum table?"""
from poles import *
h=int(sys.argv[1]); M=600; nm='XYZ'
Q=[((i,AX[k]),) for i in(0,1) for k in range(3)]+[((0,AX[a]),(1,AX[b])) for a in range(3) for b in range(3)]
N=[nm[k]+'1' for k in range(3)]+[nm[k]+'2' for k in range(3)]+[nm[a]+nm[b] for a in range(3) for b in range(3)]
pr={(j,s):(np.eye(4)+s*op(Q[j],2,h))/2 for j in range(15) for s in(-1,1)}
from collections import Counter
for L in (2,3):
    good=0; badl=[]
    for a,b in ((0,0),(0,2)):           # equal axes, different axes
        rho0=(np.eye(4)+op(((0,AX[a]),),2,h)) @ (np.eye(4)+op(((1,AX[b]),),2,h))/4
        for plan in itertools.product(range(15),repeat=L):
            if L==3 and (plan[0]!=14): continue      # first contact ZZ
            S=fresh(M,[AX[a],AX[b]]); code=np.zeros(M,int)
            for j in plan: code=2*code+(contact(S,Q[j],h)>0)
            f=np.bincount(code,minlength=2**L)/M; p=[]
            for w in itertools.product((-1,1),repeat=L):
                K=rho0
                for s,j in zip(w,plan): K=pr[j,s] @ K @ pr[j,s]
                p.append(K.trace().real)
            p=np.array(p); d=abs(f-p).max()
            if d>0.1 or (f[p<1e-9]>0).any(): badl.append((nm[a]+nm[b]+': '+' '.join(N[j] for j in plan),round(d,2)))
            else: good+=1
    print('h=%+d, %d contacts: %d plans agree, %d do not'%(h,L,good,len(badl)),badl[:24])
