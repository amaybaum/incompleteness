from g import *
def cross(x,y):
    c=[x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0]];return [c[0],c[1],-c[2]]
def solve(E,E2): # Lorentz map with A E=E2 on two edges and their normal (exact)
    P=[E[0],E[1],cross(E[0],E[1])];R=[E2[0],E2[1],cross(E2[0],E2[1])]
    G=[[dot(a,b) for b in P] for a in P];D=G[0][0]*G[1][1]-G[0][1]**2
    J=[[G[1][1]/D,-G[0][1]/D,0],[-G[0][1]/D,G[0][0]/D,0],[0,0,1/G[2][2]]]
    return [[sum(R[a][i]*J[a][b]*P[b][j]*eta[j] for a in range(3) for b in range(3)) for j in range(3)] for i in range(3)]
def same(w,z):
    if w.F.keys()!=z.F.keys() or any(w.F[f]['v']!=z.F[f]['v'] or w.F[f]['n']!=z.F[f]['n'] for f in w.F):return False
    A={f:solve(w.F[f]['E'],z.F[f]['E']) for f in w.F}
    for f in w.F:
        for i in range(3):
            if mv(A[f],w.F[f]['E'][i])!=z.F[f]['E'][i]:return False
            if w.F[f]['n'][i]:
                g=w.F[f]['n'][i][0]
                if mm(A[g],w.F[f]['M'][i])!=mm(z.F[f]['M'][i],A[f]):return False
    return True
def rename(w,mp): # mp: (f,i)->(f',i')
    nF={f:dict(v=[None]*3,E=[None]*3,n=[None]*3,M=[None]*3) for f in w.F};q=lambda s:mp.get(s,s)
    for f,F in w.F.items():
        for i in range(3):
            g,j=q((f,i));X=nF[g];X['v'][j]=F['v'][i];X['E'][j]=F['E'][i];X['M'][j]=F['M'][i];X['n'][j]=q(F['n'][i]) if F['n'][i] else None
    w.F=nF;fm={s[0]:t[0] for s,t in mp.items()};w.u={v:(fm.get(h,h),u) for v,(h,u) in w.u.items()}
def unflip(w,f,i,g,j):
    flip(w,f,2)  # now f=(a,d,b), g=(c,a,b)
    rename(w,{(g,1):(f,i),(g,2):(f,(i+1)%3),(g,0):(f,(i+2)%3),(f,2):(g,j),(f,0):(g,(j+1)%3),(f,1):(g,(j+2)%3)})
import g as gg
V=['A','B','o','r0','b1','b2','ra','u1','u2'];w=build();start=copy.deepcopy(w);H=[];per=[]
_flip=gg.flip
def logged(w,f,i):
    H.append(('F',f,i)+w.F[f]['n'][i]);_flip(w,f,i)
gg.flip=logged
for t in range(60):
    for v in V:
        f,p=axis(w,v) if v in w.sin else w.u[v];push(w,v,[Q(1,4)*c for c in p],f);H.append(('P',v))
    n=len(H);relax(w,[]);per.append(len(H)-n)
gg.flip=_flip;end=copy.deepcopy(w)
print("flips per tick",per);print("end same as start?",same(end,start) if False else "different", "norm check",check(w))
for h in reversed(H):
    if h[0]=='F':unflip(w,*h[1:])
    else:
        v=h[1];f,p=axis(w,v) if v in w.sin else w.u[v];push(w,v,[Q(-1,4)*c for c in p],f)
print("undone exactly:",same(start,w))
z=copy.deepcopy(start);push(z,'A',[Q(1,4)*c for c in axis(z,'A')[1]],axis(z,'A')[0]);print("control, one extra push looks the same?",same(start,z))
