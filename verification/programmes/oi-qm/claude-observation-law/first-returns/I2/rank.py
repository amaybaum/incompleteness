import re
R=dict(G11=2,G13=0,G33=2,G12=3,G23=1,G22=0)
rows=[]
for l in open('fam.out'):
    if not l.startswith('law'): continue
    t=l.split('|'); w=t[0].split(); g={w[i]:int(w[i+1]) for i in range(2,14,2)}
    obs='obs -1' not in l; srv='serve -1' not in l
    d=sum(g[k]!=R[k] for k in R)+1
    sym=(g['G11']+g['G33'])%4==0 and g['G13']%2==0 and (g['G12']+g['G23'])%4==0 and g['G22']%2==0
    rows.append((d,int(w[1]),sym,srv,obs,l.strip()))
for name,f in (('serve',3),('obs',4)):
    s=[r for r in rows if r[f]]
    print(name,len(s),'by distance from released',{d:sum(r[0]==d for r in s) for d in range(1,8)},'sign symmetric',sum(r[2] for r in s))
print([r[1] for r in rows if r[0]==1],'L4 printed?')
for r in sorted(r for r in rows if r[4] and (r[0]<=3 or r[2]))[:20]: print(r[0],r[2],r[5][:260])
print()
for r in sorted(r for r in rows if r[3] and (r[0]<=2 or r[2]))[:14]: print(r[0],r[2],r[5][:260])
