from ent import *
import lin, numpy as np
for q in (3,5,7,9):
    L=4; nb=[((i+1)%L,(i-1)%L) for i in range(L)]; half={i:(range(q),(0,)) for i in range(1,L)}
    Rs=[[0],[1],[2],[0,1],[0,2],[1,2]]
    F=lambda c: tuple((c[nb[i][0]]+c[nb[i][1]])//2 for i in range(L))
    run(F,q,L,[0],half,[1,2,3,4,5,6] if q<9 else [2,3,4],Rs,'rounded half-sum q=%d'%q)
    if q<9: run(ringF(L,1,q,nb),q,L,[0],half,[1,2,3,4],Rs,'  linear control q=%d'%q)
from run6 import D
K=lin.supply('c',8,[0,1],3,None); print('t=0 slice shows',D(np.eye(16,dtype=np.int64)[8:],K,[0,1],8,3).tolist())
q=3;n=8;A=lin.torus(8,1);S=lin.step(A,1,q);St=np.eye(16,dtype=np.int64)
K1=lin.supply('c',n,[0],q,None); K2=np.vstack([[r for r in K1 if not(r[8+1] or r[8+2])],lin.unit(n,[1,9])])
print('departure (log q):',len(K1),len(K2)); b=[[],[]]
for t in range(1,7):
    St=(S @ St)%q
    for k,Kx in enumerate((K1,K2)):
        b[k]+= [len(lin.FR(St,[i for i in range(n) if m>>i&1],Kx,[0],q))+len(lin.FR(St,[i for i in range(n) if not m>>i&1],Kx,[0],q))-2 for m in range(1<<n)]
print('all 256 regions, t=1..6: excess min,max  half-known',min(b[0]),max(b[0]),' one full + one unknown',min(b[1]),max(b[1]))
