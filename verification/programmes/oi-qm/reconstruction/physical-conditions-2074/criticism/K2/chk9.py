import numpy as np
exec(open('/tmp/claude-0/s/656197318611/scratchpad/ob/QF/K2/chk8.py').read().split('best=0')[0].split('# ---- spare cell')[1].join(['import numpy as np\nI=np.eye(2);X=np.array([[0,1],[1,0.]]);Z=np.diag([1.,-1]);Y=np.array([[0,-1j],[1j,0]]);cs={"1":I+0j,"x":X+0j,"z":Z+0j,"y":Y}\n#','']))
for r in(1,-1):
    f=np.kron(np.kron(I,(I+r*Z)/2),I)@psi;n=np.vdot(f,f).real
    M=np.array([[np.vdot(f,K(a,'1',b)@f).real/n for b in'xz'] for a in'xz']);print(r,n.round(6),M.round(6).tolist(),2*np.hypot(*np.linalg.svd(M)[1]))
