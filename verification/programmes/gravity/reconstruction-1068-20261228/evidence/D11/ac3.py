import re
src=open('gas3.py').read().split("rng=np.random.default_rng(int")[0].replace("L=64","L=16")
import sys; sys.argv=["x","1","0","both"]; exec(src)
rng=np.random.default_rng(77); M=N-2*bits[:,6]-2*bits[:,13]; X=bits[:,[0,1,7,8]].sum(1)-bits[:,[2,3,9,10]].sum(1)
R=60;T=80; F=.21; Cm=np.zeros(T);Cx=np.zeros(T)
for r in range(R):
    s=np.zeros((L,)*3,np.int64)
    for i in range(14): s|=(rng.random((L,)*3)<(.3 if i%7<6 else .1552)).astype(np.int64)<<i
    n=N[s].sum(); a=[];b=[]
    for t in range(T): a.append(M[s].sum()-2.52/3.5689*n-(3.6-2.52/3.5689*4.2208)*L**3); b.append(X[s].sum()); s=stream(tab[s])
    a=np.array(a)-0;b=np.array(b)
    for d in range(40): Cm[d]+=(a[:T-d]*a[d:]).mean();Cx[d]+=(b[:T-d]*b[d:]).mean()
V=L**3*F; print("N_mov share, expected at 0: %.3f"%(12-12*2.52/3.5689)); print("mov",np.round(Cm[:40:3]/R/V,3)); print("xx-yy (8)",np.round(Cx[:40:3]/R/V,3))
# single cell: expected mover number in class average vs linear projection
