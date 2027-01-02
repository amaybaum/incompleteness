def step(a,d):
    o={}
    for n,L in a.items():
        S=sum(L);nz=[i for i in range(2*d) if L[i]]
        if S%d==0: out=[S//d-L[i^1] for i in range(2*d)]
        elif len(nz)==1 and abs(L[nz[0]])==1: out=[L[i^1] for i in range(2*d)]
        else: out=L
        for i in range(2*d):
            if out[i]:
                q=list(n);q[i//2]+=1-2*(i&1);o.setdefault(tuple(q),[0]*(2*d))[i]=out[i]
    return o
if __name__=="__main__":
  for d in range(2,8):
      a={(0,)*d:[d]+[1]*(2*d-1)};b=a;w=0
      for t in range(3): b=step(b,d);w=max(w,len(b))
      print("d",d,"mover repeats after 3 ticks one cell on:",b=={(1,)+(0,)*(d-1):[d]+[1]*(2*d-1)},"E",d*d+2*d-1,"mass",3*d-1,"most cells",w)
