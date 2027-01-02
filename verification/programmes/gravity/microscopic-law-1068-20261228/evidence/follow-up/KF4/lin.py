import numpy as np
# state (y,x,D); one tick: p=zC x - z y; b; p'=p-2b(p+D); x'=(zCx-p')/z ; D'=p+D+p'
def setup(z,kap,C):
    b=z*kap/(1+z*kap)
    p=np.array([-z,z*C,0.]);D=np.array([0,0,1.]);pp=p-2*b*(p+D)
    M=np.array([[0,1,0],(z*C*np.array([0,1,0])-pp)/z,p+D+pp])
    G=np.array([[z,-z*C,0],[-z*C,z,0],[0,0,kap]],float)
    assert abs(M.T @ G @ M-G).max()<1e-9
    w,V=np.linalg.eig(M);j=np.argmin(np.where(w.imag>1e-12,np.angle(w),9));v=V[:,j]
    v=v/np.sqrt((v.conj() @ G @ v).real);l=v.conj() @ G   # coefficient functional
    return np.angle(w[j]),l
if __name__=="__main__":
    for z,kap in((4,1),(4,4),(6,1)):
        print(z,kap)
        for k in(.02,.1,.2,.39,.785):
            C=(np.cos(k)+z/2-1)/(z/2);w,l=setup(z,kap,C)
            # error eta in p': x' -= eta/z, D' += eta
            lu=l @ np.array([0,-1/z,1.]);print(k,w,w/np.arccos(C),abs(lu)/k)
