"""Stage 2: who gets the remainder? Twists in radians, each counted round the body's own pole; X = sign cos, Y = sign sin."""
from remainder import *
from math import pi
M=20000
sg=lambda k,f:np.sign(np.cos(f) if k=='X' else np.sin(f))
near=lambda k,f:(np.round(f/pi)*pi if k=='X' else np.round(f/pi-.5)*pi+pi/2)
# 1 law of motion: eb*dphi_i + eJ*d(total) = torque_i ; the asked body feels the torque of the pull towards its two places, the others none
def relax(ph,i,k,eJ,eb,T=12,dt=.02):
    n=ph.shape[1]; A=np.linalg.inv(eb*np.eye(n)+eJ*np.ones((n,n))); g=1/A[i,i]
    for _ in range(int(T/dt)): ph=ph+dt*np.outer((-1 if k=='X' else 1)*np.sin(2*ph[:,i])*g,A[:,i])
    return ph
def count(eJ,eb):
    r=[]
    for ks in('XXX','XYY','YXY','YYX'):
        p=rng.random((3000,3))*2*pi; p[:,2]=-p[:,0]-p[:,1]; v=1; left=p
        for k in ks: left=relax(left,0,k,eJ,eb); v=v*sg(k,left[:,0]); left=left[:,1:]
        r.append(v.mean()*(1 if ks=='XXX' else -1))
    return r
for eJ in(0,.2,.4142,.7072,1): print('joint/bath friction %5.1f: share handed over %.2f (pair) %.2f (three); signed XXX,XYY,YXY,YYX:'%(eJ,eJ/(1+eJ),2*eJ/(1+2*eJ)),*['%.3f'%x for x in count(eJ,1.)])
# 2 ideal: share l of each remainder goes to the next body
def chain(ks,l):
    n=len(ks); p=rng.random((M,n))*2*pi; p[:,-1]=-p[:,:-1].sum(1); v=1
    for i,k in enumerate(ks):
        v=v*sg(k,p[:,i])
        if i<n-1: p[:,i+1]+=l*(p[:,i]-near(k,p[:,i]))
    return v.mean()
for n in(3,4,5): print('chain of %d, all X, share 0, .25, .4, .5, 2/3, .75, 1:'%n,*['%.3f'%chain('X'*n,l) for l in(0,.25,.4,.5,2/3+1e-9,.75+1e-9,1)],'needed (n-2)/(n-1)=%.3f'%((n-2)/(n-1)))
def S(l):
    def C(a,b):
        f=rng.random(M)*2*pi; d=f-a-np.round((f-a)/pi)*pi; return (np.sign(np.cos(f-a))*np.sign(np.cos(-f+l*d-b))).mean()
    return C(0,-pi/4)+C(0,pi/4)+C(pi/2,-pi/4)-C(pi/2,pi/4)
print('pair, freely turned, share 0, .25, .5, 1: S =',*['%.2f'%S(l) for l in(0,.25,.5,1)],' formula 2/(1-share), at most 4')
# 3 two separate stiff joints instead of one total
b=rng.random(M)*2*pi; print('two separate joints (each pair keeps its own total): XXX after second contact %.3f'%(sg('X',-b)*sg('X',b)*sg('X',-b)).mean())
# 4 remainder kept in the device, brought to the partner before / after the partner is asked
p=rng.random((M,3))*2*pi; p[:,2]=-p[:,0]-p[:,1]; d=p[:,0]-near('X',p[:,0]); q=p[:,1]+d; d2=q-near('X',q)
print('device carries the remainder: in time %.3f, too late %.3f, known to a reader of the device: Y1 guessed at'%((sg('X',p[:,0])*sg('X',q)*sg('X',p[:,2]+d2)).mean(),(sg('X',p[:,0])*sg('X',p[:,1])*sg('X',p[:,2])).mean()),'%.3f'%(sg('Y',near('X',p[:,0])+d)==sg('Y',p[:,0])).mean())
u=rng.random(M)*2*pi; w=p[:,1]+(u+d)-rng.random(M)*2*pi; print('device with unknown start, unloaded without reference: %.3f'%(sg('X',p[:,0])*sg('X',w)*sg('X',p[:,2])).mean())
# 5 the whole list of plans with full hand-over
nm='XYZ'
def plans(Q,N,L,first,dirs,M=100):
    bad=[]; tot=0
    for plan in itertools.product(range(len(Q)),repeat=L-1):
        plan=(first,)+plan; w=W(M,dirs,1); code=np.zeros(M,int); tot+=1
        for j in plan: code=2*code+(w.ask(Q[j])>0)
        p=table(dirs,[Q[j] for j in plan],2); f=np.bincount(code,minlength=2**L)
        if f[p<1e-9].sum(): bad.append(' '.join(N[j] for j in plan))
    return tot,bad
s1=[((i,AX[k]),) for i in(0,1) for k in range(3)]; n1=[nm[k]+str(i+1) for i in(0,1) for k in range(3)]
F=s1+[((0,AX[a]),(1,AX[a])) for a in range(3)]; G=s1+[((0,AX[a]),(1,AX[b])) for a in range(3) for b in range(3)]
t,bad=plans(F,n1+['XX','YY','ZZ'],4,8,[AX[0]]*2); print('hand-over, one frame, 4 contacts:',len(bad),'of',t,'fail:',bad)
t,bad=plans(G,n1+[a+b for a in nm for b in nm],3,14,[AX[0]]*2); print('hand-over, turned comparisons, 3 contacts:',len(bad),'of',t,'fail:',bad)

# 6 contact time: u = z/sqrt(1-z^2) grows by e^T, the leaning is 1/u; T=11, first leaning .01
for reps,T2 in((1,11),(2,11),(2,22),(2,28)):
    u=.01*abs(rng.normal(size=M))*np.exp(11*reps); x=abs(np.cos(rng.random(M)*2*pi))/u*np.exp(T2); print('ZZ %d times (T=11), then X for T=%d: |x|>0.9 in %.3f of runs'%(reps,T2,(x/np.sqrt(1+x*x)>.9).mean()))
