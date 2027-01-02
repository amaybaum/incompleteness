import numpy as np
from gate import run
rng=np.random.default_rng(2)
def rate(rule,q,A,warm,B,n=3):
    ok=tot=0
    for _ in range(n):
        ab,out,_=run(rule,q,A,warm,B,rng); g=(out[:,0]<.025).astype(int); ok+=(g==ab.prod(1)).sum(); tot+=len(g)
    return ok/tot
print('A) error-free rate, background noise +-1, 20 ticks of warming, no wave / wave of amplitude q/40')
for rule in ('sum','link'):
    for q in (5,8,12,16,24,32,48,64,128,256,1024,4096):
        qq=q|1 if rule=='link' else q
        print(rule,qq,round(rate(rule,qq,1,20,0),3),round(rate(rule,qq,1,20,max(1,qq/40)),3))
print('B) noise amplitude A as share of q, q=4096')
for f in (.005,.01,.02,.03,.05,.08,.12): print(f,round(rate('sum',4096,int(f*4096),0,0),3),round(rate('link',4095,int(f*4096),0,0),3))
