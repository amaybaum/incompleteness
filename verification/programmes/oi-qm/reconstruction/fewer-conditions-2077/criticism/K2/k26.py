from sympy import *
a=symbols('a1:4');b=symbols('b1:4');s=[Matrix([[0,1],[1,0]]),Matrix([[0,-I],[I,0]]),diag(1,-1)];o=eye(2)
K=lambda x,y:kronecker_product(x,y)
def red(H,ay,by):
    A=(o+sum((a[i]*s[i] for i in range(3)),zeros(2)))/2;B=(o+sum((b[i]*s[i] for i in range(3)),zeros(2)))/2
    r=K(A,B).subs({a[1]:ay,b[1]:by});d=-I*(H*r-r*H)/2
    return [[simplify((d*K(x,o)).trace()) for x in s],[simplify((d*K(o,x)).trace()) for x in s]]
print('rebits YxX  :',red(K(s[1],s[0]),0,0))
print('qubits ZxZ  :',red(K(s[2],s[2]),a[1],b[1]))
