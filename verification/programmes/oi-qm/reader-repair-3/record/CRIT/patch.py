import sys
src=open('CRIT/more2.py').read().split("lu=lm=0")[0]
sys.argv=['x','out/long_V3x2o0_p4e2_c16D4n_col10_1_m6.json']; exec(src)
zs_=sorted(z for _,_,z in st); print(zs_)
for c in(0,1):
  for t0 in range(4):
    a=A[c][t0].copy()
    for z in zs_[3:8]: a[2,1,z-Z0]=A[1-c][t0][2,1,z-Z0]
    tr=run(a,t0,T-t0)
    print(c,t0,'wrong middle cells of whole store at round ends',[int(((tr[t-t0]!=A[c][t])&mm).sum()) for t in range(4,T+1,4)])
