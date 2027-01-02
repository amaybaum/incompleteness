import numpy as np, itertools
# direct counting, no linear algebra: cells 0=carrier, 1..4 supplies (x known). random circuits of the elementary gates.
N=5; rng=np.random.default_rng(5)
def H(codes):  # entropy in bits of uniform rows
    c=np.unique(codes,return_counts=True)[1]; q=c/c.sum(); return float(-(q*np.log2(q)).sum())
def gate(x,p,mod,op,a,b,c):
    if op==0: x[b]=(x[b]+x[a])%mod; p[a]=(p[a]-p[b])%mod
    elif op==1: t=x[a].copy(); x[a]=p[a].copy(); p[a]=(-t)%mod
    elif op==2: p[a]=(p[a]-2*x[a]*p[b])%mod; x[b]=(x[b]+x[a]**2)%mod
    elif op==3: p[a]=(p[a]-x[c]*p[b])%mod; p[c]=(p[c]-x[a]*p[b])%mod; x[b]=(x[b]+x[a]*x[c])%mod
def trial(mod,known_p,ngates,prep=None):
    # unknown fine bits: carrier (x,p), supplies' p. coarse bits (mod 4) drawn and told to everybody
    n=2+(N-1); u=np.arange(2**n); b=[(u>>j)&1 for j in range(n)]; f=2 if mod==4 else 1
    co=rng.integers(0,2,(2,N)) if mod==4 else np.zeros((2,N),int)
    x=[co[0][j]+0*u for j in range(N)]; p=[co[1][j]+0*u for j in range(N)]
    x[0]=x[0]+f*b[0]; p[0]=p[0]+f*b[1]
    kx=rng.integers(0,2,N)
    for j in range(1,N): x[j]=x[j]+f*kx[j]; p[j]=p[j]+(0 if known_p else f*b[1+j])
    if prep=='equal': x[1]=co[0][1]+f*b[0]; p[1]=co[1][1]+f*b[1]
    U=b[0]+2*b[1]
    for _ in range(ngates):
        a,bb,c=rng.choice(N,3,replace=False); gate(x,p,mod,rng.choice(4,p=[.4,.3,.1,.2]),a,bb,c)
    I=[]
    for A in range(2**N):
        code=0*u
        for j in range(N):
            if A>>j&1: code=code*mod*mod+x[j]*mod+p[j]
        I.append(2+H(code)-H(code*4+U))
    I=np.array(I); s=I+I[::-1]; return s.max(), sum(1 for A in range(32) if min(I[A],I[31^A])>1.0001)
for nm,args,T in [('Z4 law, x known p unknown',(4,False),400),('control: supply fully known',(4,True),150),('control: equal preparation',(4,False,'eq'),150),('control: one-digit cells Z2',(2,False),400)]:
    m=[];full=0
    for t in range(T):
        r=trial(args[0],args[1],int(rng.integers(5,40)),'equal' if len(args)>2 else None); m.append(r[0]); full+=r[1]>0
    print(nm,'circuits',T,'max I_A+I_B = %.4f'%max(m),'share above 2: %.3f'%(np.mean(np.array(m)>2.0001)),'both sides >1 bit:',full)
# C3 explicit three gates, all 64 states: cells x=0(source),y=1(copy),z=2(helper), x_y=x_z=0
b=[(np.arange(16)>>j)&1 for j in range(4)]; z=0*b[0]
x=[b[0].copy(),z.copy(),z.copy()]; p=[b[1].copy(),b[2].copy(),b[3].copy()]
gate(x,p,2,0,0,2,1); gate(x,p,2,3,0,1,2); gate(x,p,2,0,0,2,1)   # subtract = add mod 2
print('Z2 three gates: copy ok',(x[1]==b[0]).all(),' source p untouched',(p[0]==b[1]).all(),' x untouched',(x[0]==b[0]).all(),'helper back to 0',(x[2]==0).all())
g=[(np.arange(256)>>j)&1 for j in range(8)]; w=lambda i:g[2*i]+2*g[2*i+1]
x=[w(0),0*w(0),0*w(0)];p=[w(1),w(2),w(3)]; q=[t.copy() for t in(x[0],p[0],p[1])]
gate(x,p,4,0,0,2,1); gate(x,p,4,3,0,1,2); x[2]=(x[2]-x[0])%4; p[0]=(p[0]+p[2])%4
print('same three gates in Z4: y=x^2 (coarse copy)',(x[1]==q[0]%2).all(),' kick on p always even',((p[0]-q[1])%2==0).all(),' fine p untouched in share',((p[0]==q[1]).mean()))
