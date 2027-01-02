import numpy as np
# arrays: dict slot -> [x,p], integer arrays mod 4. Every shear is a canonical polynomial map.
def rec(S):
    g,R,C,M=S['g'],S['R'],S['C'],S['M']; q=C[0]**2; pm=M[1]
    M[0]=(M[0]+g[0]*R[0]*q)%4
    C[1]=(C[1]-2*g[0]*R[0]*C[0]*pm)%4; g[1]=(g[1]-R[0]*q*pm)%4; R[1]=(R[1]-g[0]*q*pm)%4
def reada(S,dec=True):
    g,E,C,M,F=S['g'],S['E'],S['C'],S['M'],S['F']; s=M[0] if dec else 0*M[0]; k=1-s*s; pf=F[1]; a=g[0]*E[0]
    F[0]=(F[0]+a*k*C[0])%4
    C[1]=(C[1]-a*k*pf)%4; M[1]=(M[1]+2*a*s*C[0]*pf)%4
    g[1]=(g[1]-E[0]*k*C[0]*pf)%4; E[1]=(E[1]-g[0]*k*C[0]*pf)%4
def readb(S,dec=True):
    g,E,C,M,F=S['g'],S['E'],S['C'],S['M'],S['F']; s=M[0] if dec else 0*M[0]; pf=F[1]; a=g[0]*E[0]; pc=C[1]
    F[0]=(F[0]+a*s*s*pc)%4
    C[0]=(C[0]+a*s*s*pf)%4; M[1]=(M[1]-2*a*s*pc*pf)%4
    g[1]=(g[1]-E[0]*s*s*pc*pf)%4; E[1]=(E[1]-g[0]*s*s*pc*pf)%4
def cadd(S,Y,X,sg):
    g,Z=S['g'],S['Z']; X=S[X];Y=S[Y]; c=sg*g[0]*Z[0]; py=Y[1]; x=X[0]
    Y[0]=(Y[0]+c*x)%4; X[1]=(X[1]-c*py)%4; g[1]=(g[1]-sg*Z[0]*x*py)%4; Z[1]=(Z[1]-sg*g[0]*x*py)%4
def site(S,dec=True):
    rec(S); reada(S,dec); readb(S,dec); cadd(S,'M','F',1); cadd(S,'F','M',-1); cadd(S,'M','F',1)
SL=['g','M','R','E','Z','C','F']; MOVE={'g':0,'M':0,'R':1,'E':1,'Z':1,'C':1,'F':-1}
def shift(S):
    for k in SL:
        if MOVE[k]: S[k]=[np.roll(S[k][0],MOVE[k],-1),np.roll(S[k][1],MOVE[k],-1)]
def step(S,dec=True): site(S,dec); shift(S)
