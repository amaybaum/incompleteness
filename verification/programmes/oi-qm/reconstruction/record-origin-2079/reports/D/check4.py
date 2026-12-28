# (1) CX turned to a second question: does A's contact keep the pair states of the question X? exact integers
from itertools import product
def g(T): # T dict (i,j), i,j in '1XYZ'
    t=lambda i,j:T.get((i,j),0); O={('1','1'):t('1','1'),('Z','Z'):t('1','1'),('Z','1'):t('Z','1'),('1','Z'):t('Z','1')}
    O['X','X']=t('X','X')-t('Y','Z');O['X','Y']=t('X','Y');O['Y','X']=t('Y','X')+t('X','Z');O['Y','Y']=t('Y','Y');return O
T={('1','1'):1,('X','X'):1,('Y','Z'):-1}   # question X on both sides agrees; k = -1 on YZ: same family as A, turned
O=g(T); print("XX after:",O['X','X']," chance of X:yes, X:no = (1-XX)/4 =",(1-O['X','X']),"/4")
# (2) world H: linear contact on (rho,h): rank 16 of 17; pure states stay pure, h->0
import sympy as sp
C=sp.Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
M=sp.zeros(17,17); M[:16,:16]=sp.kronecker_product(C,C); print("rank of contact in H:",M.rank(),"of 17")
