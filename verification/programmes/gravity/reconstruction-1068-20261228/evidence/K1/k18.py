# tangent test: full nonlinear world, plane source on one component, finite difference; three axes, both noise hands
import numpy as np,time
rng=np.random.default_rng(23);L=14;T=6
S=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1.+0j,-1])]
V=[np.linalg.eigh(s)[1] for s in S]
def walk(p,inv=False):
    for a in((0,1,2) if inv else (2,1,0)):
        v=V[a];m=p @ v[:,0].conj();q=p @ v[:,1].conj();e=-1 if inv else 1
        p=np.roll(m,-e,a)[...,None]*v[:,0]+np.roll(q,e,a)[...,None]*v[:,1]
    return p
def step(p,c,g,opp):
    a=np.exp(-1j*g*(abs(c)**2).sum(-1,keepdims=True));b=np.exp(-1j*g*(abs(p)**2).sum(-1,keepdims=True))
    return walk(p*a),walk(c*b,opp)
for opp,g,M in((False,.15,60),(False,.075,60),(False,.3,40),(True,.15,40)):
    R=np.zeros((M,3,L),complex);t0=time.process_time();n=0
    for m in range(M):
        N=lambda:(rng.normal(size=(L,L,L,2))+1j*rng.normal(size=(L,L,L,2)))/2**.5
        p0,c0=N(),N();h=1e-4
        a=m%3
        for a in range(3):
            v=V[a][:,1];z=rng.integers(L);sh=[1,1,1,2];src=np.zeros((L,L,L,2),complex);ix=[slice(None)]*3;ix[a]=z;src[tuple(ix)]=v
            r=0
            for ph in(1,1j): # keep only the phase-keeping part of the response
                P=[(p0+e*h*ph*src,c0) for e in(1,-1)]
                for t in range(T):P=[step(p,c,g,opp) for p,c in P]
                r=r+(P[0][0]-P[1][0])/(2*h)/ph/2
            f=(r @ v.conj()).sum(tuple(i for i in range(3) if i!=a))/L**2
            R[m,a]=np.roll(f,-z)
        n=m+1
        if time.process_time()-t0>5.5:break
    R=R[:n]*np.exp(2j*g*0+1j*2*T*np.arctan(g))
    for D in(0,2,4):
        r=R[:,:,(T-D)%L];r=(r-(D==0))/g**2
        print("opposite" if opp else "same","g",g,"n",n,"behind",D,"(resp-free)/g^2:",[ "%.3f(%.0f)"%(r[:,a].real.mean(),1000*r[:,a].real.std()/n**.5) for a in range(3)],flush=True)
