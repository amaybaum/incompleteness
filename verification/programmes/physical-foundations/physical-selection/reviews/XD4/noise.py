"""Which noise does the pull need? Mean response of a matter wave (speed c) to a neutral field (speed b) per shell of scale q=1.
'field' = part from the neutral field's random noise alone (action 1/2 per mode); 'matter' = part from the matter's own noise.
Vacuum of quantum theory = both. Dirac-type matter wave: i d_t psi = (c alpha.k + g beta phi) psi. Units g=1; result = d ln c / d l."""
import numpy as np
u,wu=np.polynomial.legendre.leggauss(60)
def first(f,h=1e-3): return (8*(f(h)-f(-h))-(f(2*h)-f(-2*h)))/(12*h)
def dirac(c,b):
    """Sigma = 1 * S(w,p) + alpha.p-hat * Vv(w,p); shell q=1, weight 1/(2 pi^2) * mean over angles. beta H beta = -H."""
    n=1/(2*np.pi**2); av=lambda g:n*(wu*g).sum()/2
    def full(w,p):
        k=np.sqrt(1+2*p*u+p*p); m=(p+u)/k                       # k = p+q, component of its direction along p
        a,d=1/(w-b-c*k),1/(w+b+c*k)                             # positive and negative matter waves
        return av((a+d)/2)/(2*b), av(-m*(a-d)/2)/(2*b)
    def field(w,p):
        k=np.sqrt(1+2*p*u+p*p); m=(p+u)/k; s=v=0
        for e in (b,-b):
            a,d=1/(w+e-c*k),1/(w+e+c*k); s=s+(a+d)/2; v=v-m*(a-d)/2
        return av(s)/(4*b), av(v)/(4*b)
    r=[]
    for S in (full,field):
        A=-first(lambda w:S(w,0.)[0]); B=first(lambda p:S(0.,p)[1])/c       # w(1+A) - c alpha.p (1+B)
        r.append(B-A)
    return r
if __name__=='__main__':
    for c,b in ((.5,1),(.8,1),(1.3,1),(2,1)):
        print(c,b,'Dirac full, field only',np.round(dirac(c,b),5),'closed',np.round([(b-c)/(6*np.pi**2*b*c*(b+c)**2),-(2*b*b+2*c*c/3)/(4*np.pi**2*b*(b*b-c*c)**2)],5))
