from diag2 import run; import numpy as np
np.set_printoptions(linewidth=170,suppress=True)
for L,R in ((8,500),(16,250),(32,60)):
    p,v,c,iu=run(11,1,L,R,30,.3,True); print("L",L,"plateau",round(p,3),"late var",round(v,3))
    if L==16:
        n=["A+x","A-x","A+y","A-y","A+z","A-z","A0","B+x","B-x","B+y","B-y","B+z","B-z","B0"]; o=np.argsort(-abs(c))[:16]
        print("noise ~",round((v/R)**.5,3),[(n[iu[0][i]],n[iu[1][i]],round(c[i],2)) for i in o])
