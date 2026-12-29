import random,sys
q=3
CH=[]
for j in range(4):
    a=[0]*5;b=[0]*5;a[j]=1;b[(j+1)%5]=1;b[(j+2)%5]=-1;a[(j+3)%5]=-1;CH.append((a,b))
for a,b in CH:
    for c,d in CH: assert sum(a[i]*d[i]-b[i]*c[i] for i in range(5))%q==0
class Span:
    def __init__(s):s.r={}
    def red(s,v):
        v=v[:]
        for k in sorted(s.r):
            if v[k]:
                f=v[k];w=s.r[k];v=[(x-f*y)%q for x,y in zip(v,w)]
        return v
    def add(s,v):
        v=s.red(v)
        for k,x in enumerate(v):
            if x: s.r[k]=[(x*y)%q for y in v];return
    def has(s,v):return not any(s.red(v))
def inv(M):
    M=[r[:] for r in M];n=len(M)
    for c in range(n):
        p=next((r for r in range(c,n) if M[r][c]),None)
        if p is None:return False
        M[c],M[p]=M[p],M[c];g=M[c][c]
        for r in range(c+1,n):
            if M[r][c]:
                f=M[r][c]*g%q;M[r]=[(x-f*y)%q for x,y in zip(M[r],M[c])]
    return True
def run(N,rnd,mode='store',exch=True,start='foreign',cap=60):
    # variables: 12 for six cells, N store digits, 1 probe partner, then fresh ones
    n=13+N+(4*cap+4 if mode=='fresh' else 0); e=lambda i:[int(k==i) for k in range(n)]; z=[0]*n
    cells=[[z,e(2*i+1)] for i in range(6)]       # x known, p unknown
    if start=='foreign': cells[0]=[e(0),z]; cells[5]=[e(10),e(11)]   # one with p known; the foreign pair is loose at first
    goal=[e(10),e(11)] if start=='foreign' else [e(11)]
    st=[e(12+i) for i in range(N)]; par=e(12+N); fr=13+N; S=Span()
    while N:
        M=[[rnd.randrange(q) for _ in range(N)] for _ in range(N)]
        if inv(M):break
    for r in range(1,cap+1):
        if exch or r==1:
            i=rnd.randrange(5);cells[i],cells[5]=cells[5],cells[i]
        for a,b in CH:
            f=z
            for i in range(5):f=[(u+a[i]*v+b[i]*w)%q for u,v,w in zip(f,cells[i][0],cells[i][1])]
            S.add(f)
            if mode!='known':
                for i in range(5):
                    if b[i]:cells[i][0:1]=[[(u+b[i]*k)%q for u,k in zip(cells[i][0],par)]]
                    if a[i]:cells[i][1:2]=[[(u-a[i]*k)%q for u,k in zip(cells[i][1],par)]]
            if mode=='store':
                st=[[sum(M[i][j]*st[j][k] for j in range(N) if M[i][j])%q for k in range(n)] for i in range(N)]; par,st[0]=st[0],par
            elif mode=='fresh': par=e(fr);fr+=1
        if all(S.has(g) for g in goal):return r
    return None
if __name__=='__main__':
    R=random.Random(8)
    for N in(1,2,4,8,16):
        a=[run(N,R) for _ in range(12 if N<16 else 5)];print('N',N,'rounds',a,flush=True)
    for N in(4,8): print('N',N,'CONTROL no exchange after round 1:',[run(N,R,exch=False,cap=40) for _ in range(4)])
    print('CONTROL fresh digits:',[run(4,R,'fresh',cap=60) for _ in range(3)])
    print('kicks known:',[run(4,R,'known') for _ in range(12)])
    print('all cells x known: store',[run(4,R,start='all',cap=40) for _ in range(5)],'kicks known',[run(4,R,'known',start='all',cap=40) for _ in range(5)])
