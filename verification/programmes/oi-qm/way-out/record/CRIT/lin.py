import numpy as np, math
rg=np.random.default_rng(1)
for N in (10,16,24):
    n=N-1; ok=0; used=[]
    for rep in range(5):
        A=rg.integers(0,2,(3*n,n))        # a_1..a_T known in advance (part of the law)
        # find a subset S of t>=2 with sum a_t = a_1 (Gaussian elimination over GF(2))
        rows=[(int(''.join(map(str,a)),2),1<<t) for t,a in enumerate(A)]; basis={}
        tgt=rows[0][0]; found=None
        for v,c in rows[1:]:
            while v:
                h=v.bit_length()
                if h in basis: bv,bc=basis[h]; v^=bv; c^=bc
                else: basis[h]=(v,c); break
            x,cc=tgt,0
            while x and x.bit_length() in basis: bv,bc=basis[x.bit_length()]; x^=bv; cc^=bc
            if x==0: found=cc; break
        T=max(t for t in range(3*n) if found>>t&1); used.append(T+1)
        U=rg.integers(0,2,(2000,n)); P=rg.integers(0,2,2000); acc=(P+U@A[0])%2     # first reading y1 = p + <a1,u>
        for t in range(1,T+1):
            if found>>t&1: acc=(acc+U@A[t])%2                                       # later readings, one bit kept
        ok+=int((acc==P).sum())
    print('CONTROL linear key store N',N,': one bit of memory gives p after',used,'readings; right',ok,'of 10000')
def need(R,T,b=1,q=2,eps=.01,eta=.01):
    for N in range(R,2000):
        A=q**(R+b); d=math.sqrt(2*q**(b-N)*(A*T*math.log(A)+R*math.log(q)+math.log(T/eta)))
        if T*(q**((R+2*b-N)/2)+d)/2<=eps: return N
for R in (20,40,80):print('theorem D, q=2, b=1, error .01: outside',R,'digits; hidden digits enough for 1e3, 1e6, 1e9 steps:',[need(R,T) for T in (1e3,1e6,1e9)])
