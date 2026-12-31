# print the q=3 and q=4 apparatus found by rawq.py as explicit lists
import rawq,numpy as np
for q,ws,b in((3,[(1,0,0),(-1,0,0)],150),(4,[(1,0,0)],100)):
    out,m,par=rawq.search(q,5,ws,1,b);P,C=rawq.join(out,m,par);P[m,m,m]=C[m,m,m]=0
    f=lambda A:[(int(x-m),int(y-m),int(z-m),int(A[x,y,z])) for x,y,z in zip(*np.nonzero(A))]
    print((q,ws,f(P),f(C)))
