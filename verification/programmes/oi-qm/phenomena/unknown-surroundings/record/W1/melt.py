import numpy as np,re,sys,math
R={}
for l in open(sys.argv[1]):
    if l[0]=='#': m=re.search(r'rho (\S+) L (\d+)',l); cur=[]; R.setdefault((float(m[1]),int(m[2])),[]).append(cur)
    else: t,w=l.split(); cur.append((int(t),float(w)))
def cross(c,y):
    for (a,p),(b,q) in zip(c,c[1:]):
        if p<y<=q: return math.exp(math.log(a)+(math.log(b)-math.log(a))*(y-p)/(q-p))
    return None
for name,lev in(('T2x',lambda c,r:8*r),('T5x',lambda c,r:5*c[0][1]),('T3%',lambda c,r:.03),('T10%',lambda c,r:.1)):
    print(name); pts={}
    for (r,L),cs in sorted(R.items(),reverse=True):
        v=[cross(c,lev(c,r)) for c in cs]; v=[x for x in v if x]
        if len(v)>=2: m,e=np.mean(v),np.std(v,ddof=1)/len(v)**.5; print("  rho %.5f L %d n=%d  T=%.1f +- %.1f   rho*T=%.3f rho^1.33 T=%.4f"%(r,L,len(v),m,e,r*m,r**(4/3)*m)); pts.setdefault(L,[]).append((r,m,e))
    for L,p in pts.items(): print("  L=%d local exponents: "%L+", ".join("%.2f+-%.2f"%(-math.log(b[1]/a[1])/math.log(b[0]/a[0]), math.hypot(a[2]/a[1],b[2]/b[1])/abs(math.log(b[0]/a[0]))) for a,b in zip(p,p[1:])))
