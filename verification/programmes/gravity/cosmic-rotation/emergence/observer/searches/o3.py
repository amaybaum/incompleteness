"""prepared trains: rounds launched from infinity with period P: which residues of P work?"""
from observer import *
import random,itertools
def train(words,P,T,Q=GQ):
    n=len(words); H=(n*P+600)//3+60; z=np.arange(-2*H,80); 
    f=lambda t: dev(z,t)+sum(pulse(z,t-T,k*P)+pulse(z,t-T,k*P+(GO if o else GE))+(pulse(z,t-T,k*P+Q) if Q else 0) for k,o in enumerate(words))
    t=-40;a,b=f(t-1),f(t); i=int(np.flatnonzero(z==-4)[0]); ans=[]
    rd={T+k*P+c:k for k in range(n) for c in (430,431)}
    got=[0]*n
    while t<n*P+760:
        a,b=step(a,b);t+=1
        if t in rd: got[rd[t]]|=int(b[i]!=0)
    m=z>-60
    idle=np.array_equal(a[m],dev(z,t-1)[m]) and np.array_equal(b[m],dev(z,t)[m])
    return got==list(words),idle
if __name__=="__main__":
    random.seed(1)
    for r6 in range(0,12):
        res=[]
        for T in (0,2):
            for w in [(0,0,0,0),(1,1,1,1),(0,1,0,1),(1,0,0,1),(1,1,0,1)]:
                res.append(train(w,900+r6,T))
        print(r6,sum(x and y for x,y in res),'/',len(res))
