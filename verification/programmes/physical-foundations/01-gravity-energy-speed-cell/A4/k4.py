# naive-fermion constant again, using reflection symmetry (one sixteenth of the zone), common mass regulator m2 -> 0
import numpy as np, math
def ferm(w0,m2,L):
    k=2*np.pi*(np.arange(L//2)+.5)/L; w=[w0,1.,1.,1.]
    def sh(v,i): s=[1]*4; s[i]=len(k); return v.reshape(s)
    k2=[sh(w[i]*(2-2*np.cos(k)),i) for i in range(4)]; s2=[sh(w[i]*np.sin(k)**2,i) for i in range(4)]
    c=[sh(.5*(1+np.cos(k)),i) for i in range(4)]
    iK=1/(k2[0]+k2[1]+k2[2]+k2[3]+m2); iD=1/(s2[0]+s2[1]+s2[2]+s2[3]+m2); Sc=sum(c); I=iK.mean(); z=[]
    for i in (0,1):
        X=iD*iK*s2[i]; z.append(-I/(2*w[i])+X.mean()/(2*w[i])-2*(X*iK*(2*c[i]-Sc)).mean())
    return 4*math.pi*math.sqrt(w0)*(z[1]-z[0])
for m2,Ls in ((.08,(64,96)),(.04,(72,112)),(.02,(96,120))): print(m2,[(L,round(ferm(3.,m2,L),5)) for L in Ls],flush=True)
print("control xi=1:",ferm(1.,.04,64))
