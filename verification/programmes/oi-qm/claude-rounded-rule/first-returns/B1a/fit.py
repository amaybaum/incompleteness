import sys,re,math
from collections import defaultdict
D=defaultdict(list);dd=defaultdict(lambda:defaultdict(list));H=defaultdict(list);EL=defaultdict(lambda:defaultdict(list));bad=0
L0=1;key=None
for f in sys.argv[1:]:
  for l in open(f):
    m=re.match(r'# rule(\d) q(\d+) box (\d+)x(\d+)x(\d+) B(\S+) w(\d)',l)
    if m: key=(m[1],m[2],m[3]+'x'+m[5],m[6],m[7]+('d' if 'def1' in l else ''))
    m=re.match(r'n=(\S+) .*heat/tick=(\S+) Elow/L0=(\S+) k0share=(\S+).*d:(.*)\|a\|',l)
    if m:
      n=float(m[1]);r=round(math.log2(max(n,.5)));
      if abs(n-2**r)<.1:
        dd[key][2**r]+= [float(x)**2 for x in m[5].split()]; EL[key][2**r].append(float(m[3])-1);H[key].append((2**r,float(m[2])))
    if l.startswith('LIFE'):
      m=re.search(r'N= (\S+) (\S+)',l);D[key].append((float(m[1]),m[2]));bad+= 'RETURN exact' not in l
print('runs without exact return:',bad)
def ms(v):
  a=sum(v)/len(v);s=math.sqrt(sum((x-a)**2 for x in v)/max(1,len(v)-1)/len(v));return a,s
for k in sorted(D):
  v=[x for x,_ in D[k]];lo=sum(1 for _,r in D[k] if r=='LOWER');a,s=ms(v);med=sorted(v)[len(v)//2]
  print('rule%s q%s %s B%s w%s'%k,'runs',len(v),'lower',lo,'mean N %.2f +- %.2f'%(a,s),'exp.fit %.2f'%(sum(v)/max(1,len(v)-lo)),'med %.2f'%med,'N/B2 %.2f'%(a/float(k[3])**2))
  print('    heat@',' '.join('%d:%.4f'%(p,ms([h for q,h in H[k] if q==p])[0]) for p in sorted(set(q for q,_ in H[k]))[:9]))
  print('    <d2>/n*B2:',' '.join('%d:%.5f(%d)'%(p,ms(x)[0]/p*float(k[3])**2,100*ms(x)[1]/ms(x)[0]) for p,x in sorted(dd[k].items())[:8]))
  print('    dElow/n:',' '.join('%d:%.3f(%.3f)'%(p,ms(x)[0]/p,ms(x)[1]/p) for p,x in sorted(EL[k].items())[:6]))
