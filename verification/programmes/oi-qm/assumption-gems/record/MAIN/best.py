# case K = g*(-1)^(w+v): the second note is a weakened repeat of the first. Then with X_s, P_s in [-1,1] (means of "x right", "p right" given lam):
# compatible <=> E P_s P_t = g E X_s X_t ; silent always. X0=M+D, X1=M-D, P0=n+d, P1=d-n : S = 2 E M + 2 E n. |M|+|D|<=1, |n|+|d|<=1
import numpy as np,sys
from scipy.optimize import linprog
L=int(sys.argv[1]); g_=np.linspace(-1,1,2*L+1)
T=np.array([(m,d) for m in g_[g_>=-.5] for d in g_[g_>=0] if abs(m)+d<=1+1e-9]); n=len(T)
def val(g):
    m2,d2=T[:,0]**2,T[:,1]**2; Z=np.zeros(n); O=np.ones(n)
    A=[np.r_[O,Z],np.r_[Z,O],np.r_[g*m2,-d2],np.r_[g*d2,-m2]]
    r=linprog(-np.r_[2*T[:,0],2*T[:,0]],A_eq=np.array(A),b_eq=[1,1,0,0],method='highs'); return -r.fun,r.x
b=max(((val(g)[0],g) for g in np.linspace(.3,1,36))); b=max(((val(g)[0],g) for g in np.linspace(b[1]-.02,b[1]+.02,21)))
x=val(b[1])[1]; print(L,b,[(('X' if j<n else 'P'),T[j%n].round(4).tolist(),round(x[j],4)) for j in np.nonzero(x>1e-9)[0]])
