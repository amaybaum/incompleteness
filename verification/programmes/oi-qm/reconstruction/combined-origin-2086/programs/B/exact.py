# exact checks in the Clifford model with four numbers (gradual contact) and three numbers; rebits; entries in Q(i) or Q(i,sqrt2)
import sympy as sp
from sympy.physics.quantum import TensorProduct as K
i=sp.I;I=sp.eye(2);X=sp.Matrix([[0,1],[1,0]]);Y=sp.Matrix([[0,-i],[i,0]]);Z=sp.diag(1,-1);O=sp.eye(4)
S=[K(X,Z),K(Y,Z),K(Z,Z),K(I,X)];G=K(I,Y)
cell=lambda v:(O+sum((c*s for c,s in zip(v,S)),sp.zeros(4)))/4
B=[O]+S
vis=lambda z:sp.Matrix(5,5,lambda p,q:sp.simplify((z*K(B[p],B[q])).trace()))
e=lambda k:[1 if j==k else 0 for j in range(4)]
A=S[0];Pp=(O+A)/2;Pm=(O-A)/2
# half-way gradual contact, t=pi/2
c=1/sp.sqrt(2);R=(c*O+0*O);
ch,sh=sp.sqrt(2+sp.sqrt(2))/2,None
def L(co,si): return (co*O+si*S[0]*S[1])*(co*O+si*S[2]*S[3])
# e^{(t/2)S0S1} with t=pi/2 : co=cos(pi/4)=si
Lh=L(c,c);U=K(Pp,O)+K(Pm,Lh)
z=(U*K(cell(e(1)),cell(e(0)))*U.H).applyfunc(sp.simplify)
V=vis(z);T=V[1:,1:];print('half-way table',V.tolist());print('singular values',(T.T*T).eigenvals())
# full turn = record, hides
F=L(0,1);U=K(Pp,O)+K(Pm,F);z=U*K(cell(e(1)),cell(e(0)))*U.H
print('full record table nonzero:',{k:v for k,v in vis(z).todok().items()})
print('is a mixture a.r/a\'.r\' as a state:',sp.simplify(z-(K(cell(e(0)),cell(e(0)))+K(cell([-1,0,0,0]),cell([-1,0,0,0])))/2)==sp.zeros(16))
# commutator of two gradual contacts for S0,S1 links the sharp state S2=+1
J=S[0]*S[1]+S[2]*S[3]
Xa=K((O-S[0])/2,J)/2;Xb=K((O-S[1])/2,J)/2
C=Xa*Xb-Xb*Xa; W=sp.simplify(C-K((S[0]*S[1]),J*J)/8)
print('commutator = S0S1 x J^2/8 :',W==sp.zeros(16),' J^2 prop to 1+-G5-type:',sp.simplify(J*J+2*O-2*S[0]*S[1]*S[2]*S[3])==sp.zeros(4))
M=K(S[0]*S[1],J*J) # M/2: (S0S1)^2=-1, J^2=-4 proj
Q=-J*J/4; print('proj',Q*Q==Q)
H=S[0]*S[1]; U=K(O,O-Q)+K(H,Q)   # exp((pi/2) H x Q)
z=(U*K(cell(e(2)),cell(e(0)))*U.H).applyfunc(sp.simplify)
V=vis(z);print('R2 test: cell 1 marginal',V[:,0].T.tolist(),' recorder',V[0,:].tolist())
red=(V[0,:]); prod=K(cell(e(2)),cell(list(V[0,1:])))
print('equals product of its parts:',sp.simplify(z-prod)==sp.zeros(16))
# rebits: gradual controlled i sigma_y is a perfect record with strong link
iY=sp.Matrix([[0,1],[-1,0]]);U=K((I+Z)/2,I)+K((I-Z)/2,iY);pl=(I+X)/2;z=U*K(pl,(I+Z)/2)*U.H
b=[X,Z];print('rebit table',[[ (z*K(p,q)).trace() for q in b] for p in b],'recorder reversed by iY:',iY*Z*iY.T==-Z,iY*X*iY.T==-X)
