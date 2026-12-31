import numpy as np, math
from scipy.optimize import minimize
rng=np.random.default_rng(0)
def D(l,m): 
    l=np.clip(l,1e-12,1-1e-12);m=np.clip(m,1e-12,1-1e-12); return l*np.log2(l/m)+(1-l)*np.log2((1-l)/(1-m))
def cost(z):
    f=np.exp(z[:4]);f/=f.sum(); m=np.exp(z[4:8]);m/=m.sum(); l=z[8:12]
    return (f*np.log2(4*f)).sum()+(f*D(l,m)).sum()
for S in (2.1,2.5,2*math.sqrt(2),3.2):
    best=(9,)
    for t in range(60):
        z=np.concatenate([rng.normal(size=4)*.7,rng.normal(size=4)*1.5,rng.random(4)])
        r=minimize(cost,z,constraints=[{'type':'eq','fun':lambda z:4-2*z[8:12].sum()-S}],bounds=[(-8,8)]*8+[(1e-9,1-1e-9)]*4,method='SLSQP',options=dict(maxiter=500))
        if r.success and r.fun<best[0]:
            f=np.exp(r.x[:4]);f/=f.sum(); m=np.exp(r.x[4:8]);m/=m.sum(); best=(r.fun,f,m,r.x[8:])
    w=(S+4)/8
    print(S,best[0],'sym',w*math.log2(w/.75)+(1-w)*math.log2((1-w)/.25)); print([np.round(x,3) for x in best[1:]])
