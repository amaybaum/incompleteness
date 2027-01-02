"""Repeats the computed claims of REPORT.md."""
import numpy as np,time
from flow import fermion_p,fermion_x,fermion,boson_x,rhs,flow,sunset
from noise import dirac
from warmvac import stiff
from long import long
P=np.pi; t0=time.time(); ok=True
def say(name,c,*v):
    global ok; ok&=bool(c); print('ok ' if c else 'BAD',name,*v,f'[{time.time()-t0:.0f}s]',flush=True)
G=np.random.default_rng(5)
q=G.uniform(.3,2,(50,2)); say('fermion coefficients: momentum space = position space = closed form',all(np.allclose(f(c,b),fermion(c,b),rtol=1e-6) for f in (fermion_p,fermion_x) for c,b in q))
say('scalar coefficients',all(np.allclose(boson_x(c),(1/(4*P*P*c**3),1/(4*P*P*c)),rtol=1e-6) for c in q[:,0]))
bad=0
for n in (1,2,3,5):
    v=np.ones(2*n+1); e=1e-4; J=np.array([(rhs(v+e*d)-rhs(v-e*d))[:n+1]/(2*e) for d in np.eye(2*n+1)[:n+1]]).T
    bad+=not np.allclose(np.sort(np.linalg.eigvals(J).real)*24*P*P,[-1-6*n]+[-1]*(n-1)+[0],atol=1e-5)
    bad+=not np.isclose(rhs(v)[-1],-(2*n+3)/(8*P*P))
say('rates g^2/24pi^2 (between species, any number), 1+6n for the scalar; coupling falls with 2n+3',bad==0)
bad=0
for _ in range(100):
    v=G.uniform(.2,2,7); w=flow(v,60,h=.2); bad+=w[:4].max()>v[:4].max()+1e-9 or w[:4].min()<v[:4].min()-1e-9 or np.ptp(w[:4])>=np.ptp(v[:4])
say('100 random starts, three species: range of speeds only shrinks',bad==0)
v=np.array([1.0005,.9995,1.,4*P,4*P]); r=[]
for l in (1e2,3e3): w=flow(v,l,h=.2); r.append(((w[0]-w[1])/1e-3)/(w[3]/(4*P))**(1/21))
say('running coupling: gap = (coupling ratio)^(1/21)',np.allclose(r,1,atol=2e-3),np.round(r,4))
w=flow([1,.5,.8,1,1],28*np.log(10)); say('28 decades, g^2=1: gap .5 becomes',abs(w[0]-w[1]-.444)<.002,round(w[0]-w[1],4))
say('decades for 1e-20 at frozen g^2 = 1, 4pi, 24pi^2',True,np.round(480*P*P/np.array([1,4*P,24*P*P]),0),'QED running, one species: logarithm',f'{1e10*3*P/2*137:.1e}')
d=1e-3; h=(1/3)**2/2; rate=-(sunset(1+d,1-d)/(1+d)-sunset(1-d,1+d)/(1-d))*h/2/(2*d); say('quartic scalars: rate 2/3 (lam/48pi^2)^2',np.isclose(rate,2/3/(48*P*P)**2,rtol=1e-4))
x=.1; g=0; dl=.1
for _ in range(400000): g+=2/3*x*x*dl; x-=10*x*x*dl
say('quartic scalars: total pull stays below x0/15',abs(g-.1/15)<1e-4,round(np.exp(-g),5))
bad=0
for _ in range(200):
    v1,v2,K1,K2=G.uniform(.5,2,4); g=G.uniform(-1,1)*.9*(v1*v2/K1/K2)**.5; H=np.diag([v1*K1,v2*K2,v1/K1,v2/K2]); H[2,3]=H[3,2]=g
    Z=np.zeros((2,2)); E=np.block([[Z,np.eye(2)],[np.eye(2),Z]]); u=np.sort(np.linalg.eigvals(E@H).real)[2:]**2; bad+=not np.isclose((u[1]-u[0])**2,(v1**2-v2**2)**2+4*g*g*K1*K2*v1*v2)
say('two quantum liquids on a line: coupling drives the speeds apart',bad==0)
say('Dirac-type matter: vacuum noise pulls to b; noise of the field alone only slows',all(np.allclose(dirac(c,1),[(1-c)/(6*P*P*c*(1+c)**2),-(2+2*c*c/3)/(4*P*P*(1-c*c)**2)],rtol=1e-4) for c in (.5,.8,1.3,2)))
c=np.array([.5,.25]); rr=[]
for i in range(40000): c=c*np.exp(-.1*(2+2*c*c/3)/(4*P*P*(1-c*c)**2)); rr.append(c[0]/c[1])
say('... ratio of two such species freezes, not at 1',abs(rr[-1]-rr[-10000])<1e-6 and rr[-1]>1.2,round(rr[-1],4))
a=[stiff(L,sweeps=s)[1] for L,s in ((4,1000),(8,500))]; say('warm classical rotors, own labels: same two speeds at box 4 and 8',np.allclose(a[0],a[1],atol=.01) and a[0][1]/a[0][0]>1.5,np.round(a,4).tolist())
a=long(lam=20.,times=(0,400))[0]; b=long(al=.7,be=.5,times=(0,400))[0]
say('equal-action start: site coupling keeps it, link coupling turns it into heat (actions slow..fast waves)',a[1][:2].mean()<.7 and b[1][:2].mean()>.9 and b[1][3]<.47,a[1].round(2),b[1].round(2))
print('all as expected' if ok else 'SOMETHING FAILED')
