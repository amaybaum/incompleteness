import numpy as np, sys
from core import *
z=np.arange(-1100,1101); c0=1100; W=100
def st(t,A,B): return (clock(t)*(abs(z)==72)+pulse(z,t,0)+pulse(z,t,A)+pulse(-z,t,B)).astype(np.int8)
prs=[(310,310),(310,514),(514,514)]
a=np.array([st(-1,*p) for p in prs]);b=np.array([st(0,*p) for p in prs])
for t in range(1,T+1): a,b=step(a,b)
win=abs(z)<=W
S=[(a[i,win].copy(),b[i,win].copy()) for i in range(3)]
for s in S: print([(int(z[win][i]),int(s[1][i])) for i in np.flatnonzero(s[1])],[(int(z[win][i]),int(s[0][i])) for i in np.flatnonzero(s[0])])
# time now = 0 mod 4 (T=1628). inject at local time -1,0
lags=np.arange(330,330+1800,2)
def inject(states,side,sgn=1):
    n=len(states);m=len(lags)
    A=np.zeros((n*m,len(z)),np.int8);B=A.copy()
    for i,s in enumerate(states):
        A[i*m:(i+1)*m][:,win]=s[0];B[i*m:(i+1)*m][:,win]=s[1]
    L=np.tile(lags,n)[:,None]
    A+=(sgn*pulse(side*z,-1,L)).astype(np.int8);B+=(sgn*pulse(side*z,0,L)).astype(np.int8)
    return A,B
def runinj(states,side,sgn,Tend=2*T):
    A,B=inject(states,side,sgn)
    # crop domain dynamic: use zero edges; outputs may hit the edge -> absorbing (edge cells fixed) is fine if far; edges at 1100
    for t in range(1,Tend+1):
        A,B=step(A,B)
        A[:,[0,-1]]=0;B[:,[0,-1]]=0
        if t%200==0: # wipe far outgoing to avoid edge reflections
            far=abs(z)>900
            # incoming still possible far left; only wipe on the opposite/when lag passed
            if t>1700: A[:,far]=0;B[:,far]=0
    return A,B
if __name__=="__main__":
  for side in(1,-1):
    for sgn in(1,-1):
        A,B=runinj(S,side,sgn)
        m=len(lags);X=[(A[i*m:(i+1)*m][:,win],B[i*m:(i+1)*m][:,win]) for i in range(3)]
        eq=lambda i,j:np.flatnonzero((X[i][0]==X[j][0]).all(1)&(X[i][1]==X[j][1]).all(1))
        print(side,sgn,'S1=S2',lags[eq(0,1)],'S1=S3',lags[eq(0,2)],'S2=S3',lags[eq(1,2)],flush=True)
