# Own check of LIMIT card 2: cell with averages (x,p,y), all simple questions to two alike independent cells; and S of the link made with a blank cell.
import numpy as np, itertools
I=np.eye(2);X=np.array([[0,1],[1,0.]]);Z=np.diag([1.,-1]);Y=1j*(X @ Z)
h=(X+Z)/2**.5; ph=np.diag([1,1j]); k=np.kron
cn=np.zeros((4,4)); 
for i in range(4): cn[i^((i>>1)&1),i]=1
acts=[k(h,I),k(I,h),k(ph,I),k(I,ph),cn]
def cell(x,p,y): return (I+x*Z+p*X+y*Y)/2
v=np.zeros(4,complex); v[0]=1; st=[v]; seen={}
def key(P): return tuple(np.rint(P*8).ravel().view(float).astype(int))
def pr(v): return np.outer(v,v.conj())
seen[key(pr(v))]=0; i=0
while i<len(st):
    for U in acts:
        w=U @ st[i]; q=key(pr(w))
        if q not in seen: seen[q]=1; st.append(w)
    i+=1
P=[pr(w) for w in st]; print('simple questions to two cells (sharp answers):',len(P))
low=lambda R: min(np.trace(R @ Q).real for Q in P)
for r in (0.6,0.7,2**-.5,0.71,0.8,1): print('r',round(r,4),'two alike:',round(low(k(cell(r,r,0),cell(r,r,0))),4),'beside a blank:',round(low(k(cell(r,r,0),cell(1,0,0))),4))
rng=np.random.default_rng(3); bad=0; n=4000
for _ in range(n):
    a=rng.uniform(-1,1,3); bad+= (low(k(cell(*a),cell(*a)))>=-1e-9) != (a @ a<=1+1e-9)
print('random cells: "no negative chance" equals "x^2+p^2+y^2<=1" except in',bad,'of',n)
R=k(cell(1,1,0),cell(1,0,0)); U=cn @ k(h,I) @ cn; R=U @ R @ U.conj().T
c={(a,b):np.trace(R @ k(A,B)).real for a,A in (('x',Z),('p',X),('y',Y)) for b,B in (('x',Z),('p',X),('y',Y))}
print({q:round(v,3) for q,v in c.items()}); 
