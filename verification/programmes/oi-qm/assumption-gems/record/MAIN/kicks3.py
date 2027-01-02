# all changes with the four means adding up to 0, also unsymmetric ones: random search with local improvement
import sys,numpy as np
sys.argv=[sys.argv[0],'4','9',sys.argv[1]]
exec(open('MAIN/kicks2.py').read().split("res=[]")[0])
rng=np.random.default_rng(int(sys.argv[3])); best=(0,None)
def rnd():
    while True:
        k=rng.uniform(-1,1,3); l=-k.sum()
        if abs(l)<=1: return np.array([[k[0],k[1]],[k[2],l]])
import time; t=time.process_time()
top=[]
while time.process_time()-t<22:
    K=rnd(); v,_=solve(K)
    if v: top.append((v,K))
top.sort(key=lambda r:-r[0]); bv,bK=top[0]; h=.15
while time.process_time()-t<50:
    q=rng.normal(0,h,3); K=bK.copy(); K[0,0]+=q[0];K[0,1]+=q[1];K[1,0]+=q[2];K[1,1]=-(K[0,0]+K[0,1]+K[1,0])
    if abs(K).max()>1: continue
    v,_=solve(K)
    if v and v>bv: bv,bK=v,K
    else: h=max(.01,h*.995)
print("tried",len(top),"above 2:",sum(v>2.0001 for v,_ in top),"best",round(bv,4),bK.round(3).tolist())
