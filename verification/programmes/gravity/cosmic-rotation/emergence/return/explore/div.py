import subprocess,numpy as np,sys
def tab(q,d):
    o=subprocess.run(['./exact1',str(q),str(d),'p'],capture_output=True,text=True).stdout.split('\n')
    return o[0],np.array([[float(x) for x in l.split()] for l in o[1:q+1]]).reshape(q,q,q)
for d in(1,2,3):
  for q in range(2,9 if d<3 else 6):
    s,J=tab(q,d)
    P1=J.sum(1); P2=J.sum(0)  # rows start, columns end
    print(s)
    # check time reversal: P1 symmetric
    L=np.linalg.solve(P1,P2)
    print('   sym',abs(P1-P1.T).max(),'cond %.3g'%np.linalg.cond(P1),'min entry of divisor %.5f'%L.min(), 'mass negative %.4f'%(-L[L<0].sum()))
