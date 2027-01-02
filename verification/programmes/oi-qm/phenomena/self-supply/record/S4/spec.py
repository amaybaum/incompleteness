import numpy as np
rho=np.sqrt(2/27)
def lam(L):
    c=np.cos(2*np.pi*np.arange(L)/L)
    return (2/3)*(c[:,None,None]+c[None,:,None]+c[None,None,:])
def pred(l,s,r=rho):
    V=np.mean(s*s*r*r/(r*r+l*l*s*s)); return np.sqrt(V/(1-V/s**2)), s*r/np.sqrt(V)
if __name__=="__main__":
    for L in (34,62,106,202,302):
        l=lam(L)
        for w in (30,300,3000,30000):
            s=np.sqrt((w*w-1)/12); a,b=pred(l,s); print(L,w,"Ec %.3f Ep %.3f  prod/(rho s) %.4f  Ec/sqrt(rho s) %.3f"%(a,b,a*b/rho/s,a/np.sqrt(rho*s)))
