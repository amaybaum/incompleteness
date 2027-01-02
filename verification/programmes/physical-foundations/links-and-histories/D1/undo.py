# Does "17/8 and contact-contact returns every start" replace P5?  World "turned device": real quantum contacts; each body i keeps,
# for each partner j, two notes: L (met j, not yet undone) and M (j was turned while L = 1). Contact i-j: a half turn of i about the axis if M = 1; L flips.
# Turning j flips M of every i with L = 1. A turn of i, or i serving as device, wipes i's notes. Fresh bodies: notes 0.
import numpy as np
c,d=np.sqrt(3)/2,.5; n=3; rng=np.random.default_rng(1)
bit=[(np.arange(8)>>(2-k))&1 for k in range(3)]
def run(w,s,note=True):
    psi=np.kron(np.kron(s[0],s[1]),s[2]).astype(float); L=np.zeros((3,3),int); M=np.zeros((3,3),int)
    for a in w:
        if a[0]=='t':
            i=a[1]; psi=np.moveaxis(np.tensordot([[c,-d],[d,c]],psi.reshape(2,2,2),(1,i)),0,i).ravel()
            L[i]=0;M[i]=0; M[:,i]^=L[:,i]
        else:
            i,j=a[1:]; psi=psi[np.arange(8)^(bit[i]<<(2-j))]
            if note and M[i,j]: psi=psi*(1-2*bit[i])
            L[j]=0;M[j]=0; L[i,j]^=1
    return psi
S=lambda:[(lambda t:np.array([np.cos(t),np.sin(t)]))(rng.uniform(0,np.pi)) for _ in range(3)]
def act():
    if rng.random()<.45: return('t',int(rng.integers(3)))
    i,j=rng.permutation(3)[:2]; return('c',int(i),int(j))
same=lambda u,v:min(abs(u-v).max(),abs(u+v).max())       # equal up to a sign: all chances equal
e=dict(yes=0,no=0,undo=0); differs=0; N=4000
for _ in range(N):
    w=[act() for _ in range(rng.integers(0,8))]; i,j=map(int,rng.permutation(3)[:2]); C=('c',i,j); s=S()
    e['undo']=max(e['undo'],same(run([C,C]+w,s),run(w,s)))
    s[i]=np.array([1.,0]); e['yes']=max(e['yes'],same(run([C]+w,s),run(w,s)))
    s[i]=np.array([0.,1]); s2=list(s); s2[j]=s[j][::-1]; e['no']=max(e['no'],same(run([C]+w,s),run(w,s2)))
    s=S(); differs+=same(run(w,s),run(w,s,False))>1e-9
print("random plans",N,"largest difference, in every later plan:",{k:float('%.1e'%v) for k,v in e.items()},"| plans where the world isn't quantum:",differs)
# uncopied test: frame turned so that the contact axis is 0; A start -60 degrees; B blank; helper D start -60, asked -60
q=lambda deg:np.array([np.cos(np.radians(deg)/2),np.sin(np.radians(deg)/2)])
def E(w,s,asks):
    p=run(w,s); t=0
    for m in range(8):
        v=np.ones(1); sg=1
        for k in range(3):
            b=(m>>k)&1; v=np.kron(v,q(asks[k]+180*b) if asks[k] is not None else np.eye(2)[b]); sg*=(-1)**b if asks[k] is not None else 1
        t+=sg*(v @ p)**2
    return t
st=[q(-60),q(0),q(-60)]; AB=('c',0,1); DB=('c',2,1)
print("S = %.6f"%(E([AB],st,[-60,0,None])+E([AB],st,[60,0,None])+E([AB,DB],st,[-60,None,-60])-E([AB,DB],st,[60,None,-60])))
s=[q(90),q(0),q(0)]
for w,t in(([AB,AB],"contact, contact"),([AB]+[('t',1)]*6+[AB],"contact, device turned six times (once round), contact"),([AB,('t',1),AB],"contact, device turned 60, contact")):
    print(t,": chance that the body, crosswise at the start, says yes along its start: world %.4f quantum %.4f"%tuple((1+E2)/2 for E2 in [sum((1 if b==0 else -1)*((np.kron(q(90+180*b),np.eye(4)).reshape(2,4,4).transpose(1,0,2).reshape(4,8) if False else np.kron(q(90+180*b)[None,:],np.eye(4))) @ run(w,s,nt)) @ ((np.kron(q(90+180*b)[None,:],np.eye(4))) @ run(w,s,nt)) for b in(0,1)) for nt in(True,False)]))
