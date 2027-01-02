# (1) states and effects made from the list fill the circle; (2) three counts: a phase in the contact; (3) theorem C tested on longer plans
import numpy as np, itertools as it, math
s3=math.sqrt(3)
# transfer body -> device (fresh blank device, body then says yes along angle a): cross count factor m
def tr(w,a,m=1): z,x=w; c,s=math.cos(a),math.sin(a); return ((z+c)/(1+c*z), m*s*x/(1+c*z))
def turn(w,k): t=math.pi/3*k; return (w[0]*math.cos(t)-w[1]*math.sin(t), w[0]*math.sin(t)+w[1]*math.cos(t))
pts={(round(math.cos(math.pi/3*k),9),round(math.sin(math.pi/3*k),9)) for k in range(6)}; 
for step in range(5):
    new=set(pts)
    for w in pts:
        for k in range(6):
            for a in (math.pi/3,2*math.pi/3): new.add(tuple(round(t,9) for t in tr(turn(w,k),a)))
    pts=new; an=np.sort([math.atan2(x,z) for z,x in pts]); gap=np.max(np.diff(np.append(an,an[0]+2*math.pi)))
    print("steps",step+1,"states",len(pts),"all on the circle",max(abs(z*z+x*x-1) for z,x in pts)<1e-6,"largest gap %.2f degrees"%math.degrees(gap))
# three counts: U = |0><0|x1 + e^{i f}|1><1|xX
X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);I=np.eye(2)
def ket(d): t=math.radians(d)/2; return np.array([math.cos(t),math.sin(t)],complex)
A=lambda d: math.cos(math.radians(d))*Z+math.sin(math.radians(d))*X
def S(f):
    U=np.kron(np.diag([1,0]),I)+np.exp(1j*f)*np.kron(np.diag([0,1]),X)
    psi=U @ np.kron(ket(-60),ket(0))           # frame: contact axis = 0, so "0 degrees" is -60 and "120" is +60
    def E(a,dev): return (psi.conj() @ np.kron(A(a),dev) @ psi).real
    # device as a device: second body ket(-60) is control, device target
    V=U; b=ket(-60); H=np.zeros((2,2),complex)
    for i in range(2):
        for j in range(2):
            vi=V @ np.kron(b,np.eye(2)[i]); vj=V @ np.kron(b,np.eye(2)[j]); H[i,j]=vi.conj() @ np.kron(A(-60),I) @ vj
    return E(-60,Z)+E(60,Z)+E(-60,H)-E(60,H)
for f in (0,30,60,90,180): r=math.radians(f); print("phase",f,"S = %.6f"%S(r)," 1+9cos^2/8 = %.6f"%(1+9/8*math.cos(r)**2))
