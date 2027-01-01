from selector import *
from hybrid import hybrid

for T in range(4):
    A=[run(T,m,4,2,end=1755) for m in (0,1)]
    for t in (T+430,T+431):
        for m in (0,1):
            print('sender',T,m,t,{i:z for i,z in A[m][t].items() if -60<=i<=40},
                  'query',pulse(t-T,500))
    for lo,hi in [(-12,40),(-4,-4)]:
        for m,n in [(0,1),(1,0)]:
            S={}
            for t in (T+430,T+431):
                S[t]=add({i:z for i,z in A[m][t].items() if not lo<=i<=hi},
                         {i:z for i,z in A[n][t].items() if lo<=i<=hi})
            for t in range(T+432,1756):
                r=step(S[t-2],S[t-1])
                if not valid(r): break
                S[t]=r
            H=hybrid(T,m,n)
            flags=[[S.get(t)==H[t],S.get(t)==A[m][t]] for t in (740,741)]
            tail=[read(S,T,u,k) for u,k in [(-4,626),(26,716),(-4,848)]]
            scores=[[0,0],[0,0]]
            if max(S)>=T+1648:
                for h,(x,y,j) in product((m,n),bits):
                    scores[int(h==n)][j]+=int(drive(S,T,h,x,y,j,1,1)[0][1]==3+[x,y][j])
            print('intervene',T,m,n,lo,hi,'end',max(S),'hybrid,old',flags,'tail',tail,'scores m n',scores)
