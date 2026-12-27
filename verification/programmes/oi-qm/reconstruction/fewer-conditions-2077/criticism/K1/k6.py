import numpy as np
rng=np.random.default_rng(3)
# separable world meeting Rec, any d: cell x=(f,xp), partner y uses y_r,y_w. After g: partner reading q=+-1 with weight p_q, cell vector (subnormalised) v_q
def ball(d,s=1):
    v=rng.normal(size=d);v/=np.linalg.norm(v);return v*(1 if s else rng.random()**(1/d))
worst=9
for d in (2,3,5,9):
  for _ in range(4000):
    x,y=ball(d),ball(d); f,xp=x[0],x[1:]; yr,yw=y[0],y[1]
    for q in (1,-1):
        p=(1+q*f*yr)/2; v=np.r_[(f+q*yr)/2, yw*xp/2]
        worst=min(worst,p-np.linalg.norm(v))
print("weight minus length of conditional cell vector, minimum:",worst)
# limits: y=w -> cell unchanged; y=r -> v_q=(1+qf)/2*(q,0): record
# algebra: p^2-|v|^2 = (1-f^2-yr^2+f^2yr^2 - yw^2(1-f^2))/4 = (1-f^2)(1-yr^2-yw^2)/4 >=0
# real pair: CNOT conjugates of turns
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);J=np.array([[0,-1],[1,0]]);I=np.eye(2,dtype=int)
C=np.kron((I+Z)//2,I)+np.kron((I-Z)//2,X)
g=[np.kron(J,I),np.kron(I,J)]; g+= [C@a@C.T for a in g]
print("CNOT: J1 ->",(g[2]==np.kron(J,X)).all()," 1J ->",(g[3]==np.kron(Z,J)).all())
B=list(g)
while True:
    r=np.linalg.matrix_rank(np.array([b.ravel() for b in B]))
    N=[a@b-b@a for a in B for b in B]; M=[]
    cur=[b.ravel() for b in B]
    for c in N:
        if np.linalg.matrix_rank(np.array(cur+[c.ravel()]))>len(cur) and np.linalg.matrix_rank(np.array(cur))==len(cur): cur.append(c.ravel());B.append(c)
    if len(B)==r: break
print("directions generated:",len(B),"of 6")
