import sys,re,collections
C=collections.Counter();ex={}
for f in sys.argv[1:]:
  for l in open(f):
    P=l.split()[0];ic=re.search(r'in (\d),(\d)',l);cx,cy=map(int,ic.groups())
    d=l.split(' : ')[1].split()
    S=collections.defaultdict(lambda:[0,0])
    for e in d:
      m=re.match(r'([ud])(-?\d+),(-?\d+)@(\d+)([+-])',e);S[(m[1],int(m[2])-cx,int(m[3])-cy)][m[5]=='-']+=1
    k=(P,tuple(sorted((a,tuple(b)) for a,b in S.items())))
    C[k]+=1
    if k not in ex or len(l)<len(ex[k]):ex[k]=l
print(len(C))
for k,n in sorted(C.items(),key=lambda a:len(ex[a[0]]))[:40]:print(n,k,'|',ex[k][:260].strip())
