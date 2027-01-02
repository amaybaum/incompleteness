import sys
def load(f):
    L=open(f).read().split('\n');h=list(map(int,L[0].split()));s=[{},{}]
    for l in L[1:]:
        if l: t,x,y,z,v=map(int,l.split());s[t][x,y,z]=v
    return h,s[0],s[1]
nb=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(a,b):
    c=set(a)
    for p in b:
        for e in nb:c.add((p[0]+e[0],p[1]+e[1],p[2]+e[2]))
    o={}
    for p in c:
        v=(sum(b.get((p[0]+e[0],p[1]+e[1],p[2]+e[2]),0) for e in nb)+1)//3-a.get(p,0)
        if v:o[p]=v
    return b,o
def canon(a,b):
    best=None
    for tr in (0,1):       # time reversal with x mirror, or none
      A,B=(b,a) if tr else (a,b); mx=-1 if tr else 1
      for fy in (1,-1):
        for fz in (1,-1):
          for sw in (0,1):
            for s in (1,-1):
              A2=[];B2=[]
              for U,O in((A,A2),(B,B2)):
                for (x,y,z),v in U.items():
                  y2,z2=fy*y,fz*z
                  if sw:y2,z2=z2,y2
                  O.append((mx*x,y2,z2,s*v))
              m=[min(p[i] for p in A2+B2) for i in range(3)]
              k=(tuple(sorted((p[0]-m[0],p[1]-m[1],p[2]-m[2],p[3]) for p in A2)),tuple(sorted((p[0]-m[0],p[1]-m[1],p[2]-m[2],p[3]) for p in B2)))
              if best is None or k<best:best=k
    return best
if __name__=='__main__':
    fams={}
    for f in sys.argv[1:]:
        h,a,b=load(f);k=[]
        for t in range(h[0]):k.append(canon(a,b));a,b=step(a,b)
        key=min(k)
        fams.setdefault(key,[]).append(f)
    print('distinct movers (up to phase, symmetry, sign, time reversal):',len(fams))
    for k,v in fams.items():
        print(v);h,a,b=load(v[0])
        for t in range(h[0]+1):
            xs=[p[0] for p in a];
            print('t',t,' | '.join(' / '.join(''.join('%3s'%(a.get((x,y,z),'.')) for z in range(3)) for y in range(3)) for x in range(4)),' sum',sum(a.values()),'sum|u|',sum(map(abs,a.values())))
            a,b=step(a,b)
