import re,json,sys
W='WT/qj/verification/'
M=sys.argv[1].split(',')
p=W+'lean-mathlib/OIBridge.lean'; s=open(p).read()
for m in M: s=s.replace(f'import OIBridge.{m}\n','')
k=[x.end() for x in re.finditer(r'^import \S+\n',s,flags=re.M)][-1]
open(p,'w').write(s[:k]+''.join(f'import OIBridge.{m}\n' for m in M)+s[k:])
p=W+'lean-manuscript-census.json'; raw=open(p).read(); d=json.loads(raw)
N='TWO-FACTS-2083'
note=open('Q5/CO/note.txt').read().strip()
d['families']=[f for f in d['families'] if not f['name'].startswith(N)]+[{'name':N+' two observable facts and two rules leave exactly n quantum bits (research, no manuscript claim)','modules':M,'status':'kernel-only','manuscript':[],'note':note}]
for ind in (1,2,4):
    if json.dumps(json.loads(raw),indent=ind,ensure_ascii=False)==raw.rstrip('\n'):
        open(p,'w').write(json.dumps(d,indent=ind,ensure_ascii=False)+('\n' if raw.endswith('\n') else '')); print('ok',ind); break
else: print('format differs')
