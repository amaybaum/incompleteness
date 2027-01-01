from extended import *
def answer(R,T,u,k,q):
    t=T+900+k
    w=-300-u
    return (3+(R[t].get(w-1,0)+R[t].get(w+1,0)+q+1)//3-R[t-1].get(w,0))%8
A={s:run(*s,4,2,end=1810) for s in L}
C={s:run(*s,1,2,end=1810) for s in L}
hits=[]
for k,u in product(range(627,901),range(-12,41)):
    r=[answer(A[T,m],T,u,k,q) for (T,m),q in product(L,range(2))]
    if r[:4]*4==r and r[0]==r[1]==r[2]!=r[3]:
        c=[answer(C[T,1],T,u,k,1) for T in range(4)]
        hits.append((k,u,r[0],r[3],c))
print(len(hits),hits[:25])
