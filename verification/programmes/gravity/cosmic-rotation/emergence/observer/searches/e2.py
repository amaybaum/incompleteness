"""pulse (class b, sign +) x cluster of oscillators in one sector; string over 0,+,- . s at w means s*cos(pi(t-w)/2)."""
from base import *
from itertools import product
import sys,collections,pickle
L=int(sys.argv[1]); H=110; z=np.arange(-H,H+1)
r=np.array([1,0,-1,0])
words=np.array([w for w in product((0,1,-1),repeat=L) if w[0]!=0 and w[-1]!=0 and all(w[i]*w[i+2]!=-1 for i in range(L-2))],dtype=np.int8)
def sea(words,t):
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
# is pulse start clean: pulses start at w~-30, at t0=-90
res={}
for lag in (0,2):
    a=sea(words,-91).astype(np.int16)+pulse(z,-91,lag); b=sea(words,-90)+pulse(z,-90,lag)
    t=-90
    dead=np.zeros(len(words),bool)
    a,b=run(a,b,270-90+0); t+=180
    for k,w in enumerate(words):
        if b[k,:3].any() or b[k,-3:].any(): d='edge'
        else: d=decode(a[k],b[k],t)
        res[(tuple(int(x) for x in w),lag)]=d
pickle.dump(res,open(f'vscan{L}.pkl','wb'))
cnt=collections.Counter()
for (w,lag),d in res.items():
    if d is None: cnt['mess']+=1;continue
    if d=='edge': cnt['edge']+=1;continue
    ps,cl=d
    key=(tuple(sorted((p[0],p[1]-(lag if p[0]=='R' else lag),p[2]) for p in ps)),len(cl)-sum(x!=0 for x in w))
    cnt[key]+=1
for k,v in cnt.most_common(25): print(v,k)
if L<=4:
  for (w,lag),d in res.items(): print(w,lag,d)
