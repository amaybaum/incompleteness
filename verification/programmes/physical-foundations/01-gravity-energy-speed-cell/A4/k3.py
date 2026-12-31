# (1) real-time full step: I0 = zone average of 1/(2 sin w) or 1/sin w with cos w = C/3. (2) naive fermion constant, own formula
import numpy as np, math
for N in (60,120,180):
    k=2*np.pi*(np.arange(N)+.5)/N; c=np.cos(k)
    C=(c[:,None,None]+c[None,:,None]+c[None,None,:])/3
    v=(1/np.sqrt(1-C*C)).mean(); print(N,"<1/sin w>",v,"-> -(2pi/3sqrt3)*that*{1,1/2}",-2*math.pi/3/math.sqrt(3)*v,-math.pi/3/math.sqrt(3)*v)
def ferm(w0,m2,L):
    k=2*np.pi*(np.arange(L)+.5)/L; w=[w0,1.,1.,1.]
    def sh(v,i): s=[1]*4; s[i]=L; return v.reshape(s)
    k2=[sh(w[i]*(2-2*np.cos(k)),i) for i in range(4)]; s2=[sh(w[i]*np.sin(k)**2,i) for i in range(4)]
    c=[sh(.5*(1+np.cos(k)),i) for i in range(4)]
    K=sum(k2)+m2; D=sum(s2)+m2; Sc=sum(c); I=(1/K).mean()
    z=[]
    for i in (0,1):
        a=s2[i]/D; z.append(-I/(2*w[i])+(a/K).mean()/(2*w[i])-2*(a*(2*c[i]-Sc)/K**2).mean())
    return 4*math.pi*math.sqrt(w0)*(z[1]-z[0])
for w0 in (1.,3.):
    for m2 in (.16,.08,.04):
        print("fermion xi^2",w0,"m2",m2,[round(ferm(w0,m2,L),5) for L in (32,44)])
