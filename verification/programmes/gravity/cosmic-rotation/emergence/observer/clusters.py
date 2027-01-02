"""resting oscillator clusters on a signal line and their collisions with a pulse"""
from base import *
from itertools import product
H=110; z=np.arange(-H,H+1)
r=np.array([1,0,-1,0])
def sea(words,t,L):
    a=np.zeros((len(words),len(z)),np.int16)
    for i in range(L): a[:,H+i]=words[:,i]*r[(t-i)%4]
    return a
def cluster_of(z,a,b,t):
    """if all isolated-type cells (|v|<=1, one of a,b) return dict w->s"""
    out={}
    for i in np.flatnonzero((a!=0)|(b!=0)):
        w=int(z[i]);
        if (t-w)%2==0:
            if a[i]!=0 or abs(b[i])>1: return None
            out[w]=int(b[i]*r[(t-w)%4])
        else:
            if b[i]!=0 or abs(a[i])>1: return None
            out[w]=int(a[i]*r[(t-1-w)%4])
    return out
def decode(a,b,t):
    a=a.copy();b=b.copy();ps=[]
    # peel right pulses then left pulses at extremes
    while True:
        nz=np.flatnonzero((abs(a)>1)|(abs(b)>1))
        if len(nz)==0: break
        done=False
        for i in (nz[-1],nz[0]):
          w=int(z[i])
          for dr in (1,-1):
            base=t-3*dr*w
            for c in range(base-10,base+11):
              for s in (1,-1):
                pa,pb=pulse(dr*z,t-1,c,s),pulse(dr*z,t,c,s)
                sup=(pa!=0)|(pb!=0)
                if sup.any() and np.array_equal(a[sup],pa[sup]) and np.array_equal(b[sup],pb[sup]):
                    a-=pa;b-=pb;ps.append(('R' if dr>0 else 'L',c,s));done=True;break
              if done:break
            if done:break
          if done:break
        if not done:return None
    cl=cluster_of(z,a,b,t)
    if cl is None:return None
    return ps,cl

def words_of(L):
    """resting clusters: neighbours at distance two must not add up (s_w s_{w+2} != -1)"""
    return np.array([w for w in product((0,1,-1),repeat=L) if w[0]!=0 and w[-1]!=0 and all(w[i]*w[i+2]!=-1 for i in range(L-2))],dtype=np.int8)
def scan(L):
    words=words_of(L); res=[]
    for lag in (0,2):
        a=sea(words,-91,L)+pulse(z,-91,lag); b=sea(words,-90,L)+pulse(z,-90,lag); a,b=run(a,b,180)
        for k,w in enumerate(words): res.append((tuple(map(int,w)),lag,decode(a[k],b[k],90)))
    return res
def summary(L):
    """(cases, cases with one outgoing pulse and unchanged cluster shape moved by 0 or -4, clusters reflecting exactly class of first cell)"""
    r=scan(L); clean=0; first=0
    for w,lag,d in r:
        if not d or len(d[0])!=1: continue
        ps,cl=d; lo=min(cl); sh=tuple(cl.get(lo+i,0) for i in range(max(cl)-lo+1))
        clean+= sh==w and lo in (0,-4)
        first+= (ps[0][0]=='L' and lo==0)==((lag==0)==(w[0]==1)) or ps[0][0]=='L'
    return len(r),clean,first
if __name__=="__main__":
    for L in range(1,9): print(L,summary(L))
