from core import *
# (1) delayed launch imitates the 'angle': source 0 launched 8k ticks later / 8k layers further, analyser unchanged, original phase reader
C=np.array([2,1,1,0]);F=lambda v:(2*v-(v%4)+8*C[v%4])%48
raw=lambda s,delay,t:(-(t-delay)-8*s+F(t))%48
print('p after path delay 8k, source index 0:',[sum(int(raw(0,8*k,t)<24) for t in range(48,56))/8 for k in range(6)])
print('same table by source index -k        :',[sum(int(raw(-k,0,t)<24) for t in range(48,56))/8 for k in range(6)])
# (2) scanner with random errors, 3-D cube 48^3, overlapping waves
def cube(s,t,n=48):
    g=np.arange(n);l=(g[:,None,None]+g[None,:,None]+g[None,None,:]);u=t-l;v=t+l
    return (-u-8*s+2*v-(v%4)+8*C[v%4])%48
rng=np.random.default_rng(0)
for lab,p in (('single error',None),('1e-4',1e-4),('1e-3',1e-3),('1e-2',1e-2)):
    bad=[];n=0
    for k in range(8):
        a,b=cube(k%6,0),cube(k%6,1)
        if p is None: b[tuple(rng.integers(-6,7,3))]+=rng.choice([-1,1]); 
        else:
            for z in(a,b): m=rng.random(z.shape)<p; z[m]+=rng.choice([-1,1],m.sum())
        s=Sim(48,a%48,b%48,1); wr=[]
        for t in range(2,50):
            s.to(t); wr.append((s.b!=cube(k%6,t)).mean())
        clickerr=((s.b<24)!=(cube(k%6,49)<24)).mean(); bad.append((wr[8],wr[-1],clickerr))
    print('scanner',lab,'cells wrong at t=10, t=49, clicks wrong at 49:',np.round(np.mean(bad,0),4),flush=True)
