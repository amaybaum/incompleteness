import numpy as np, itertools
from q import *
def solve(R,C):
    N=R*C;idx=lambda r,c:r*C+c;L=np.zeros((N,N),int)
    for r in range(R):
        for c in range(C):
            for a,b in((r,c+1),(r+1,c)):
                if a<R and b<C:
                    i,j=idx(r,c),idx(a,b);L[i,i]+=1;L[j,j]+=1;L[i,j]-=1;L[j,i]-=1
    # row by row: first row free (first entry 0), next rows fixed by the equations; last row equations are the test
    out={}
    for c0 in(1,2,3,4,5,6,7):
        n=0;ex=None
        for t in itertools.product(range(8),repeat=C-1):
            x=[[0]+list(t)]
            for r in range(R-1):
                row=[]
                for c in range(C):
                    s=0
                    for a,b in((r,c-1),(r,c+1),(r-1,c)):
                        if 0<=a and 0<=b<C: s+=x[r][c]-x[a][b]
                    # n_i = -(L x)_i ... sign irrelevant: want (Lx)_i=c0 ; s + (x[r][c]-below)=c0
                    row.append((s+x[r][c]-c0)%8)
                x.append(row)
            v=np.array(x).ravel()
            if all((L@v-c0)%8==0): n+=1;ex=ex if ex is not None else v.tolist()
        out[c0]=(n,ex)
    return out
for R,C in((2,2),(2,4),(4,4),(3,3)):
    o=solve(R,C);print('grid',R,C,{c:v[0] for c,v in o.items()},'example c not 0 mod 4:',next(((c,v[1]) for c,v in o.items() if v[0] and c%4),None))
a,w=100,30
for push in([1,-1,1,-1],[7,0,0,0]):
    q=Q([(0,0),(a,0),(a,a),(0,a)],[(d,0) for d in push],[(a,0),(0,a)],w,None,{(0,1,0),(1,2,1),(3,2,0),(0,3,1)})
    E=q.E2();o=[]
    for t in range(401):
        if t in(0,10,100,400):o.append((t,max(abs(v) for k in q.b for v in q.e(q.x,*k)),len(q.b)))
        q.step()
    print('closed square push',push,'(step, largest stretch, bonds)',o,'energy same',q.E2()==E)
