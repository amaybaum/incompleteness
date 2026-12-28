import sys
sys.argv=["x","1","0","both"]; src=open('gas.py').read().split("rng=np.random.default_rng(int")[0].replace("L=64","L=8"); exec(src)
f=.3; wt=f**N*(1-f)**(14-N); Z=(bits-f)/np.sqrt(f*(1-f)); C=(Z[tab]*wt[:,None]).T @ Z
print("one-body collision matrix, singular values",np.round(np.linalg.svd(C)[1],3))
print("eig",np.round(sorted(abs(np.linalg.eigvals(C)))[::-1],3))
M=N-bits[:,6]-bits[:,13]; m=M-6/7*N
print("start mean of m by N:",[round(m[N==j].mean(),2) for j in range(15)])
u=np.array([1]*6+[0]+[1]*6+[0])-6/7; v=u.copy()
print("m after collisions only:",[round(float(u @ np.linalg.matrix_power(C.T,j) @ u),4) for j in range(6)])
rng=np.random.default_rng(1);R=150;T=26;tot=np.zeros((T,T)); 
for r in range(R):
    s=np.zeros((L,)*3,np.int64)
    for i in range(14): s|=(rng.random((L,)*3)<.3).astype(np.int64)<<i
    a=[]
    for t in range(T): a.append(m[s].sum()); s=stream(tab[s])
    a=np.array(a); tot+=np.outer(a,a)
tot/=R*L**3*.21
print("from start 0:",np.round(tot[0,:],2)); print("variance at each time",np.round(np.diag(tot),2))
