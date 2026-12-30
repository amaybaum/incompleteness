# exact whole-number check: the mean of a product of notes as an operator on three halves, for ALL starts
import numpy as np, itertools as I
X=np.array([[1,0],[0,-1]]);P=np.array([[0,1],[1,0]]);E=np.eye(2,dtype=int)
def op(w):
    m=np.ones((1,1),int)
    for c in w: m=np.kron(m,{'X':X,'P':P,'.':E}[c])
    return m
pre=['.XX','X.P','..X','PP.']
def product(last,sub):
    G=np.zeros((8,8),int)
    for z in I.product((1,-1),repeat=5):
        K=np.eye(8,dtype=int)
        for w,s in zip(pre+[last],z): K=(np.eye(8,dtype=int)+s*op(w)) @ K      # 2 x projector
        G+=int(np.prod([z[i-1] for i in sub]))*(K.T @ K)
    return G      # = 4^5 x operator
for last,sub,want,s in (('.P.',(3,4,5),'P.X',1),('.P.',(2,5),'XPP',1),('XX.',(1,5),'X.X',1),('XX.',(1,2,3,4,5),'PPP',-1)):
    print('last',last,'notes',sub,'equals',s,want,(product(last,sub)==s*4**5*op(want)).all())
for last in('.P.','XX.'): print('n2n3n4 after',last,'is zero on average:',(product(last,(2,3,4))==0).all())
