import sys,re,collections
C=collections.Counter();ex={}
for f in sys.argv[1:]:
  for l in open(f):
    P=l.split()[0];s=l[l.index('seed'):l.index(' up')];u=l[l.index(' up')+3:l.index(' dn')].split();d=l[l.index(' dn')+3:].split()
    def canon(u,d):
      best=None
      for m in (0,1):
        for g in range(8):
          def tr(e):
            a,n=e.split('*');x,y=map(int,a.split(','))
            if g&1:x=-x
            if g&2:y=-y
            if g&4:x,y=y,x
            return x,y,int(n)
          U=[tr(e) for e in u];D=[tr(e) for e in d]
          if m:U,D=D,U
          mx=min(x for x,y,n in U+D) if U+D else 0;my=min(y for x,y,n in U+D) if U+D else 0
          k=(tuple(sorted((x-mx,y-my,n) for x,y,n in U)),tuple(sorted((x-mx,y-my,n) for x,y,n in D)))
          if best is None or k<best:best=k
      return best
    k=(P,)+canon(u,d);C[k]+=1;ex.setdefault(k,s)
for k,n in sorted(C.items(),key=lambda a:(len(a[0][1])+len(a[0][2]),a[0][0]))[:70]:print(n,k,ex[k])
print(len(C))
