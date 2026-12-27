# exact, Gaussian integers as sympy-free Fractions pairs -> python ints with complex: all entries small, use Fraction-valued 2-tuples via integer scaling
import numpy as np
c=lambda *r:np.array(r,dtype=complex)        # entries are small Gaussian integers, floats exact
Y=c([0,-1j],[1j,0]); YY=np.kron(Y,Y); I4=np.eye(4); k0=np.array([1,0,0,0],complex)
g=lambda s:I4-1j*s*YY                        # sqrt2 * contact at quarter turn, label s=z1z2
# contact on |00>, cells swapped out into 3,4 (fresh 00 put in), 34 read by the projector chi_+ = g(+)|00>
v={s:g(s)@k0 for s in(1,-1)}; chi=v[1]
w={s:abs(np.vdot(chi,v[s]))**2/4 for s in v}; print('P(chi_+ | label)',w,' so label after the result is certain, P(result)=',sum(w.values())/2)
# second contact on fresh |00> with label certain / unknown, read chi_+
print('second contact, chi_+ : label certain',w[1],' genuine fresh product',(w[1]+w[-1])/2)
# quaternionic law e^{j pi/2}: visible map A -> conj(A). Choi matrix = exchange, has eigenvalue -1
C=np.zeros((16,16))
for a in range(4):
    for b in range(4):
        E=np.zeros((4,4));E[a,b]=1; C+=np.kron(E,E.T)      # conj on Hermitian = transpose
x=np.zeros(16);x[1]=1;x[4]=-1; print('Choi of transpose, <x|C|x>/<x|x> =',x@C@x/2)
# covert laws in the quaternionic pair: units e^{i a} commute with complex matrices, not with j A
q={'i':np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]]),'j':np.array([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]])}
print('i commutes with j:',(q['i']@q['j']==q['j']@q['i']).all())
