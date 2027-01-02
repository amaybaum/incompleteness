# (A) T1 sharpened: lam^2 - p lam + q with p,q integer Laurent in 2 variables. Bounded roots <=> every root is (root of unity) x monomial^(1/b)?
import numpy as np, itertools
n=24;g=2*np.pi*(np.arange(n)+.37)/n;a,b=np.meshgrid(g,2.2360679*g);a=a.ravel();b=b.ravel()
P=[(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)];X=np.exp(1j*np.array([p[0]*a+p[1]*b for p in P]))
def run(coefs,name):
    ok=0;nonmono=0;tot=0
    C=np.array(list(itertools.product(coefs,repeat=len(P))))
    for q0 in (1,-1,0,'z'):
        q=X[1] if q0=='z' else q0*np.ones(n*n)
        for ch in np.array_split(C,max(1,len(C)//4000)):
            p=ch@X;s=np.sqrt(p*p-4*q+0j);r1=(p+s)/2;r2=(p-s)/2;m=np.maximum(abs(r1),abs(r2)).max(1);good=np.where(m<1+1e-7)[0];tot+=len(ch)
            for i in good:
                ok+=1
                # exact linear dispersion: power sums tr T^t, t=1..12, have mean square <= 4 (integer supports of <=4 terms) and lam^12 has |trace coefficient| pattern of monomials:
                t12=r1[i]**12+r2[i]**12
                # frequencies: grid test, t12 must equal a sum of <=2 monomials e^{i(k.r)}, |r|<=12
                R=np.arange(-12,13);F=np.exp(-1j*np.outer(R,a))[:,None,:]*np.exp(-1j*np.outer(R,b))[None]
                best=np.inf
                A=abs((F*t12).mean(-1));u=np.unravel_index(np.argsort(-A.ravel())[:6],A.shape)
                M=np.array([np.conj(F[x,y]) for x,y in zip(*u)]+[np.ones(n*n)])
                for c in [()]+list(itertools.combinations(range(7),1))+list(itertools.combinations_with_replacement(range(7),2)):
                    v=sum((M[j] for j in c),np.zeros(n*n));best=min(best,abs(t12-v).max())
                nonmono+=best>1e-5
    print(name,'rules',tot,'without growing waves',ok,'of these not pure shifts',nonmono)
run((-1,0,1),'whole-number coefficients')
# control: halves
C=[0,.5,.5,.5,.5,0,0];p=np.array(C)@X;s=np.sqrt(p*p-4+0j);print('control 1/2(sum of 4)-before: max|root|',max(abs((p+s)/2).max(),abs((p-s)/2).max()),'speeds along axis, diagonal',np.sqrt(.5),np.sqrt(.5))
