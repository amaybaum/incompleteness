import subprocess,sys
from full import *
def lists(b,a2,b2): return [310+204*(1-b[0])]+D0+[X[0]+204*(1-b[1])]+X[1:]+[a2+204*(1-b[2])],[310]+C0+[b2]
def run3(w1,w2,a2,b2,mirror=1,H=t2+T,Z0=5400):
    arg=[Z0,H,mirror,Z,PS]
    for w in(w1,w2):
        r,l=lists(w,a2,b2); arg+=[len(r)]+r+[len(l)]+l
    S=[660,t1,t1+660,t2,t2+660,t2+T]; arg+=[len(S)]+S
    o=subprocess.run(['./raw3d']+[str(x) for x in arg],capture_output=True,text=True).stdout.strip().split('\n')
    res=[]
    for l in o:
        w=l.split(); raw=list(map(int,w[3:19])); res.append((int(w[1]),raw,int(w[20])))
    return res
if __name__=="__main__":
    import time
    a2,b2,_=setup();a2=a2[1];b2=b2[1]
    W=list(product((1,0),repeat=3))
    for i in range(0,8,2):
        t=time.time(); r=run3(W[i],W[i+1],a2,b2)
        # column (0,0): stripe 0 sign +; column (0,2): stripe 2 sign +
        print(W[i],W[i+1],'raw at 72:',[(x[1][0],x[1][2]) for x in r if x[0] in(660,t1+660,t2+660)],'restored',[x[2] for x in r if x[0] in(t1,t2,t2+T)],round(time.time()-t,1))
