import re
src=open('gas.py').read().split("rng=np.random.default_rng(int")[0].replace("L=64","L=16")
import sys; sys.argv=["x","1","0","both"]; exec(src)
rng=np.random.default_rng(77); M=N-bits[:,6]-bits[:,13]; X=bits[:,[0,1,7,8]].sum(1)-bits[:,[2,3,9,10]].sum(1)
R=60;T=80; F=.21; Cm=np.zeros(T);Cx=np.zeros(T)
for r in range(R):
    s=np.zeros((L,)*3,np.int64)
    for i in range(14): s|=(rng.random((L,)*3)<.3).astype(np.int64)<<i
    n=N[s].sum(); a=[];b=[]
    for t in range(T): a.append(M[s].sum()-6/7*n); b.append(X[s].sum()); s=stream(tab[s])
    a=np.array(a)-0;b=np.array(b)
    for d in range(40): Cm[d]+=(a[:T-d]*a[d:]).mean();Cx[d]+=(b[:T-d]*b[d:]).mean()
V=L**3*F; print("N_mov share, expected at 0: %.3f"%(12-144/14)); print("mov",np.round(Cm[:40:3]/R/V,3)); print("xx-yy (8)",np.round(Cx[:40:3]/R/V,3))
# single cell: expected mover number in class average vs linear projection
