import numpy as np, itertools
# world W2 of N in 3 dimensions: f'' = 2Pf' - f + e ; moving matter. wave speed c=1/sqrt6 cells per tick
def run(N,pos,T,h):
    a=np.zeros((N,)*3); b=a.copy(); J=[]; c=N//2; s=slice(c-h,c+h+1)
    for t in range(T):
        L=-6*b
        for ax in (0,1,2): L+=np.roll(b,1,ax)+np.roll(b,-1,ax)
        n=2*b-a+L/6; x=pos(t); n[(c+x[0],c+x[1],c+x[2])]+=1
        J.append(-L[s,s,s].sum()/6)   # flux through cube at the tick when source acts
        a,b=b,n
    return np.array(J)
c=6**-.5
J=run(64,lambda t:(0,0,0),70,5); print('rest: one-tick reading t=55..69 %.3f'%J[55:].mean())
for m in (8,5,4):
    tc=72; J=run(80,lambda t:((t-tc)//m,0,0),tc+m,5); r=J[tc-0:tc+m].mean(); v=1/m/c
    print('uniform motion, one cell per',m,'ticks, v/c %.3f one-tick reading (cycle mean) %.3f; paper artanh(v)/v %.3f; 1/sqrt(1-v^2) %.3f'%(v,r,np.arctanh(v)/v,1/np.sqrt(1-v*v)))
osc=lambda t:(abs((t//3)%8-4)-2,0,0)
J=run(64,osc,240,5)
print('moving inside the cube for ever: one-tick range %.2f..%.2f'%(J[60:].min(),J[60:].max()),'averages T=30,60,120,240',[round(J[:T].mean(),3) for T in (30,60,120,240)])
# filled W2: best multiple of the flux (torus 48, cube 10): error^2/(v|B|)
N=48;k=2*np.pi*np.fft.fftfreq(N);C=np.cos(k);w=np.arccos(.5+(C[:,None,None]+C[None,:,None]+C[None,None,:])/6)
o=np.zeros(N);o[:10]=1;F=abs(np.fft.fft(o))**2;S=F[:,None,None]*F[None,:,None]*F[None,None,:];S[0,0,0]=0;S/=S.sum()
o1=[];o2=[]
for t in range(200,400):
    mt=np.cos((t+.5)*w)/np.cos(w/2); A=(S*(1-mt)).sum();V=(S*(1-mt)**2).sum(); o1.append((S*mt**2).sum()); o2.append(1-A*A/V)
print('filled, one tick: flux/kappa %.3f, best multiple of the flux %.3f'%(np.mean(o1),np.mean(o2)))
# F3: maps commuting with all exchanges inside energy classes; energy NOT readable from outside
cls=[(0,1,2),(3,4,5),(6,)]; G=[]
for p in itertools.permutations(cls[0]):
    for q in itertools.permutations(cls[1]): G.append(dict(zip(cls[0]+cls[1]+cls[2],p+q+(6,))))
for i in range(7): print('interior content',i,'may go only to',[j for j in range(7) if all(g[j]==j for g in G if g[i]==i)],end='; ')
print()
# F7: Gaussian matter: spectrum check, 1d box n: state exists iff s2*b*k2 < lowest eigenvalue; bound at that edge
for n in (10,40,160):
    lam=2-2*np.cos(np.pi/(n+1)); print('F7 gaussian matter n',n,'largest allowed s2*beta*kappa^2 %.5f, bound 2/n %.5f'%(lam,2/n))
