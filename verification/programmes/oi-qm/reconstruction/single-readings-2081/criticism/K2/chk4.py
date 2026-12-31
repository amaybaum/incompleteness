# commutant dimensions modulo a prime, T0 = V1+V2+V12, m = 3 and 5.
import itertools
p=1000003
def gen(m,i,j):
    A=[[0]*m for _ in range(m)];A[i][j]=1;A[j][i]=-1;return A
def lift(m,A,B):
    N=2*m+m*m;M=[[0]*N for _ in range(N)]
    for i in range(m):
        for j in range(m):
            M[i][j]+=A[i][j];M[m+i][m+j]+=B[i][j]
            for k in range(m): M[2*m+i*m+k][2*m+j*m+k]+=A[i][j];M[2*m+k*m+i][2*m+k*m+j]+=B[i][j]
    return M
def comm(Gs):
    N=len(Gs[0]);piv={}
    for G in Gs:
        for i in range(N):
            for j in range(N):
                row={}
                for k in range(N):
                    if G[k][j]: row[i*N+k]=(row.get(i*N+k,0)+G[k][j])%p
                    if G[i][k]: row[k*N+j]=(row.get(k*N+j,0)-G[i][k])%p
                row={k:v for k,v in row.items() if v}
                while row:
                    c=min(row)
                    if c not in piv:
                        iv=pow(row[c],-1,p);piv[c]={k:v*iv%p for k,v in row.items()};break
                    f=row[c]
                    for k,v in piv[c].items():
                        x=(row.get(k,0)-f*v)%p
                        if x: row[k]=x
                        else: row.pop(k,None)
    return N*N-len(piv)
for m in (3,5):
    Z=[[0]*m for _ in range(m)]
    G=[f for i,j in itertools.combinations(range(m),2) for f in (lift(m,gen(m,i,j),Z),lift(m,Z,gen(m,i,j)))]
    print("m",m,"commutant, turns of both cells",comm(G),"; of cell 1 only",comm(G[::2]) if m==3 else "-")
