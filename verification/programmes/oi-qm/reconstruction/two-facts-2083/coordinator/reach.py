import re,glob
T={f:open(f).read() for f in glob.glob('Cells*.lean') if 'Stub' not in f}
D={}
for f,s in T.items():
    L=s.split('\n'); cur=None
    st=[i for i,l in enumerate(L) if re.match(r'(?:@\[.*?\] )?(?:private )?(?:noncomputable )?(?:theorem|def|abbrev|lemma|structure|instance|inductive) ',l)]
    for a,i in enumerate(st):
        m=re.match(r'.*?(?:theorem|def|abbrev|lemma|structure|instance|inductive) ([^ :({\[]*)',L[i]); n=(m.group(1) if m else '') or 'anon%d'%i
        e=st[a+1] if a+1<len(st) else len(L)
        D[(f,n)]=('\n'.join(L[i:e]),e-i)
short={}
for k in D: short.setdefault(k[1].split('.')[-1],[]).append(k)
R=set(); Q=[k for k in D if k[0]=='CellsMain.lean' or k[1] in('links_hold','word','corrected','blank_transfer','toContact','toRecord')]
while Q:
    k=Q.pop()
    if k in R: continue
    R.add(k)
    for w in set(re.findall(r"[\w']+",D[k][0])):
        for j in short.get(w,[]):
            if j not in R: Q.append(j)
tot=0
for k in sorted(D):
    if k not in R: print(k,D[k][1]); tot+=D[k][1]
print(tot)
