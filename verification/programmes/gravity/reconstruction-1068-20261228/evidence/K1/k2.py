import numpy as np
pi=np.pi
# carriers of D's sheet 2: count crossing a plane vs information actually shared (untagged)
# I <= -ln det(1-K*K); leading term Tr K*K / area = 1/2 sum_z |n.z| p_t(z)^2 ; paper value 1/(16 pi^2 s2), s2=t/6
D=[np.array(v)/np.linalg.norm(v) for v in ((1,0,0),(1,1,0),(1,1,1))]
def p_of(t,N):
    c=np.cos(2*pi*np.fft.fftfreq(N)); return np.fft.ifftn((.5+(c[:,None,None]+c[None,:,None]+c[None,None,:])/6)**t).real
for t in (1,4,16,64,256):
    N=48 if t<=64 else 90
    p=p_of(t,N); v=np.fft.fftfreq(N)*N
    P=[abs(n[0]*v[:,None,None]+n[1]*v[None,:,None]+n[2]*v[None,None,:]) for n in D]
    cnt=np.array([.5*(p*x).sum() for x in P]); tr=np.array([.5*(p*p*x).sum() for x in P])
    sp=lambda a:(a.max()-a.min())/(a.max()+a.min())
    print(t,'count/rho',cnt.round(4),'t*spread %.3f'%(t*sp(cnt)),'| TrK*K',tr,'x16pi^2 s2',(tr*16*pi**2*t/6).round(4),'t*spread %.3f'%(t*sp(tr)))
# direct check of information for a 1D analogue with exact Poisson counts: one inside cell, one outside cell
from math import lgamma
def poiss(l,M): 
    k=np.arange(M); return np.exp(k*np.log(l)-l-np.array([lgamma(i+1) for i in k]))
for rho in (.05,1.,8.):
    for a in (.1,.4): # X~Poi(rho); Y=thin(X,a)+Poi(rho(1-a))
        M=60; px=poiss(rho,M); q=poiss(rho*(1-a),M); I=0; J=np.zeros((M,M))
        for x in range(M):
            b=np.array([np.exp(lgamma(x+1)-lgamma(j+1)-lgamma(x-j+1)+j*np.log(a)+(x-j)*np.log(1-a)) for j in range(x+1)])
            J[x]=px[x]*np.convolve(b,q)[:M]
        py=J.sum(0); mask=J>1e-300; I=(J[mask]*np.log((J/(px[:,None]*py[None,:]+1e-300))[mask])).sum()
        print('pair rho',rho,'a',a,'I %.5f'%I,'bound -ln(1-a^2) %.5f'%(-np.log(1-a*a)),'gauss half %.5f'%(-.5*np.log(1-a*a)),'expected carriers',rho*a)
# E claim 6, own rebuild: exact null space mod a prime of one-cell additive functions
import itertools
M=9
def st(g,h,b):
    b=b[-1:]+b[:-1]; b=list(b); o=[]
    for s,P,j in ((g,5,0),(h,7,4)):
        if s<0: 
            if b[j]: b[j]=0; s=0
        else:
            s=(s+1)%P
            if s==0 and not b[j]: b[j]=1; s=-1
        o.append(s)
    return o[0],o[1],tuple(b)
S=[(g,h,b) for g in range(-1,5) for h in range(-1,7) for b in itertools.product((0,1),repeat=M)]
T=[st(*s) for s in S]; print('one-to-one',len(set(T))==len(S))
# unknowns with ground/zero value set to 0: 5+7+9
def vec(s):
    v=np.zeros(21,int)
    if s[0]>=0:v[s[0]]=1
    if s[1]>=0:v[5+s[1]]=1
    v[12:]=s[2]; return v
A=np.unique(np.array([vec(t)-vec(s) for s,t in zip(S,T)]),axis=0)
print('normalised additive kept functions: dim',21-np.linalg.matrix_rank(A), 'energy kept',not (A @ np.ones(21,int)).any())
